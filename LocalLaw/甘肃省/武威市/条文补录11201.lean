import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十条（节选）　确需保留的，经所在市、县（区）人民政府同意后报省水行政主管部门批准。
经准许或通过后的事项时序
-/
def check_4e54edfe860c_20 : Rule :=
  ⟨"确需保留的，经所在市、县（区）人民政府同意后", .positive, "报省水行政主管部门批准"⟩
theorem rule_4e54edfe860c_20 (e : Evidence) :
    review check_4e54edfe860c_20 e = .inOrder ↔ e.scope check_4e54edfe860c_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_4e54edfe860c_20.before = .yes ∧ requiredOutcome check_4e54edfe860c_20 e = .yes ∧
      e.secondRecorded check_4e54edfe860c_20.next = .yes ∧ ∃ i j, e.position check_4e54edfe860c_20.before = some i ∧
        e.position check_4e54edfe860c_20.next = some j ∧ i < j :=
  order_iff check_4e54edfe860c_20 e
example : tests check_4e54edfe860c_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
