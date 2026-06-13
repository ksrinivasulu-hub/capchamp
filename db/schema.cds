namespace sap.cap.productshop.db;

using
{
    cuid,
    managed,
    temporal
}
from '@sap/cds/common';

aspect carbonemission
{
    emission : Decimal(10,2);
    rating : Integer;
}

// type pricestock
// {
//     price : Decimal(10,2);
//     stock : Integer;
// }

entity Product : cuid, managed, carbonemission
{
    name : String;
    describe : String;
    price : Decimal(10,2);
    stock : Integer;
    criticality : Integer;
    conversation : Composition of many{
        Key ID : Integer;
        message : String;
        processor : String;
        timestamp : Timestamp;
    }

    supplier : Association to one Supplier;
}

entity Supplier
{
    key ID : Integer;
    name : String(100);
    contact : String(100);
    city : String(100);
    products : Association to many Product on products.supplier = $self;
}
