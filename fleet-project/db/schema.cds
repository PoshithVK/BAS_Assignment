namespace logistics.fleet;

using { cuid } from '@sap/cds/common';

/* Reusable Types */
type Phone    : String(15);
type Email    : String(100);
type Amount   : Decimal(10,2);
type Distance : Decimal(10,2);
type City     : String;
type Address  : String;
type Rating   : Decimal(2,1);

/* Enums */

type VehicleType : String enum {
  Bike;
  Van;
  Truck;
};

type FuelType : String enum {
  Petrol;
  Diesel;
  Electric;
  CNG;
};

type VehicleStatus : String enum {
  Available;
  OnTrip;
  Maintenance;
};

type DriverStatus : String enum {
  Available;
  OnTrip;
  OnLeave;
};

type ShipmentStatus : String enum {
  Booked;
  PickedUp;
  InTransit;
  OutForDelivery;
  Delivered;
};

type PaymentStatus : String enum {
  Pending;
  Paid;
};

type ServiceType : String enum {
  Regular;
  Repair;
  Accident;
};

/* Entities */

entity Vehicles : cuid {
  registrationNumber : String;
  type     : VehicleType;
  make     : String;
  model    : String;
  year     : Integer;
  capacity : Decimal(5,2);
  fuelType : FuelType;
  mileage  : Decimal(5,2);
  status   : VehicleStatus default 'Available';
  lastServiceDate : Date;
}

entity Drivers : cuid {
  name        : String;
  licenseNumber : String;
  licenseExpiry : Date;
  phone       : Phone;
  email       : Email;
  experience  : Integer;
  rating      : Rating;
  status      : DriverStatus default 'Available';
  vehicle     : Association to Vehicles;
  joinDate    : Date;
}

entity Customers : cuid {
  name    : String;
  company : String;
  email   : Email;
  address : Address;
  city    : City;
  pincode : String;
  gstNumber : String;
  tier    : String;
}

entity Routes : cuid {
  fromCity : City;
  toCity   : City;
  distance : Distance;
  estimatedHours : Integer;
  tollCharges : Amount;
}

entity Shipments : cuid {
  trackingNumber : String;
  deliveryAddress : Address;
  pickupCity  : City;
  deliveryCity : City;
  customer    : Association to Customers;
  driver      : Association to Drivers;
  vehicle     : Association to Vehicles;
  status      : ShipmentStatus default 'Booked';
  paymentStatus : PaymentStatus default 'Pending';
  estimatedDistance : Distance;
  actualDistance : Distance;
}

entity ServiceRecords : cuid {
  vehicle   : Association to Vehicles;
  serviceDate : Date;
  serviceType : ServiceType;
  cost      : Amount;
  description : String;
  nextServiceDate : Date;
}
