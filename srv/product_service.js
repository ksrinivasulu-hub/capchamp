const cds = require('@sap/cds');
const { SELECT } = require('@sap/cds/lib/ql/cds-ql');

module.exports = cds.service.impl(async function(srv){

    const { Products } = this.entities;
    let originalStock;
    let productId;
    let productName;

    // srv.on('READ', 'Products', async (req) => {
    //     console.log(' This is my ON Handler');
    // });

    // srv.after('READ', 'Products', async (req) => {
    //     console.log(' This is my AFTER Handler');
    // });

    // srv.before('READ', 'Products', async (req) => {
    //     console.log(' This is my BEFORE Handler');
    // });



    srv.on('myFunction', async (req) => {
        let name = `Super Cool ${req.data.name}`;
        return name;
    });
    srv.on('myAction', async (req) => {
        let result = `Excellent one ${req.data.name}`;
        return result;
    });

    // Update stock of a product when order is placed

    srv.before('orderProduct', async(req) => {
        console.log(req.data);
        console.log(req.params);
        productId = req.params[0].ID;
        const result = await SELECT `stock,name` .from (Products).where({ID : productId});
        originalStock = result[0].stock;
        productName = result[0].name;

        console.log("<<<Select query result",originalStock);
        if(originalStock >500){
            return req.error ({
                code : '400',
                message : 'Stock should not be more than 500'
            });
        }
     });

     srv.on('orderProduct', async(req) => {

        let updateStock = originalStock + req.data.stock;
        const result = await UPDATE (Products).with({stock : updateStock}).where({ID : productId});
        
        console.log("<<<updateStock>",updateStock);
        console.log("<<<Update query result",result);
        return req.notify(`Order is Placed for ${productName}: Stock updated successfully. New stock is ${updateStock}`);

     });

     // Update price of a product
     
     srv.on('updatePrice', async(req) => {
        console.log(req.data);
        console.log(req.params);
        productId = req.params[0].ID;
        productName = req.params[0].name;
        const result = await UPDATE (Products).with({price: req.data.newPrice}).where({ID : productId});
        console.log("<<<Update price query result",result);
        return req.notify(`${productName}: Price updated successfully. New price is ${req.data.newPrice}`);
        
     });



});