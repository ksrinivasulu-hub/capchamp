const cds=require('@sap/cds');

module.exports = cds.service.impl(async function(srv) {
    srv.on('printHelloWorld', req => {
        console.log(req.data);
        return `${req.data.input} World`;
    });
    srv.on('addition', req => {
        console.log(req.data);
        let result = req.data.num1 + req.data.num2;
        return  result;
    });

    srv.on('myFunction', req =>{
        let result={};
        if(req.data.category == 1){
            result.name = "BMW";
            result.price = 500000;
            result.location ="Germany";
        }
        else{
            result={
                name : "Audi",
                price : 400000,
                location : [
                    {
                        city : "Ingolstadt",
                        country : "Germany",
                        pincode : 85057
                    }
                ]     
            }
        }
        return result;
    })
});