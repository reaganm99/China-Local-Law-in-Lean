import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第十二条（节选）　管委会提出行使有关行政职权的目录，依照法定程序报有权机关批准后，向社会公布并实施。
经准许或通过后的事项时序
-/
def check_35dabc10bc83_12 : Rule :=
  ⟨"管委会提出行使有关行政职权的目录，依照法定程序报有权机关批准后", .positive, "，向社会公布并实施"⟩
theorem rule_35dabc10bc83_12 (e : Evidence) :
    review check_35dabc10bc83_12 e = .inOrder ↔ e.scope check_35dabc10bc83_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_35dabc10bc83_12.before = .yes ∧ requiredOutcome check_35dabc10bc83_12 e = .yes ∧
      e.secondRecorded check_35dabc10bc83_12.next = .yes ∧ ∃ i j, e.position check_35dabc10bc83_12.before = some i ∧
        e.position check_35dabc10bc83_12.next = some j ∧ i < j :=
  order_iff check_35dabc10bc83_12 e
example : tests check_35dabc10bc83_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
