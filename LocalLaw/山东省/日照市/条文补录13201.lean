import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第三十三条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_786d8fad970a_33 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_786d8fad970a_33 (e : Evidence) :
    applyRule check_786d8fad970a_33 e = result check_786d8fad970a_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_786d8fad970a_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_786d8fad970a_33.response = .yes :=
  triggered_iff check_786d8fad970a_33 e
example : tests check_786d8fad970a_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_0246cfbb068a_43 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_0246cfbb068a_43 (e : Evidence) :
    applyRule check_0246cfbb068a_43 e = result check_0246cfbb068a_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0246cfbb068a_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0246cfbb068a_43.response = .yes :=
  triggered_iff check_0246cfbb068a_43 e
example : tests check_0246cfbb068a_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第三十三条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_8be92b1744b7_33 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_8be92b1744b7_33 (e : Evidence) :
    applyRule check_8be92b1744b7_33 e = result check_8be92b1744b7_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8be92b1744b7_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8be92b1744b7_33.response = .yes :=
  triggered_iff check_8be92b1744b7_33 e
example : tests check_8be92b1744b7_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
