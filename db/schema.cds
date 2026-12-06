namespace anubhav.claude;

using { cuid, Currency, managed } from '@sap/cds/common';
using { anubhav.claude.common.AddressType, anubhav.claude.common.Status, anubhav.claude.common.Role } from './common';

// ---------------------------------------------------------------------------
// Main entities
// ---------------------------------------------------------------------------

entity Destinations : cuid {
  address    : String(255) @title: '{i18n>StreetAddress}';
  city       : String(40) @title: '{i18n>City}';
  postalCode : String(8) @title: '{i18n>PostalCode}';
  country    : String(40) @title: '{i18n>Country}';
  traveller  : Association to Travellers @title: '{i18n>Traveller}';
}

entity Travellers : cuid, managed {
  userName  : String(255) @mandatory @title: '{i18n>UserName}';
  firstName : String(255) @title: '{i18n>FirstName}';
  lastName  : String(255) @title: '{i18n>LastName}';
  contacts  : Composition of many Contacts on contacts.traveller = $self @title: '{i18n>Contacts}';
  gender    : String(10) @title: '{i18n>Gender}';
  age       : Integer @title: '{i18n>Age}';
  status    : Status default 'A' @title: '{i18n>Status}';
  createdBy : String(40) @title: '{i18n>CreatedBy}';
  address   : Composition of Destinations @title: '{i18n>Destination}';
  vacations : Composition of many Vacations on vacations.traveller = $self @title: '{i18n>Vacations}';
}

annotate Travellers with {
  modifiedAt @odata.etag;
}

// Titles for the elements coming from the cuid and managed aspects
annotate Destinations with {
  ID @title: '{i18n>DestinationID}';
}

annotate Travellers with {
  ID         @title: '{i18n>TravellerID}';
  createdAt  @title: '{i18n>CreatedAt}';
  modifiedAt @title: '{i18n>ModifiedAt}';
  modifiedBy @title: '{i18n>ModifiedBy}';
}

annotate Contacts with {
  ID @title: '{i18n>ContactID}';
}

annotate Vacations with {
  ID @title: '{i18n>VacationID}';
}

annotate AppUsers with {
  ID         @title: '{i18n>AppUserID}';
  createdAt  @title: '{i18n>CreatedAt}';
  createdBy  @title: '{i18n>CreatedBy}';
  modifiedAt @title: '{i18n>ModifiedAt}';
  modifiedBy @title: '{i18n>ModifiedBy}';
}

entity Contacts : cuid {
  type      : AddressType @title: '{i18n>AddressType}';
  address   : String(255) @title: '{i18n>ContactAddress}';
  traveller : Association to Travellers @title: '{i18n>Traveller}';
}

entity Vacations : cuid {
  name        : String(255) @title: '{i18n>VacationName}';
  budget      : Decimal(10, 2) @title: '{i18n>Budget}';
  currency    : Currency @title: '{i18n>Currency}';
  description : String(1024) @title: '{i18n>Description}';
  startsAt    : DateTime @title: '{i18n>StartsAt}';
  endsAt      : DateTime @title: '{i18n>EndsAt}';
  traveller   : Association to Travellers @title: '{i18n>Traveller}';
}

// ---------------------------------------------------------------------------
// Users
// ---------------------------------------------------------------------------

entity AppUsers : cuid, managed {
  userName    : String(100) @mandatory @title: '{i18n>UserName}';
  email       : String(255) @mandatory @title: '{i18n>Email}';
  fullName    : String(255) @title: '{i18n>FullName}';
  role        : Role @title: '{i18n>Role}';
  isActive    : Boolean default true @title: '{i18n>IsActive}';
  lastLoginAt : DateTime @title: '{i18n>LastLoginAt}';
  traveller   : Association to Travellers @title: '{i18n>Traveller}'; // optional: set only if the user is a traveller
}
