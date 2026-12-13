import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十一条（节选）　市、县（市）、区人民政府古树名木主管部门根据古树名木资源普查、补充调查结果建立古树名木名录，报本级人民政府批准后依法公布。
经准许或通过后的事项时序
-/
def check_14725648f1b8_11 : Rule :=
  ⟨"市、县（市）、区人民政府古树名木主管部门根据古树名木资源普查、补充调查结果建立古树名木名录，报本级人民政府批准后", .positive, "依法公布"⟩
theorem rule_14725648f1b8_11 (e : Evidence) :
    review check_14725648f1b8_11 e = .inOrder ↔ e.scope check_14725648f1b8_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_14725648f1b8_11.before = .yes ∧ requiredOutcome check_14725648f1b8_11 e = .yes ∧
      e.secondRecorded check_14725648f1b8_11.next = .yes ∧ ∃ i j, e.position check_14725648f1b8_11.before = some i ∧
        e.position check_14725648f1b8_11.next = some j ∧ i < j :=
  order_iff check_14725648f1b8_11 e
example : tests check_14725648f1b8_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
