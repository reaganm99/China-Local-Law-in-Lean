import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第五十四条（节选）　地方性法规另有规定的，从其规定。
另有规定援引核对
-/
def check_f499fe853f4c_54 : Rule :=
  ⟨"", "地方性法规另有规定", "的，从其规定", .localRule, [], true⟩
theorem rule_f499fe853f4c_54 (e : Evidence) :
    review check_f499fe853f4c_54 e = branch check_f499fe853f4c_54 ↔ matched check_f499fe853f4c_54 e :=
  branch_iff check_f499fe853f4c_54 e
example : tests check_f499fe853f4c_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
