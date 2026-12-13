import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第二十三条（节选）　2.在收费停车场停放车辆的，按照规定支付停车服务费；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7ffe1730425c_23 : Rule :=
  ⟨"2.在收费停车场停放车辆的", "按照规定支付停车服务费", .referral⟩
theorem rule_7ffe1730425c_23 (e : Evidence) :
    applyRule check_7ffe1730425c_23 e = result check_7ffe1730425c_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ffe1730425c_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ffe1730425c_23.response = .yes :=
  triggered_iff check_7ffe1730425c_23 e
example : tests check_7ffe1730425c_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
