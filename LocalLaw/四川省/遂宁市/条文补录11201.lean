import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第十四条（节选）　农贸市场改建、扩建时，确需设立临时农贸市场的，由商务部门会同有关部门论证同意后，方可设立。
经准许或通过后的事项时序
-/
def check_e89975e9bbcb_14 : Rule :=
  ⟨"农贸市场改建、扩建时，确需设立临时农贸市场的，由商务部门会同有关部门论证同意后", .positive, "，方可设立"⟩
theorem rule_e89975e9bbcb_14 (e : Evidence) :
    review check_e89975e9bbcb_14 e = .inOrder ↔ e.scope check_e89975e9bbcb_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e89975e9bbcb_14.before = .yes ∧ requiredOutcome check_e89975e9bbcb_14 e = .yes ∧
      e.secondRecorded check_e89975e9bbcb_14.next = .yes ∧ ∃ i j, e.position check_e89975e9bbcb_14.before = some i ∧
        e.position check_e89975e9bbcb_14.next = some j ∧ i < j :=
  order_iff check_e89975e9bbcb_14 e
example : tests check_e89975e9bbcb_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
