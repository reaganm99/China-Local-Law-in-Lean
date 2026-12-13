import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第五十二条（节选）　地方性法规另有规定的，从其规定。
另有规定援引核对
-/
def check_31c058ae6067_52 : Rule :=
  ⟨"", "地方性法规另有规定", "的，从其规定", .localRule, [], true⟩
theorem rule_31c058ae6067_52 (e : Evidence) :
    review check_31c058ae6067_52 e = branch check_31c058ae6067_52 ↔ matched check_31c058ae6067_52 e :=
  branch_iff check_31c058ae6067_52 e
example : tests check_31c058ae6067_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
