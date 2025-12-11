const { db }  = require('../../helper/db');
const jwt = require('jsonwebtoken');
const SECRET_KEY = 'kanchanMyLove';  
const nodemailer = require('nodemailer');
require('dotenv').config();
const bcrypt = require('bcrypt');
const { query } = require('express');


function adminLogin(body) {
    
    return new Promise(async (resolve, reject) => {
        try {
            // Admin login
            if (body.username == 'admin') {
                const adminPassword = 'abhishek'; // Admin password
                if (body.password == adminPassword) {
                    
                    const token = await generateToken(body.username); // Generate token for admin
                    resolve({
                        status: true,
                        message: "Admin login successful",
                        token: token
                    });
                } else {
                    reject({
                        status: false,
                        message: "Incorrect admin password"
                    });
                }
            } else {
                // User login
                user = await findUserInDB(body);
                
                console.log("user");
                console.log(user.status==true);

                // Fetch user from the database
                if (user.status==true) {                
                    const passwordMatch = bcrypt.compareSync(body.password, user.passwordHash); // Compare passwords                  
                    if (passwordMatch) {
                        console.log("i am here ");
                        const token = await generateToken(user.username); // Generate token for user
                        resolve({
                            status: true,
                            message: "Login successful",
                            token: token
                        });
                    } else {
                        reject({
                            status: false,
                            message: "Incorrect password"
                        });
                    }
                } else {
                    reject({
                        status: false,
                        message: "User not found"
                    });
                }
            }
        } catch (error) {
            reject({
                status: false,
                message: "Login error",
                error: error
            });
        }
    });
}

// Generate JWT token
function generateToken(username) {
    return new Promise((resolve, reject) => {
        const secretKey = SECRET_KEY ; // Use your actual secret key
        const token = jwt.sign({ username: username }, secretKey, { expiresIn: '1d' });
        resolve(token);
    });
}


function findUserInDB(body) {
    return new Promise(async (resolve, reject) => {
        try {
            let query = `SELECT username, password AS passwordHash FROM webstore.admin_details WHERE username = '${body.username}' OR mob_number = '${body.username}' OR email = '${body.username}'`;
            db.query(query, (error, result) => {
                if (error) {
                    reject({
                        status: false,
                        message: "Database error",
                        error: error
                    });
                } else if (result.length > 0) {
                    const passwordHash = result[0].passwordHash;
                    resolve({ 
                        status:true, 
                        passwordHash: passwordHash
                     });
                } else {
                    // User not found
                    resolve({
                        status: false,
                        message: "User not found"
                    });
                }
            });
        } catch (error) {
            console.log(error);
            
            reject({
                status: false,
                message: "Login error",
                error: error
            });
        }
    });
}


function registeradmin(body) {  
    return new Promise((resolve, reject) => {
        try {
            console.log("body.data");
            console.log(body.data);
            if (!body) {
                reject({
                    Status: false,
                    msg: "Something Went Wrong",
                });
            } else {
                const saltRounds = 10;
                console.log("=====");
                
                const salt = bcrypt.genSaltSync(saltRounds);
                console.log("salt");
                console.log(salt);
                
                const hash = bcrypt.hashSync(body.data.password, salt);
                console.log(hash);
                
                console.log("hash");
                console.log(hash);
                
                const query = `INSERT INTO webstore.admin_details (username, password, mob_number, email) VALUES ('${body.data.username}','${hash}' ,${body.data.mobile} ,'${body.data.email}')`;
                console.log(query);
                
                db.query(query, (error, results) => {
                    if (error) {                     
                        console.log(error);
                        if (error.code === 'ER_DUP_ENTRY') {
                            resolve({ status: false, msg: 'User already exists.' });
                        } else {
                            reject({ error: 'An unexpected error occurred: ' + error.message });
                        }
                    } else {
                        resolve({
                            status: true,
                            msg: "Registration successful.",
                            results: results,
                        });
                    }
                });
            }
        } catch (error) {
            reject({ error: error });
        }
    });
}


function email(emailAddress) {
    return new Promise((resolve, reject) => {
        try {

            const randomCode =  Math.floor(100000 + Math.random() * 900000);
            console.log(randomCode);
            
            const transporter = nodemailer.createTransport({
                service: 'gmail',
                auth: {
                    user: process.env.GMAIL_USER, 
                    pass: process.env.GMAIL_PASS 
                }
            });

            // Set up email data
            const mailOptions = {
                from: 'sahuabhishek1011@gmail.com',
                // to: `${emailAddress}`,
                to:'kanchanlonarkar222@gmail.com',
                subject: 'Test Email using Node.js and Nodemailer',
                text: 'Hello, this is a plain text message sent from Node.js using Nodemailer.',
                html: `
                <b>Hello, this is a HTML message sent from Node.js using Nodemailer!</b>
                 <h3> Please Verify Your email Id With Code:</h3> <b>${randomCode} </b>
                `
            };

            // Send the email
            transporter.sendMail(mailOptions, (error, info) => {
                if (error) {
                    console.log(error);
                    resolve({ status: false, msg: "Error in sending email" });
                } else {
                    resolve({ status: true, msg: "Email sent successfully", result: info.messageId , code: randomCode });
                }
            });
        } catch (error) {
            resolve({
                status: false,
                msg: "Error in sending email",
                error: error
            });
        }
    });
}



module.exports = {
    // auth,
    registeradmin,
    email,
    adminLogin
}