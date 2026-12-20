import std;
import industry_opcua from "..";

fn main() {
    let r = industry_opcua::read_node(2, 1001, 2450, 0);
    assert(r.ok && r.quality_good && r.value == 2450);

    let bad = industry_opcua::read_node(2, 1001, 0, 1);
    assert(!bad.ok && bad.rc == 2 && !bad.quality_good);
    assert(industry_opcua::opcua_diagnostic(bad.rc) == "bad_or_uncertain_opcua_status");
    print("E2E OK");
}
