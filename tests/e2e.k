import std;
import verify_contract from "..";

fn main() {
    let r1 = verify_contract::check_contract(true, true, false, true);
    assert(r1.ok && !r1.vacuous);
    let r2 = verify_contract::check_contract(true, false, false, false);
    assert(!r2.ok && r2.rc == 2);
    assert(verify_contract::contract_diagnostic(r2.rc) == "postcondition_violated");

    let t = verify_contract::check_contract(true, true, true, false);
    assert(!t.ok && t.rc == 1);
    assert(verify_contract::contract_diagnostic(3) == "precondition_unmet_in_strict_mode");
    assert(verify_contract::contract_diagnostic(99) == "unknown_error");
    let v1 = verify_contract::check_contract(false, false, false, true);
    assert(!v1.ok && v1.rc == 3 && v1.vacuous);
    let v2 = verify_contract::check_contract(false, false, false, false);
    assert(v2.ok && v2.vacuous);
    print("E2E OK");
}
