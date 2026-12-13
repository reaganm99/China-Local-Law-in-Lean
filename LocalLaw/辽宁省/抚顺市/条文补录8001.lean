import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《抚顺市技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698
原文节选
第十五条（节选）　国家对其资质另有规定的从其规定。
另有规定援引核对
-/
def check_c890c1d4b3fe_15 : Rule :=
  ⟨"", "国家对其资质另有规定", "的从其规定", .state, [], true⟩
theorem rule_c890c1d4b3fe_15 (e : Evidence) :
    review check_c890c1d4b3fe_15 e = branch check_c890c1d4b3fe_15 ↔ matched check_c890c1d4b3fe_15 e :=
  branch_iff check_c890c1d4b3fe_15 e
example : tests check_c890c1d4b3fe_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

end LocalLaw.Supplement
