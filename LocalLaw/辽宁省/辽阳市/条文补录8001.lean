import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第二十九条（节选）　法律法规对旅游经营者、旅游从业人员其他违法行为已有处理规定的，从其规定。
另有规定援引核对
-/
def check_a1555adecda5_29 : Rule :=
  ⟨"", "法律法规对旅游经营者、旅游从业人员其他违法行为已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a1555adecda5_29 (e : Evidence) :
    review check_a1555adecda5_29 e = branch check_a1555adecda5_29 ↔ matched check_a1555adecda5_29 e :=
  branch_iff check_a1555adecda5_29 e
example : tests check_a1555adecda5_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
