const { db }  = require('../../helper/db');
const jwt = require('jsonwebtoken');
const SECRET_KEY = 'kanchanMyLove';  
const nodemailer = require('nodemailer');
require('dotenv').config();


function auth() {
 return  new Promise((resolve, reject) => {
        try {
            const token= jwt.sign(
                { id : 'abhisek'}
                , SECRET_KEY, 
                { expiresIn: '1d' }
            );
            resolve({
                status: true,
                msg: "Success",
                token: token,
                })
        } catch (error) {
            console.log(error);
            
            reject({ error: error })
        }
    })
};





function registerUser(body) {
    return new Promise(async (resolve, reject) => {
        try {
            console.log(body);
            if (!body) {
                reject({
                    Status: false,
                    msg: "Something Went Wrong",
                });
            } else {
                // Send email first
                var emailAddress = body.email_id;
                const emailResult = await email(emailAddress);

                if (!emailResult.status) {
                    reject({
                        Status: false,
                        msg: "Email could not be sent. Registration aborted.",
                    });
                    return;
                } else {
                    const user_name = body.user_name;
                    const mobile = body.mobile;
                    const userid = mobile.slice(0, 3) + mobile.slice(-1) + '_' + user_name.slice(0, 2);
                    const query = `INSERT INTO webstore.user_details (user_id, user_name, password, new_p, mobile, email_id) VALUES ('${userid}','${body.user_name}','${body.password}' ,'${body.new_p}' ,${body.mobile} ,'${body.email_id}')`;

                    db.query(query, (error, results) => {
                        if (error) {
                            console.log(error.errno);
                            if (error.code === 'ER_DUP_ENTRY') {
                                resolve({ status: true, msg: 'User already exists.' });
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
    auth,
    registerUser,
    email
}