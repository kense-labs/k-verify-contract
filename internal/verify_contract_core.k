namespace verify_contract_core;

import std;

inline fn implies(pre: bool, post: bool) -> bool {
    return !pre || post;
}
