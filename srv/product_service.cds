using { sap.cap.productshop.db as db } from '../db/schema';
//@protocol : 'rest'
service ProductService
{ 
    //@odata.draft.enabled
    entity Products as
        projection on db.Product actions{
            action orderProduct(stock : Integer @title:'Quantity') returns String;
            action createPurchaseOrder(name:String @title:'Product Name') returns String;
            action fingerPrint(username : String @title:'Username') returns String;
            action updatePrice(newPrice : Decimal @title:'New Price') returns String;
        };

    entity Suppliers as
        projection on db.Supplier;
    
    function myFunction(name: String) returns String;
    action myAction(name: String) returns String;
}

//annotate  ProductService with @(requires: 'product-manager');
