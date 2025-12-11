const db = require("../../helper/db").db;

function download() {
    return new Promise((resolve, reject) => {
        const query = "SELECT * FROM product";

        db.query(query, (error, result) => {
            if (error) {
                return reject({
                    status: false,
                    message: "Database query failed",
                    error
                });
            }

            try {
                resolve({
                    status: true,
                    result
                });
            } catch (err) {
                reject({
                    status: false,
                    message: "Unexpected error",
                    error: err
                });
            }
        });
    });
}

module.exports = { download };
