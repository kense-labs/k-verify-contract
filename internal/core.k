namespace core;

import std;

fn implies(pre: bool, post: bool) -> bool {
    return !pre || post;
}
