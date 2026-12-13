import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第四十五条（节选）　违反本条例规定的行为，有关法律法规另有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_70e8aa592c56_45 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律法规另有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_70e8aa592c56_45 (e : Evidence) :
    review check_70e8aa592c56_45 e = branch check_70e8aa592c56_45 ↔ matched check_70e8aa592c56_45 e :=
  branch_iff check_70e8aa592c56_45 e
example : tests check_70e8aa592c56_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
