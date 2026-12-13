import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第三十五条（节选）　本实施办法报经四川省人民代表大会常务委员会批准后公布实施。
经准许或通过后的事项时序
-/
def check_10943c2a2fd2_35 : Rule :=
  ⟨"本实施办法报经四川省人民代表大会常务委员会批准后", .positive, "公布实施"⟩
theorem rule_10943c2a2fd2_35 (e : Evidence) :
    review check_10943c2a2fd2_35 e = .inOrder ↔ e.scope check_10943c2a2fd2_35.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_10943c2a2fd2_35.before = .yes ∧ requiredOutcome check_10943c2a2fd2_35 e = .yes ∧
      e.secondRecorded check_10943c2a2fd2_35.next = .yes ∧ ∃ i j, e.position check_10943c2a2fd2_35.before = some i ∧
        e.position check_10943c2a2fd2_35.next = some j ∧ i < j :=
  order_iff check_10943c2a2fd2_35 e
example : tests check_10943c2a2fd2_35 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
