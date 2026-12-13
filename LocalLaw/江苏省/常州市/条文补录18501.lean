import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第八十四条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_b8e68550ffb2_84 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_b8e68550ffb2_84 (e : Evidence) :
    applyRule check_b8e68550ffb2_84 e = result check_b8e68550ffb2_84.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8e68550ffb2_84.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8e68550ffb2_84.response = .yes :=
  triggered_iff check_b8e68550ffb2_84 e
example : tests check_b8e68550ffb2_84 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第六十六条（节选）　本条例规定的行政处罚，按照城市管理综合执法规定应当由其他执法主体实施的，依照相关规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_b939f66f4944_66 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理综合执法规定应当由其他执法主体实施的", "依照相关规定执行", .referral⟩
theorem rule_b939f66f4944_66 (e : Evidence) :
    applyRule check_b939f66f4944_66 e = result check_b939f66f4944_66.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b939f66f4944_66.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b939f66f4944_66.response = .yes :=
  triggered_iff check_b939f66f4944_66 e
example : tests check_b939f66f4944_66 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
