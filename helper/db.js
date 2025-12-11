const mysql = require('mysql2');

var db = mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "Sahu@123",
    port: 3306,
    database: "webstore"
});

db.connect(function (err) {
    if (err) throw err;
    console.log("Connected!");
});


module.exports = { 
    db : db
}