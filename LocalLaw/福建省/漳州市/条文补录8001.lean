import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第二十三条（节选）　违反本办法规定的行为，法律法规已有规定的从其规定。
另有规定援引核对
-/
def check_d9b4be4ef8e4_23 : Rule :=
  ⟨"违反本办法规定的行为，", "法律法规已有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_d9b4be4ef8e4_23 (e : Evidence) :
    review check_d9b4be4ef8e4_23 e = branch check_d9b4be4ef8e4_23 ↔ matched check_d9b4be4ef8e4_23 e :=
  branch_iff check_d9b4be4ef8e4_23 e
example : tests check_d9b4be4ef8e4_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
