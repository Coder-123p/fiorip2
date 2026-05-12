using Sample as db  from '../db/schema';
service MyService {
    entity Orders as projection on db.Orders;
    entity Customers as projection on db.Customers;
    entity OrderItems as projection on db.OrderItems;
    entity StatusMaster as projection on db.StatusMaster;
}
 
  