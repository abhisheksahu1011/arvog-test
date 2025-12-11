var express = require('express');
var router = express.Router();
const { auth ,registerUser , email } = require('../../service/user/authService');

/* GET users listing. */

  router.post('/auth',(req, res)=>{
    console.log(req.body);
    
      auth().then((result) => {
        console.log(result);
        res.send(result)
      }).catch((err) => {
        console.log(err);
        res.send(err)
      });
  });


  router.post('/registerUser',(req, res)=>{
    registerUser(req.body).then((result) => {
      console.log(result);
      res.send(result)
    }).catch((err) => {
      console.log(err);
      res.send(err)
    });
})

router.get('/email',(req, res)=>{
  email(req.body).then((result) => {
    console.log(result);
    res.send(result)
  }).catch((err) => {
    console.log(err);
    res.send(err)
  });
})




module.exports = router;
