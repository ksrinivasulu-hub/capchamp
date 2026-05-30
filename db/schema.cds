namespace sap.cap.productshop.db;

aspect carbonemission{
    emission : Decimal(10,2);
    rating : String;
}

 type pricestock{
    price : Decimal(10,2);
    stock : Integer;
 }
entity Product : carbonemission
{
    key ID : Integer;
    name : String;
    describe : String;
    prod : pricestock;
    
    
}


entity Supplier
{
    key ID : Integer;
    name : String(100);
    contact : String(100);
    
}
