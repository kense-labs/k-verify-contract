namespace verify_contract;

import std;
import .internal.verify_contract_core;

struct ContractVerdict {
    ok:      bool = false,
    rc:      i64  = 0,
    vacuous: bool = false,
}

inline fn contract_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "contract_check_timed_out"; }
    if rc == 2 { return "postcondition_violated"; }
    if rc == 3 { return "precondition_unmet_in_strict_mode"; }
    return "unknown_error";
}

inline fn check_contract(pre: bool, post: bool, timed_out: bool, strict_pre: bool) -> ContractVerdict {
    if timed_out {
        return ContractVerdict { ok: false, rc: 1, vacuous: false };
    }
    if !pre {
        if strict_pre {
            return ContractVerdict { ok: false, rc: 3, vacuous: true };
        }
        return ContractVerdict { ok: true, rc: 0, vacuous: true };
    }
    if !verify_contract_core::implies(pre, post) {
        return ContractVerdict { ok: false, rc: 2, vacuous: false };
    }
    return ContractVerdict { ok: true, rc: 0, vacuous: false };
}
