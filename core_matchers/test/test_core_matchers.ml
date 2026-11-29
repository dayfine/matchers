open Core
open OUnit2
open Matchers
open Core_matchers

let assert_fails f =
  let raised =
    try
      f ();
      false
    with _ -> true
  in
  if not raised then assert_failure "Expected the matcher to fail"

let metrics = String.Map.of_alist_exn [ ("pnl", 1234.0); ("win_rate", 60.0) ]

let test_contains_entry_passes _ =
  assert_that metrics (contains_entry "pnl" (float_equal 1234.0))

let test_contains_entry_fails_on_missing_key _ =
  assert_fails (fun () ->
      assert_that metrics (contains_entry "sharpe" (float_equal 1.0)))

let test_contains_entry_fails_on_wrong_value _ =
  assert_fails (fun () ->
      assert_that metrics (contains_entry "pnl" (float_equal 1.0)))

let test_map_includes_passes_on_a_subset _ =
  assert_that metrics (map_includes [ ("win_rate", float_equal 60.0) ])

let test_map_includes_fails_on_missing_key _ =
  assert_fails (fun () ->
      assert_that metrics
        (map_includes
           [ ("pnl", float_equal 1234.0); ("sharpe", float_equal 1.0) ]))

let suite =
  "core_matchers"
  >::: [
         "contains_entry passes" >:: test_contains_entry_passes;
         "contains_entry fails on a missing key"
         >:: test_contains_entry_fails_on_missing_key;
         "contains_entry fails on a wrong value"
         >:: test_contains_entry_fails_on_wrong_value;
         "map_includes passes on a subset"
         >:: test_map_includes_passes_on_a_subset;
         "map_includes fails on a missing key"
         >:: test_map_includes_fails_on_missing_key;
       ]

let () = run_test_tt_main suite
