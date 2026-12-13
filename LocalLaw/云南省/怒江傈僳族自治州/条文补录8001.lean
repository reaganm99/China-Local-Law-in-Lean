import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《怒江傈僳族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02
原文节选
第五条（节选）　法律对自治州制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_78147a4f1b2b_5 : Rule :=
  ⟨"", "法律对自治州制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_78147a4f1b2b_5 (e : Evidence) :
    review check_78147a4f1b2b_5 e = branch check_78147a4f1b2b_5 ↔ matched check_78147a4f1b2b_5 e :=
  branch_iff check_78147a4f1b2b_5 e
example : tests check_78147a4f1b2b_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
