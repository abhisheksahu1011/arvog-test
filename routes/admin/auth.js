var express = require('express');
var router = express.Router();
const { adminLogin , registeradmin } = require('../../service/admin/authService')

const multer = require('multer');
const path = require('path');
const { search } = require('../../service/admin/search.js');
const { download } = require('../../service/admin/download.js');


const upload = multer({
  dest: path.join('D:/WebStore/node/uploads')  // Specify your desired folder path
});

router.post('/adminLogin', (req, res) => {
  adminLogin(req.body).then((result) => {
    res.jsonp(result);
  }).catch((err) => {
    res.jsonp(err);
  });
});


router.post('/registeradmin', (req, res) => {
   registeradmin(req.body).then((result) => {
    res.jsonp(result);
  }).catch((err) => {
    res.jsonp(err);
  });
});




router.post('/search', (req, res) => {
   search(req.body).then((result) => {
    res.jsonp(result);
  }).catch((err) => {
    res.jsonp(err);
  });
});



router.get('/getcsv', (req, res) => {
   download().then((result) => {
    res.jsonp(result);
  }).catch((err) => {
    res.jsonp(err);
  });
});


module.exports = router;
