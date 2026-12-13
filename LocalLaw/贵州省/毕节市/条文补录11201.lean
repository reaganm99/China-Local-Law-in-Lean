import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第十三条（节选）　在风景名胜区内从事建设活动的，应当经管委会审核后，依法办理审批手续。
前一环节结束后的事项时序
-/
def check_8682d7e20e7c_13 : Rule :=
  ⟨"在风景名胜区内从事建设活动的，应当经管委会审核后", .done, "，依法办理审批手续"⟩
theorem rule_8682d7e20e7c_13 (e : Evidence) :
    review check_8682d7e20e7c_13 e = .inOrder ↔ e.scope check_8682d7e20e7c_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8682d7e20e7c_13.before = .yes ∧ requiredOutcome check_8682d7e20e7c_13 e = .yes ∧
      e.secondRecorded check_8682d7e20e7c_13.next = .yes ∧ ∃ i j, e.position check_8682d7e20e7c_13.before = some i ∧
        e.position check_8682d7e20e7c_13.next = some j ∧ i < j :=
  order_iff check_8682d7e20e7c_13 e
example : tests check_8682d7e20e7c_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
