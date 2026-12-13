import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第五十五条（节选）　违反本条例规定的行为，国家有关法律、法规已经作出行政处罚规定的，从其规定。
另有规定援引核对
-/
def check_b3d531296679_55 : Rule :=
  ⟨"违反本条例规定的行为，", "国家有关法律、法规已经作出行政处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_b3d531296679_55 (e : Evidence) :
    review check_b3d531296679_55 e = branch check_b3d531296679_55 ↔ matched check_b3d531296679_55 e :=
  branch_iff check_b3d531296679_55 e
example : tests check_b3d531296679_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
