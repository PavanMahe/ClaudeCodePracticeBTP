/**
 * common.cds
 * ---------------------------------------------------------------------------
 * Single source of truth for reusable artifacts of the Vacation & Traveller
 * Management application: code lists and the association types based on them.
 * Business entities live in schema.cds, which imports this file.
 */
namespace anubhav.claude.common;

using { sap } from '@sap/cds/common';

// ---------------------------------------------------------------------------
// Code lists
// ---------------------------------------------------------------------------

/** Address types, e.g. Home, Office, Permanent, Temporary */
entity AddressTypes : sap.common.CodeList {
  key code : String(1) @title: '{i18n>AddressTypeCode}';
}

/** Traveller statuses, e.g. Active, Inactive, Suspended */
entity TravellerStatus : sap.common.CodeList {
  key code : String(1) @title: '{i18n>TravellerStatusCode}';
}

/** Application roles, e.g. ADMIN, TRAVELLER, AGENT */
entity Roles : sap.common.CodeList {
  key code : String(10) @title: '{i18n>RoleCode}';
}

// Titles for the elements inherited from sap.common.CodeList
annotate AddressTypes with {
  name  @title: '{i18n>Name}';
  descr @title: '{i18n>Description}';
}

annotate TravellerStatus with {
  name  @title: '{i18n>Name}';
  descr @title: '{i18n>Description}';
}

annotate Roles with {
  name  @title: '{i18n>Name}';
  descr @title: '{i18n>Description}';
}

// ---------------------------------------------------------------------------
// Reusable types
// ---------------------------------------------------------------------------

type AddressType : Association to AddressTypes;
type Status      : Association to TravellerStatus;
type Role        : Association to Roles;
