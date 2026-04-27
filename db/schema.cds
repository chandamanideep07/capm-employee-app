namespace my.company;

entity Departments {
    key ID   : Integer;
    name     : String;
    location : String;
}

entity Employees {
    key ID       : Integer;
    name         : String;
    email        : String;
    salary       : Decimal(10,2);

    department   : Association to Departments;

    createdAt    : Timestamp;
    updatedAt    : Timestamp;
}