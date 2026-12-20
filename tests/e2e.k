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
    print("E2E OK");
}
