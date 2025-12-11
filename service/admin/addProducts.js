require('dotenv').config();
const multer = require('multer');
const cloudinary = require('cloudinary').v2;
const { db } = require('../../helper/db');


// cloudinary.config({
//   cloud_name: process.env.CLOUD_NAME,
//   api_key: process.env.CLOUD_API_KEY,
//   api_secret: process.env.CLOUD_API_SECRET
// });

// Initialize multer without local storage (use memory storage)
const storage = multer.memoryStorage();
const upload = multer({ storage: storage });


// async function uploadImagesToCloudinary(files) {
//   return new Promise(async (resolve, reject) => {
//     try {
//       const imageUrls = [];
//       for (const file of files) {
//         const uploadResult = await uploadImageToCloudinary(file.buffer, file.originalname);
//         imageUrls.push(uploadResult.url);
//       }
//       resolve({ status: true, msg: 'All images uploaded successfully', result: imageUrls });
//     } catch (error) {
//       reject({ status: false, message: 'Error uploading images', result: error });
//     }
//   });
// }

// // Function to upload a single image to Cloudinary
// async function uploadImageToCloudinary(fileBuffer, fileName) {
//   return new Promise((resolve, reject) => {
//     cloudinary.uploader.upload_stream({ resource_type: "image" }, (error, result) => {
//       if (error) {
//         return reject({ status: false, message: 'Image upload failed', error });
//       }
//       resolve({ status: true, message: 'Image uploaded successfully', url: result.secure_url });
//     }).end(fileBuffer); // End the stream with the file buffer
//   });
// }



const fs = require("fs");
const path = require("path");

// Folder path
const IMG_FOLDER = path.join(__dirname, "img");

// Make sure folder exists
function ensureImageFolder() {
  if (!fs.existsSync(IMG_FOLDER)) {
    fs.mkdirSync(IMG_FOLDER, { recursive: true });
    console.log("Created 'img' folder automatically.");
  }
}

async function uploadImagesToFolder(files) {
  return new Promise(async (resolve, reject) => {
    try {
      ensureImageFolder(); // Create folder if missing

      const imageUrls = [];

      for (const file of files) {
        const fileName = `${Date.now()}-${file.originalname}`;
        const filePath = path.join(IMG_FOLDER, fileName);

        // Save image to the folder
        fs.writeFileSync(filePath, file.buffer);

        imageUrls.push(`/img/${fileName}`);
      }

      resolve({
        status: true,
        msg: "All images uploaded successfully",
        result: imageUrls
      });

    } catch (error) {
      reject({
        status: false,
        message: "Error uploading images",
        result: error
      });
    }
  });
}

function addproducts(req) {
  return new Promise((resolve, reject) => {
    // Upload images to Cloudinary
    uploadImagesToFolder(req.files)
      .then((uploadResult) => {
        if (uploadResult.status === true) {
          const images = uploadResult.result;
          const image1 = images[0] || null;
          const image2 = images[1] || null;
          const image3 = images[2] || null;
          const image4 = images[3] || null;
          const image5 = images[4] || null;

          const sql = `
              INSERT INTO product 
              (title, description, brand, category, price, quantity, sku, image1, image2, image3, image4, image5, length, width, height, weight, countryOfOrigin, manufacturer, tags) 
              VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            `;

          const values = [
            req.body.title,
            req.body.description,
            req.body.brand,
            req.body.category,
            req.body.price,
            req.body.quantity,
            req.body.sku,
            image1,
            image2,
            image3,
            image4,
            image5,
            req.body.length,
            req.body.width,
            req.body.height,
            req.body.weight,
            req.body.countryOfOrigin,
            req.body.manufacturer,
            req.body.tags,
          ];

          // Execute the database query with the product details
          db.query(sql, values, (err, result) => {
            if (err) {
              console.log(err);
              return reject({ status: false, msg: 'Error inserting product', error: err });
            }
            resolve({ status: true, msg: 'Product added successfully', productId: result.insertId });
          });
        } else {
          reject({ status: false, msg: "Image upload failed", result: uploadResult });
        }
      })
      .catch((err) => {
        console.log(err);
        reject({ status: false, msg: "Error", result: err });
      });
  });
}

module.exports = {
  addproducts,
  upload
};
