var express = require('express');
var router = express.Router();
var { upload  , addproducts} = require('../../service/admin/addProducts')
var { bulkproducts } = require('../../service/admin/bulkProducts.js')


router.post('/addProducts', upload.array('images', 5), (req, res) => {
    addproducts(req).then((result) => {
        res.jsonp(result); // Send back the success response
      }).catch((err) => {
        res.jsonp(err); // Send back the error response
      });
  });
  


module.exports = router;