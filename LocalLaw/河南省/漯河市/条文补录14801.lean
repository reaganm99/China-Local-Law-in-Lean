import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第四十五条（节选）　经审查符合规划要求的，城乡规划主管部门应当在法定期限内核发乡村建设规划许可证。
完整前件与应办分支
-/
def check_a828623c4362_45 : Rule :=
  ⟨"经审查符合规划要求的", "城乡规划主管部门应当在法定期限内核发乡村建设规划许可证", .duty⟩
theorem rule_a828623c4362_45 (e : Evidence) :
    applyRule check_a828623c4362_45 e = result check_a828623c4362_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a828623c4362_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a828623c4362_45.response = .yes :=
  triggered_iff check_a828623c4362_45 e
example : tests check_a828623c4362_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第四十六条（节选）　经审查符合规划的，乡、镇人民政府应当自接到申请之日起十个工作日内核发乡村建设规划许可证。
完整前件与应办分支
-/
def check_a828623c4362_46 : Rule :=
  ⟨"经审查符合规划的", "乡、镇人民政府应当自接到申请之日起十个工作日内核发乡村建设规划许可证", .duty⟩
theorem rule_a828623c4362_46 (e : Evidence) :
    applyRule check_a828623c4362_46 e = result check_a828623c4362_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a828623c4362_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a828623c4362_46.response = .yes :=
  triggered_iff check_a828623c4362_46 e
example : tests check_a828623c4362_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
