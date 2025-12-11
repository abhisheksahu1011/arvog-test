
require('dotenv').config();
const express = require('express');
const router = express.Router();

const cloudinary = require('cloudinary').v2;


cloudinary.config({
    cloud_name: process.env.CLOUD_NAME, 
    api_key: process.env.CLOUD_API_KEY, 
    api_secret: process.env.CLOUD_API_SECRET
  });


  function imageUpload(filePath) {
    return new Promise((resolve, reject) => {
      cloudinary.uploader.upload(filePath, (error, result) => {
        if (error) {
          return reject(error);
        }
        resolve(result);
      });
    });
  }


module.exports = {
    imageUpload
}

