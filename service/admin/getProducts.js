const { db } = require('../../helper/db')

function getProductsDetails(data) {
    return new Promise((resolve, reject) => {
    console.log(data);
    // "SELECT * FROM  webstore.product order by id desc"
        sql = ` SELECT * FROM  webstore.product  order by ${data.orderby}  ${data.sortby    } `;
        console.log(sql);
        
        db.query(sql, (err, results) => {
            if (err) {
                console.error('Error fetching product details:', err);
                return reject({ status: false, msg: 'Error fetching product details', error: err });
            }
            resolve({ status: true, msg: 'Products fetched successfully', result: results });
        });

    });
}

module.exports = {
    getProductsDetails
}