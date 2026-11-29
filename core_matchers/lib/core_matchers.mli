(** Matchers for Jane Street [Core] containers, kept apart from [Matchers] so
    that [matchers] itself needs only the standard library and OUnit2. *)

val contains_entry :
  'k -> 'v Matchers.matcher -> ('k, 'v, 'cmp) Core.Map.t Matchers.matcher
(** [contains_entry key matcher] checks the map contains [key] and the value
    satisfies [matcher]. Fails if key is missing.

    Example:
    {[
    assert_that metrics (contains_entry TotalPnl (float_equal 1234.0))
    ]} *)

val map_includes :
  ('k * 'v Matchers.matcher) list -> ('k, 'v, 'cmp) Core.Map.t Matchers.matcher
(** [map_includes entries] checks the map contains all listed entries. The map
    may contain additional keys not listed.

    Example:
    {[
    assert_that metrics
      (map_includes
         [ (TotalPnl, float_equal 1234.0); (WinRate, float_equal 60.0) ])
    ]} *)
