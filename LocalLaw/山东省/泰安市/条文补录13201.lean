import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_c99f1a381330_34 : Rule :=
  ⟨"对违反本条例规定的行为，法律、法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_c99f1a381330_34 (e : Evidence) :
    applyRule check_c99f1a381330_34 e = result check_c99f1a381330_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c99f1a381330_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c99f1a381330_34.response = .yes :=
  triggered_iff check_c99f1a381330_34 e
example : tests check_c99f1a381330_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文节选
第三十条（节选）　对违反本条例规定的行为，法律、行政法规已经规定法律责任的，适用其规定。
完整前件与适用依据分支
-/
def check_95b86cd61084_30 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已经规定法律责任的", "适用其规定", .referral⟩
theorem rule_95b86cd61084_30 (e : Evidence) :
    applyRule check_95b86cd61084_30 e = result check_95b86cd61084_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95b86cd61084_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95b86cd61084_30.response = .yes :=
  triggered_iff check_95b86cd61084_30 e
example : tests check_95b86cd61084_30 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
