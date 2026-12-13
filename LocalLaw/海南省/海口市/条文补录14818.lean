import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第十六条（节选）　市环境卫生行政主管部门可以根据国家、本省的有关规定和本市实际情况，提出生活垃圾分类调整方案，经市人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_3275fa3ccb9d_16 : Rule :=
  ⟨"市环境卫生行政主管部门可以根据国家、本省的有关规定和本市实际情况，提出生活垃圾分类调整方案，经市人民政府批准后", .positive, "公布实施"⟩
theorem rule_3275fa3ccb9d_16 (e : Evidence) :
    review check_3275fa3ccb9d_16 e = .inOrder ↔ e.scope check_3275fa3ccb9d_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3275fa3ccb9d_16.before = .yes ∧ requiredOutcome check_3275fa3ccb9d_16 e = .yes ∧
      e.secondRecorded check_3275fa3ccb9d_16.next = .yes ∧ ∃ i j, e.position check_3275fa3ccb9d_16.before = some i ∧
        e.position check_3275fa3ccb9d_16.next = some j ∧ i < j :=
  order_iff check_3275fa3ccb9d_16 e
example : tests check_3275fa3ccb9d_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
