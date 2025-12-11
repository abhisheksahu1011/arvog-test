const db = require("../../helper/db").db

function search(body) {
    return new Promise((resolve, reject) => {
        try {
            let query = `SELECT * FROM webstore.product WHERE title LIKE '%${body.value}%'   OR category LIKE '%${body.value}%' `;
            db.query(query, (error, result) => {
                resolve({
                    status: true,
                    result : result
                })
            })
        } catch (error) {
            console.log(error);

            reject({
                status: false,
                message: "error",
                error: error
            });
        }
    });
}

module.exports = { search }