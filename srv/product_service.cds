using { sap.cap.productshop.db as db } from '../db/schema';

service ProductService
{
    entity Products as
        projection on db.Product;

    entity Suppliers as
        projection on db.Supplier
        {
            *
        };
}
