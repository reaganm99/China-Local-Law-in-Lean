import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第四十九条（节选）　乘客有冒用他人乘车证件、持伪造证件乘车或者其他故意逃票行为两次以上的，逃票信息可以依法纳入个人信用信息系统。
完整前件与可选分支
-/
def check_7cf88e5d32b3_49 : Rule :=
  ⟨"乘客有冒用他人乘车证件、持伪造证件乘车或者其他故意逃票行为两次以上的", "逃票信息可以依法纳入个人信用信息系统", .option⟩
theorem rule_7cf88e5d32b3_49 (e : Evidence) :
    applyRule check_7cf88e5d32b3_49 e = result check_7cf88e5d32b3_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cf88e5d32b3_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cf88e5d32b3_49.response = .yes :=
  triggered_iff check_7cf88e5d32b3_49 e
example : tests check_7cf88e5d32b3_49 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
