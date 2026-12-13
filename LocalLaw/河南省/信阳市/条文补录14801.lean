import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《信阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3
原文节选
第二十一条（节选）　在用重型汽车、船舶、非道路移动机械等未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的，应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施。
完整前件与应办分支
-/
def check_ea33ca1693db_21 : Rule :=
  ⟨"在用重型汽车、船舶、非道路移动机械等未按照规定安装排放控制系统或者排放控制系统不符合要求，不能达标排放的", "应当加装或者更换符合要求的排放控制系统，或者采取其他有效措施", .duty⟩
theorem rule_ea33ca1693db_21 (e : Evidence) :
    applyRule check_ea33ca1693db_21 e = result check_ea33ca1693db_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea33ca1693db_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea33ca1693db_21.response = .yes :=
  triggered_iff check_ea33ca1693db_21 e
example : tests check_ea33ca1693db_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
