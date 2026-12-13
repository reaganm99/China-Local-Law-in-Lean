import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第八十二条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_d7f796a17a9e_82 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_d7f796a17a9e_82 (e : Evidence) :
    applyRule check_d7f796a17a9e_82 e = result check_d7f796a17a9e_82.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7f796a17a9e_82.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7f796a17a9e_82.response = .yes :=
  triggered_iff check_d7f796a17a9e_82 e
example : tests check_d7f796a17a9e_82 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
