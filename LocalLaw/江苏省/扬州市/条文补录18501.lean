import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第五十三条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_0512061ac914_53 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "从其规定", .referral⟩
theorem rule_0512061ac914_53 (e : Evidence) :
    applyRule check_0512061ac914_53 e = result check_0512061ac914_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0512061ac914_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0512061ac914_53.response = .yes :=
  triggered_iff check_0512061ac914_53 e
example : tests check_0512061ac914_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第三十九条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_6a78c034ec17_39 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "从其规定", .referral⟩
theorem rule_6a78c034ec17_39 (e : Evidence) :
    applyRule check_6a78c034ec17_39 e = result check_6a78c034ec17_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a78c034ec17_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a78c034ec17_39.response = .yes :=
  triggered_iff check_6a78c034ec17_39 e
example : tests check_6a78c034ec17_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
