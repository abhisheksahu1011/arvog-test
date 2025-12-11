var createError = require('http-errors');
var express = require('express');
var path = require('path');
var cookieParser = require('cookie-parser');
var logger = require('morgan');
const hbs = require('hbs');
var adminRouter = require('./routes/admin/auth');
var imageUpload = require('./routes/admin/imageupload');
var usersRouter = require('./routes/users/users');
const cors = require('cors');
var addProducts = require('./routes/admin/addproducts')
var getadproducts = require('./routes/admin/getProducts')
var bulkproducts = require('./service/admin/bulkProducts')

var app = express();


// Use CORS
app.use(cors({
  origin: '*', // Adjust the origin as needed
  methods: 'GET,HEAD,OPTIONS,POST,PUT,DELETE',
  allowedHeaders: 'Content-Type, Authorization'
}));


app.use(function (req, res, next) {
  res.header("Access-Control-Allow-Origin", "*");
  res.header("Access-Control-Allow-Methods", "GET,HEAD,OPTIONS,POST,PUT,DELETE");
  res.header("Access-Control-Allow-Headers", "Access-Control-Allow-Headers, Origin, X-Requested-With, Content-Type, Access-Control-Allow-Headers, Accept, Authorization");
  res.setHeader('Access-Control-Allow-Headers', '*');
  res.setHeader("Access-Control-Allow-Headers", "*")
  next();
});


// view engine setup
app.set('views', path.join(__dirname, 'views'));
app.set('view engine', 'hbs');

app.use(express.json());

app.use(express.urlencoded({ extended: false }));

app.use(cookieParser());

app.use(express.static(path.join(__dirname, 'public')));

app.use(logger('dev'))


app.use('/admin', adminRouter);
app.use('/users', usersRouter);
app.use('/imageUpload', imageUpload);
app.use('/addProducts', addProducts);
app.use('/getadProducts', getadproducts);
app.use('/addbulk', bulkproducts);


app.use(express.static(path.resolve('views/browser')));
app.get('*', (req, res) => { res.sendFile(path.resolve('views/browser/index.html'))});
app.get('*', function (req, res) { res.send('In Maintanance'); });


// catch 404 and forward to error handler
app.use(function (req, res, next) {
  next(createError(404));
});



// error handler
app.use(function (err, req, res, next) {
  // set locals, only providing error in development
  res.locals.message = err.message;
  res.locals.error = req.app.get('env') === 'development' ? err : {};

  // render the error page
  res.status(err.status || 500);
  res.render('error');
});

module.exports = app;

