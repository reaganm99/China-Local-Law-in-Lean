import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第三十一条（节选）　农村村民未经批准、超出批准用地范围或者采取欺骗手段骗取批准，违法占用土地进行住房建设的，依照《中华人民共和国土地管理法》等法律法规进行处理。
完整前件与适用依据分支
-/
def check_22518f8f11f9_31 : Rule :=
  ⟨"农村村民未经批准、超出批准用地范围或者采取欺骗手段骗取批准，违法占用土地进行住房建设的", "依照《中华人民共和国土地管理法》等法律法规进行处理", .referral⟩
theorem rule_22518f8f11f9_31 (e : Evidence) :
    applyRule check_22518f8f11f9_31 e = result check_22518f8f11f9_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22518f8f11f9_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22518f8f11f9_31.response = .yes :=
  triggered_iff check_22518f8f11f9_31 e
example : tests check_22518f8f11f9_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第四十八条（节选）　违反本条例其他规定，有关法律法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_3903067399c5_48 : Rule :=
  ⟨"违反本条例其他规定，有关法律法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_3903067399c5_48 (e : Evidence) :
    applyRule check_3903067399c5_48 e = result check_3903067399c5_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3903067399c5_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3903067399c5_48.response = .yes :=
  triggered_iff check_3903067399c5_48 e
example : tests check_3903067399c5_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
