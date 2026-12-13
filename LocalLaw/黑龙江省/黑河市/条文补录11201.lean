import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第十二条（节选）　热价实行政府定价，由市、县（市）价格主管部门按照国家相关规定核定，报当地人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_1ea02266a5bf_12 : Rule :=
  ⟨"热价实行政府定价，由市、县（市）价格主管部门按照国家相关规定核定，报当地人民政府批准后", .positive, "公布实施"⟩
theorem rule_1ea02266a5bf_12 (e : Evidence) :
    review check_1ea02266a5bf_12 e = .inOrder ↔ e.scope check_1ea02266a5bf_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1ea02266a5bf_12.before = .yes ∧ requiredOutcome check_1ea02266a5bf_12 e = .yes ∧
      e.secondRecorded check_1ea02266a5bf_12.next = .yes ∧ ∃ i j, e.position check_1ea02266a5bf_12.before = some i ∧
        e.position check_1ea02266a5bf_12.next = some j ∧ i < j :=
  order_iff check_1ea02266a5bf_12 e
example : tests check_1ea02266a5bf_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
