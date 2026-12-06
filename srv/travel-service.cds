using { anubhav.claude as db } from '../db/schema';
using { anubhav.claude.common as cm } from '../db/common';

/**
 * Travel management service.
 * Served at /odata/v4/travel (default path derived from the service name).
 */
service TravelService {

  // Traveller is the root of the composition tree
  // (contacts, address and vacations are deep-insertable via Travellers).
  entity Travellers   as projection on db.Travellers;
  entity Contacts     as projection on db.Contacts;
  entity Destinations as projection on db.Destinations;
  entity Vacations    as projection on db.Vacations;
  entity AppUsers     as projection on db.AppUsers;

  // Code lists are reference data: read-only for clients.
  @readonly entity AddressTypes   as projection on cm.AddressTypes;
  @readonly entity TravellerStatus as projection on cm.TravellerStatus;
  @readonly entity Roles          as projection on cm.Roles;
}
