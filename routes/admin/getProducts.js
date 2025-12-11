var express = require('express');
var router = express.Router();
var { getProductsDetails  } = require('../../service/admin/getProducts')


router.post('/adminProductList', (req, res) => {
  console.log("i am here");

  
  getProductsDetails(req.body ).then((result) => {
  res.jsonp(result); // Send back the success response
}).catch((err) => {
  res.jsonp(err); // Send back the error response
});
});


module.exports = router;