ALTER OPERATOR FAMILY ulid_btree_ops USING btree ADD
    FUNCTION 4 (ulid, ulid) btequalimage(oid);

ALTER FUNCTION gen_ulid() PARALLEL SAFE;
ALTER FUNCTION gen_monotonic_ulid() PARALLEL SAFE;
