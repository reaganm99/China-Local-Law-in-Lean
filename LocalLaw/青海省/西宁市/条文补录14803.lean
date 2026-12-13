import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第四十一条（节选）　对破损的，应当及时修复或更换。
完整前件与应办分支
-/
def check_c1b654bc03ab_41 : Rule :=
  ⟨"对破损的", "应当及时修复或更换", .duty⟩
theorem rule_c1b654bc03ab_41 (e : Evidence) :
    applyRule check_c1b654bc03ab_41 e = result check_c1b654bc03ab_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1b654bc03ab_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1b654bc03ab_41.response = .yes :=
  triggered_iff check_c1b654bc03ab_41 e
example : tests check_c1b654bc03ab_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第五十八条（节选）　当事人对市容环境卫生行政主管部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
完整前件与可选分支
-/
def check_c1b654bc03ab_58 : Rule :=
  ⟨"当事人对市容环境卫生行政主管部门作出的具体行政行为不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_c1b654bc03ab_58 (e : Evidence) :
    applyRule check_c1b654bc03ab_58 e = result check_c1b654bc03ab_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c1b654bc03ab_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c1b654bc03ab_58.response = .yes :=
  triggered_iff check_c1b654bc03ab_58 e
example : tests check_c1b654bc03ab_58 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
