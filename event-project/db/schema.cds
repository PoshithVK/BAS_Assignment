namespace platform.events;

using { cuid } from '@sap/cds/common';

/* Reusable Types */
type Email : String(100);
type Phone : String(15);
type Amount : Decimal(10,2);
type Rating : Decimal(2,1);

/* Enums */
type EventType : String enum {
  Conference;
  Workshop;
  Seminar;
  Webinar;
  Meetup;
};

type EventStatus : String enum {
  Draft;
  Published;
  Completed;
  Cancelled;
};

type RegistrationStatus : String enum {
  Confirmed;
  Cancelled;
  Waitlisted;
  Attended;
};

type VenueType : String enum {
  Auditorium;
  ConferenceHall;
  Outdoor;
  Virtual;
};

/* Entities */

entity Venues : cuid {
  name     : String;
  address  : String;
  city     : String;
  capacity : Integer;
  type     : VenueType;
}

entity Events : cuid {
  title          : String;
  description    : String;
  eventType      : EventType;
  venue          : Association to Venues;
  startDate      : Date;
  endDate        : Date;
  startTime      : Time;
  endTime        : Time;
  maxAttendees   : Integer;
  registeredCount: Integer default 0;
  status         : EventStatus default 'Draft';
  organizer      : String;
}

entity Speakers : cuid {
  name        : String;
  email       : Email;
  phone       : Phone;
  company     : String;
  designation : String;
  expertise   : String;
  rating      : Rating;
}

entity EventSpeakers {
  key event   : Association to Events;
  key speaker : Association to Speakers;
  topic        : String;
  sessionTime  : Time;
  duration     : Integer;
}

entity Registrations : cuid {
  event       : Association to Events;
  attendeeName  : String;
  attendeeEmail : Email;
  attendeePhone : Phone;
  company       : String;
  status        : RegistrationStatus default 'Confirmed';
  amountPaid    : Amount;
}

entity Feedback : cuid {
  event   : Association to Events;
  attendeeEmail : Email;
  rating : Rating;
  comment: String;
}