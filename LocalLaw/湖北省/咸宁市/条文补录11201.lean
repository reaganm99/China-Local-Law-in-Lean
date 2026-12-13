import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第二十条（节选）　拟提请市人民代表大会会议审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后，决定提请市人民代表大会会议审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_e2c60e2ae236_20 : Rule :=
  ⟨"拟提请市人民代表大会会议审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后", .done, "，决定提请市人民代表大会会议审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_e2c60e2ae236_20 (e : Evidence) :
    review check_e2c60e2ae236_20 e = .inOrder ↔ e.scope check_e2c60e2ae236_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e2c60e2ae236_20.before = .yes ∧ requiredOutcome check_e2c60e2ae236_20 e = .yes ∧
      e.secondRecorded check_e2c60e2ae236_20.next = .yes ∧ ∃ i j, e.position check_e2c60e2ae236_20.before = some i ∧
        e.position check_e2c60e2ae236_20.next = some j ∧ i < j :=
  order_iff check_e2c60e2ae236_20 e
example : tests check_e2c60e2ae236_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
