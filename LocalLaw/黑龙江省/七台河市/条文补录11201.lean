import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第七十七条（节选）　市人民代表大会及其常务委员会修改、废止地方性法规，报省人民代表大会常务委员会审查批准后生效。
经准许或通过后的事项时序
-/
def check_d623301e6458_77 : Rule :=
  ⟨"市人民代表大会及其常务委员会修改、废止地方性法规，报省人民代表大会常务委员会审查批准后", .positive, "生效"⟩
theorem rule_d623301e6458_77 (e : Evidence) :
    review check_d623301e6458_77 e = .inOrder ↔ e.scope check_d623301e6458_77.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d623301e6458_77.before = .yes ∧ requiredOutcome check_d623301e6458_77 e = .yes ∧
      e.secondRecorded check_d623301e6458_77.next = .yes ∧ ∃ i j, e.position check_d623301e6458_77.before = some i ∧
        e.position check_d623301e6458_77.next = some j ∧ i < j :=
  order_iff check_d623301e6458_77 e
example : tests check_d623301e6458_77 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
