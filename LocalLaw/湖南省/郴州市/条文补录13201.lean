import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第二十七条（节选）　违反本条例其他规定，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_52d8074c8eb8_27 : Rule :=
  ⟨"违反本条例其他规定，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_52d8074c8eb8_27 (e : Evidence) :
    applyRule check_52d8074c8eb8_27 e = result check_52d8074c8eb8_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52d8074c8eb8_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52d8074c8eb8_27.response = .yes :=
  triggered_iff check_52d8074c8eb8_27 e
example : tests check_52d8074c8eb8_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第二十七条（节选）　违反本条例其他规定，法律、法规规定了法律责任的，从其规定。
完整前件与适用依据分支
-/
def check_72061826798d_27 : Rule :=
  ⟨"违反本条例其他规定，法律、法规规定了法律责任的", "从其规定", .referral⟩
theorem rule_72061826798d_27 (e : Evidence) :
    applyRule check_72061826798d_27 e = result check_72061826798d_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_72061826798d_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_72061826798d_27.response = .yes :=
  triggered_iff check_72061826798d_27 e
example : tests check_72061826798d_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郴州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a
原文节选
第四十一条（节选）　违反本条例的规定，有关法律、法规已有法律责任规定的，依照其规定处理。
完整前件与适用依据分支
-/
def check_f75dcba1fc6f_41 : Rule :=
  ⟨"违反本条例的规定，有关法律、法规已有法律责任规定的", "依照其规定处理", .referral⟩
theorem rule_f75dcba1fc6f_41 (e : Evidence) :
    applyRule check_f75dcba1fc6f_41 e = result check_f75dcba1fc6f_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f75dcba1fc6f_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f75dcba1fc6f_41.response = .yes :=
  triggered_iff check_f75dcba1fc6f_41 e
example : tests check_f75dcba1fc6f_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
