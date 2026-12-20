import std;
import industry_opcua from "..";

fn main() {
    let r = industry_opcua::read_node(2, 1001, 2450, 0);
    assert(r.ok && r.quality_good && r.value == 2450);

    let bad = industry_opcua::read_node(2, 1001, 0, 1);
    assert(!bad.ok && bad.rc == 2 && !bad.quality_good);
    assert(industry_opcua::opcua_diagnostic(bad.rc) == "bad_or_uncertain_opcua_status");

    let b1 = industry_opcua::read_node(2, 0, 0, 0);
    assert(!b1.ok && b1.rc == 1);
    let b2_bad = industry_opcua::read_node(2, 1001, 0, 2);
    assert(!b2_bad.ok && b2_bad.rc == 2);
    assert(industry_opcua::opcua_diagnostic(0) == "ok");
    assert(industry_opcua::opcua_diagnostic(1) == "invalid_opcua_node_identifier");
    print("E2E OK");
}
