"use strict";
const assert=require("node:assert/strict");
function isDomain2Passed(score){return Number.isInteger(score)&&score>=22&&score<=25;}
assert.equal(isDomain2Passed(21),false,"21/25 must fail");
assert.equal(isDomain2Passed(22),true,"22/25 must pass");
assert.equal(isDomain2Passed(23),true,"23/25 must pass");
assert.equal(isDomain2Passed(25),true,"25/25 must pass");
assert.equal(isDomain2Passed(0),false,"0/25 must fail");
assert.equal(isDomain2Passed(26),false,"scores above 25 must be rejected");
console.log("PASS: domain 2 validation threshold tests (21/25 fail; 22/25 pass; bounds checked).");
