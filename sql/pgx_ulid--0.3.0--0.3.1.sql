ALTER OPERATOR FAMILY ulid_btree_ops USING btree ADD
    FUNCTION 4 (ulid, ulid) btequalimage(oid);

ALTER FUNCTION gen_ulid() PARALLEL SAFE;
ALTER FUNCTION gen_monotonic_ulid() PARALLEL SAFE;

ALTER FUNCTION ulid_min_ulid_min_state(ulid, ulid) IMMUTABLE PARALLEL SAFE;
ALTER FUNCTION ulid_min_ulid_min_combine(ulid, ulid) IMMUTABLE PARALLEL SAFE;
ALTER FUNCTION ulid_max_ulid_max_state(ulid, ulid) IMMUTABLE PARALLEL SAFE;
ALTER FUNCTION ulid_max_ulid_max_combine(ulid, ulid) IMMUTABLE PARALLEL SAFE;

CREATE OR REPLACE AGGREGATE min(ulid) (
    SFUNC = ulid_min_ulid_min_state,
    STYPE = ulid,
    COMBINEFUNC = ulid_min_ulid_min_combine,
    PARALLEL = SAFE
);

CREATE OR REPLACE AGGREGATE max(ulid) (
    SFUNC = ulid_max_ulid_max_state,
    STYPE = ulid,
    COMBINEFUNC = ulid_max_ulid_max_combine,
    PARALLEL = SAFE
);

CREATE FUNCTION bytea_to_ulid(
  "input" bytea
) RETURNS ulid
IMMUTABLE STRICT PARALLEL SAFE
LANGUAGE c
AS 'MODULE_PATHNAME', 'bytea_to_ulid_wrapper';

CREATE CAST (
  bytea AS ulid
) WITH FUNCTION bytea_to_ulid(bytea) AS IMPLICIT;
