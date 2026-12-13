import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第二十八条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_b2a94ee0afa3_28 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_b2a94ee0afa3_28 (e : Evidence) :
    applyRule check_b2a94ee0afa3_28 e = result check_b2a94ee0afa3_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b2a94ee0afa3_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b2a94ee0afa3_28.response = .yes :=
  triggered_iff check_b2a94ee0afa3_28 e
example : tests check_b2a94ee0afa3_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第三十五条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_599dd72c644a_35 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_599dd72c644a_35 (e : Evidence) :
    applyRule check_599dd72c644a_35 e = result check_599dd72c644a_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_599dd72c644a_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_599dd72c644a_35.response = .yes :=
  triggered_iff check_599dd72c644a_35 e
example : tests check_599dd72c644a_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第四十六条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_8a8b041c14cb_46 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_8a8b041c14cb_46 (e : Evidence) :
    applyRule check_8a8b041c14cb_46 e = result check_8a8b041c14cb_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a8b041c14cb_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a8b041c14cb_46.response = .yes :=
  triggered_iff check_8a8b041c14cb_46 e
example : tests check_8a8b041c14cb_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
