import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第七条（节选）　物业管理区域的划分以有利于实施物业管理为原则，由物业管理行政主管部门综合考虑规划条件、建筑物规模、共用设施设备、业主人数、自然界限、住宅小区布局、社区建设等因素确定。
办理事项与权限核对
-/
def check_a9ee6ca36ba4_7 : Rule :=
  ⟨"物业管理区域的划分以有利于实施物业管理为原则，", "物业管理行政主管部门综合考虑规划条件、建筑物规模、共用设施设备、业主人数、自然界限、住宅小区布局、社区", none, "建设等因素确定", false⟩
theorem rule_a9ee6ca36ba4_7 (e : Evidence) :
    review check_a9ee6ca36ba4_7 e = seen check_a9ee6ca36ba4_7 ↔
    e.scope check_a9ee6ca36ba4_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a9ee6ca36ba4_7.principal = .yes ∧ e.competent check_a9ee6ca36ba4_7.principal check_a9ee6ca36ba4_7.act = .yes ∧
    partnerStatus check_a9ee6ca36ba4_7 e = .yes ∧ e.recorded check_a9ee6ca36ba4_7.act = .yes :=
  seen_iff check_a9ee6ca36ba4_7 e
example : tests check_a9ee6ca36ba4_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第十八条（节选）　业主、物业使用人对物业服务有特别要求的，由业主、物业使用人与物业服务人另行约定。
办理事项与权限核对
-/
def check_a9ee6ca36ba4_18 : Rule :=
  ⟨"业主、物业使用人对物业服务有特别要求的，", "业主、物业使用人与物业服务人", none, "另行约定", false⟩
theorem rule_a9ee6ca36ba4_18 (e : Evidence) :
    review check_a9ee6ca36ba4_18 e = seen check_a9ee6ca36ba4_18 ↔
    e.scope check_a9ee6ca36ba4_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a9ee6ca36ba4_18.principal = .yes ∧ e.competent check_a9ee6ca36ba4_18.principal check_a9ee6ca36ba4_18.act = .yes ∧
    partnerStatus check_a9ee6ca36ba4_18 e = .yes ∧ e.recorded check_a9ee6ca36ba4_18.act = .yes :=
  seen_iff check_a9ee6ca36ba4_18 e
example : tests check_a9ee6ca36ba4_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
