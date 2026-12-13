import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十六条（节选）　市人民代表大会及其常务委员会修改、废止地方性法规，报省人大常委会审查批准后生效。
经准许或通过后的事项时序
-/
def check_90be3d8a3bbb_16 : Rule :=
  ⟨"市人民代表大会及其常务委员会修改、废止地方性法规，报省人大常委会审查批准后", .positive, "生效"⟩
theorem rule_90be3d8a3bbb_16 (e : Evidence) :
    review check_90be3d8a3bbb_16 e = .inOrder ↔ e.scope check_90be3d8a3bbb_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_90be3d8a3bbb_16.before = .yes ∧ requiredOutcome check_90be3d8a3bbb_16 e = .yes ∧
      e.secondRecorded check_90be3d8a3bbb_16.next = .yes ∧ ∃ i j, e.position check_90be3d8a3bbb_16.before = some i ∧
        e.position check_90be3d8a3bbb_16.next = some j ∧ i < j :=
  order_iff check_90be3d8a3bbb_16 e
example : tests check_90be3d8a3bbb_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
