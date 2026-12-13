import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第八条（节选）　保护区、准保护区范围的划定、调整和取消，由市人民政府提出方案，报省人民政府批准后公布实施。
经准许或通过后的事项时序
-/
def check_d080b10cadfd_8 : Rule :=
  ⟨"保护区、准保护区范围的划定、调整和取消，由市人民政府提出方案，报省人民政府批准后", .positive, "公布实施"⟩
theorem rule_d080b10cadfd_8 (e : Evidence) :
    review check_d080b10cadfd_8 e = .inOrder ↔ e.scope check_d080b10cadfd_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d080b10cadfd_8.before = .yes ∧ requiredOutcome check_d080b10cadfd_8 e = .yes ∧
      e.secondRecorded check_d080b10cadfd_8.next = .yes ∧ ∃ i j, e.position check_d080b10cadfd_8.before = some i ∧
        e.position check_d080b10cadfd_8.next = some j ∧ i < j :=
  order_iff check_d080b10cadfd_8 e
example : tests check_d080b10cadfd_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
