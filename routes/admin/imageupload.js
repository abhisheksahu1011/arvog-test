var express = require('express');
var router = express.Router();
const { imageUpload } = require('../../service/admin/imageupload')
const multer = require('multer');
const path = require('path');

const upload = multer({
  dest: path.join('D:/WebStore/node/uploads')  // Specify your desired folder path
});

router.post('/image', upload.single('image'), (req, res) => {
  if (!req.file) {
    return res.status(400).send('No file uploaded.');
  }
  // Upload image to Cloudinary using the imageUpload function
  imageUpload(req.file.path).then((result) => {
    console.log(result);
    res.send(result); // Send Cloudinary response back
  }).catch((err) => {
    console.log(err);
    res.status(500).send(err); // Handle error
  });
});


module.exports = router;
