import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第二十九条（节选）　实行市场调节价的，由经营管理者参照政府定价，根据市场情况、服务条件等因素依法自主确定停车收费标准。
完整前件与指定办理分支
-/
def check_222aa06450e5_29 : Rule :=
  ⟨"实行市场调节价的", "由经营管理者参照政府定价，根据市场情况、服务条件等因素依法自主确定停车收费标准", .assignment⟩
theorem rule_222aa06450e5_29 (e : Evidence) :
    applyRule check_222aa06450e5_29 e = result check_222aa06450e5_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_222aa06450e5_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_222aa06450e5_29.response = .yes :=
  triggered_iff check_222aa06450e5_29 e
example : tests check_222aa06450e5_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
