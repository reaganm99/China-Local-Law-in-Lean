import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第四十六条（节选）　特别复杂的案件经批准后可以延期15日。
经准许或通过后的事项时序
-/
def check_f1f6318e690d_46 : Rule :=
  ⟨"特别复杂的案件经批准后", .positive, "可以延期15日"⟩
theorem rule_f1f6318e690d_46 (e : Evidence) :
    review check_f1f6318e690d_46 e = .inOrder ↔ e.scope check_f1f6318e690d_46.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f1f6318e690d_46.before = .yes ∧ requiredOutcome check_f1f6318e690d_46 e = .yes ∧
      e.secondRecorded check_f1f6318e690d_46.next = .yes ∧ ∃ i j, e.position check_f1f6318e690d_46.before = some i ∧
        e.position check_f1f6318e690d_46.next = some j ∧ i < j :=
  order_iff check_f1f6318e690d_46 e
example : tests check_f1f6318e690d_46 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
