import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第二十六条（节选）　市、县（市、区）排水主管部门应当对排水户实施分级分类管理，具体办法由市排水主管部门制定，经市人民政府批准后向社会公布。
经准许或通过后的事项时序
-/
def check_3f62efd9da1e_26 : Rule :=
  ⟨"市、县（市、区）排水主管部门应当对排水户实施分级分类管理，具体办法由市排水主管部门制定，经市人民政府批准后", .positive, "向社会公布"⟩
theorem rule_3f62efd9da1e_26 (e : Evidence) :
    review check_3f62efd9da1e_26 e = .inOrder ↔ e.scope check_3f62efd9da1e_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3f62efd9da1e_26.before = .yes ∧ requiredOutcome check_3f62efd9da1e_26 e = .yes ∧
      e.secondRecorded check_3f62efd9da1e_26.next = .yes ∧ ∃ i j, e.position check_3f62efd9da1e_26.before = some i ∧
        e.position check_3f62efd9da1e_26.next = some j ∧ i < j :=
  order_iff check_3f62efd9da1e_26 e
example : tests check_3f62efd9da1e_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
