import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第十二条（节选）　农村供水工程经验收合格后，方可投入使用。
经准许或通过后的事项时序
-/
def check_dc4831d2befc_12 : Rule :=
  ⟨"农村供水工程经验收合格后", .positive, "，方可投入使用"⟩
theorem rule_dc4831d2befc_12 (e : Evidence) :
    review check_dc4831d2befc_12 e = .inOrder ↔ e.scope check_dc4831d2befc_12.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_dc4831d2befc_12.before = .yes ∧ requiredOutcome check_dc4831d2befc_12 e = .yes ∧
      e.secondRecorded check_dc4831d2befc_12.next = .yes ∧ ∃ i j, e.position check_dc4831d2befc_12.before = some i ∧
        e.position check_dc4831d2befc_12.next = some j ∧ i < j :=
  order_iff check_dc4831d2befc_12 e
example : tests check_dc4831d2befc_12 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
