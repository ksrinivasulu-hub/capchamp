namespace sap.cap.productshop.db;
entity Product
{
    key ID : Integer;
    name : String;
    price : Decimal(10,2);
    supplier : Association to one Supplier;
}

entity Supplier
{
    key ID : Integer;
    name : String(100);
    contact : String(100);
    product_ID : Association to many Product on product_ID.supplier = $self;
}
