const express = require("express");
const router = express.Router();
const multer = require("multer");
const csv = require("csv-parser");
const fs = require("fs");
const path = require("path");
const { addproducts } = require("./addProducts");

const uploadCSV = multer({ storage: multer.memoryStorage() });

router.post("/uploadCSV", uploadCSV.single("csvFile"), async (req, res) => {
  try {
    if (!req.file) {
      return res.json({ status: false, msg: "CSV file is required" });
    }

    console.log("CSV Uploaded Successfully!");

    // Save CSV temporarily
    const tempPath = path.join(__dirname, "temp_upload.csv");
    fs.writeFileSync(tempPath, req.file.buffer);

    const results = [];

    fs.createReadStream(tempPath)
      .pipe(csv())
      .on("data", (row) => results.push(row))
      .on("end", async () => {
        fs.unlinkSync(tempPath); // delete temporary CSV

        let success = [];
        let failed = [];

        for (let r of results) {
          try {
            console.log("Processing row:", r);

            let images = [];

            // Only check image if path exists in CSV
            if (r.imagePath && r.imagePath.trim() !== "") {
              const imagePath = path.join(__dirname, r.imagePath);

              if (fs.existsSync(imagePath)) {
                console.log("IMAGE FOUND:", imagePath);

                images.push({
                  originalname: path.basename(r.imagePath),
                  buffer: fs.readFileSync(imagePath),
                });

              } else {
                console.log("IMAGE NOT FOUND → Skipping image:", imagePath);
              }
            }

            // Build fake Express req object
            let fakeReq = {
              body: {
                title: r.title,
                description: r.description,
                brand: r.brand,
                category: r.category,
                price: r.price,
                quantity: r.quantity,
                sku: r.sku,
                length: r.length,
                width: r.width,
                height: r.height,
                weight: r.weight,
                countryOfOrigin: r.countryOfOrigin,
                manufacturer: r.manufacturer,
                tags: r.tags,
              },
              files: images, // if empty → product inserted without image
            };

            console.log("fakeReq Built:", fakeReq);

            const response = await addproducts(fakeReq);
            success.push(response);

          } catch (error) {
            console.log("Error inside processing row:", error);
            failed.push({ row: r, error: error.message });
          }
        }

        return res.json({
          status: true,
          msg: "CSV processed successfully",
          totalRows: results.length,
          inserted: success.length,
          failed: failed.length,
          failedRows: failed,
        });
      });
  } catch (error) {
    console.error("MAIN ERROR:", error);
    res.status(500).json({
      status: false,
      msg: "CSV upload failed",
      error: error.message,
    });
  }
});

module.exports = router;
