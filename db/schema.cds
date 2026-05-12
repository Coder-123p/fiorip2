namespace Sample;
entity Customers {
  key ID      : UUID;
      name    : String;
      email   : String;
      phone   : String;
      city    : String;

      orders  : Composition of many Orders
                on orders.customer = $self;
}
entity Orders {
  key ID          : UUID;
      orderNo     : String;
      orderDate   : Date;
      status      : String;//Association to StatusMaster;   // New, Packed, Shipped, Delivered, Cancelled
      totalAmount : Decimal(10,2);
      currency    : String;
      criticality : Integer;

      customer    : Association to Customers;

      items       : Composition of many OrderItems
                    on items.order = $self;
}

entity OrderItems {
  key ID       : UUID;
      product  : String;
      quantity : Integer;
      price    : Decimal(10,2);
      amount   : Decimal(10,2);

      order    : Association to Orders;
}

entity StatusMaster {
    key status : String;
        name : String;
       // order : Association to many  Orders on order.status = $self;
}