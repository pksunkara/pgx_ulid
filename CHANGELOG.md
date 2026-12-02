# Changelog

## 0.3.1

### Enhancements
* Added support for casting bytea to ulid
* Make ulid aggregates parallel safe
* Make ulid generation parallel safe
* Allow ulid based indexes to be deduplicated using btree

## 0.3.0

#### BREAKING
* Removed support for Postgres 14

#### Enhancements
* Added support for Postgres 19

## 0.2.3

#### Enhancements
* Added `min` and `max` aggregates

## 0.2.2

#### Enhancements
* Added binary encoding support for ulid type
* Added support for casting ulid to timestamptz

## 0.2.1

#### Enhancements
* Added support for Postgres 18

## 0.2.0

#### BREAKING
* Removed support for Postgres 11, 12 & 13
* Renamed extension to pgx_ulid

#### Enhancements
* Added support for Postgres 17
* Better error code for error messages

## 0.1.5

#### Enhancements
* Added support for casting to bytea

## 0.1.4

#### Enhancements
* Added support for Postgres 16

## 0.1.3

#### Enhancements
* Added support for casting a timestamp to ulid

## 0.1.2

### Bug fixes
* Fixed bugs regarding table joins for the type

## 0.1.1

#### Enhancements
* Added support for monotonic ulids

## 0.1.0

Initial release
