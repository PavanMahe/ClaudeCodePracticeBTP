using { cuid, managed } from '@sap/cds/common';

namespace my.bookshop;

/**
 * Placeholder domain model: replace with your real entities.
 */
entity Books : cuid, managed {
  title : String(111) @mandatory;
  stock : Integer default 0;
}
