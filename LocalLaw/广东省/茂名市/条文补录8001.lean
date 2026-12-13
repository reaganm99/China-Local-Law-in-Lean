import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第十五条（节选）　除法律法规另有规定外，优质化州柚生产基地及周边保护距离内，不得新建、改建、扩建影响化州柚生产环境的建设项目。
另有规定例外核对
-/
def check_b07f33457eb2_15 : Rule :=
  ⟨"除", "法律法规另有规定", "外，优质化州柚生产基地及周边保护距离内，不得新建、改建、扩建影响化州柚生产环境的建设项目", .law, [.regulation], false⟩
theorem rule_b07f33457eb2_15 (e : Evidence) :
    review check_b07f33457eb2_15 e = branch check_b07f33457eb2_15 ↔ matched check_b07f33457eb2_15 e :=
  branch_iff check_b07f33457eb2_15 e
example : tests check_b07f33457eb2_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
