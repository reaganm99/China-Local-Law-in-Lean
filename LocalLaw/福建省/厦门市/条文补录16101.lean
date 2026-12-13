import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第二十二条（节选）　劳动者依法享受产假、节育手术假期间，已参加职工生育保险的，按照有关职工生育保险的规定享受生育保险待遇；
分句明示条件·完整前件与适用依据分支
-/
def check_6a04c9e59538_22 : Rule :=
  ⟨"劳动者依法享受产假、节育手术假期间，已参加职工生育保险的", "按照有关职工生育保险的规定享受生育保险待遇", .referral⟩
theorem rule_6a04c9e59538_22 (e : Evidence) :
    applyRule check_6a04c9e59538_22 e = result check_6a04c9e59538_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a04c9e59538_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a04c9e59538_22.response = .yes :=
  triggered_iff check_6a04c9e59538_22 e
example : tests check_6a04c9e59538_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
