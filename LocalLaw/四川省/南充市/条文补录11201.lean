import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第十八条（节选）　立法规划草案和年度立法计划草案经市人民代表大会法制委员会审议后，提请市人民代表大会常务委员会主任会议通过，报省人民代表大会常务委员会，印发市人民代表大会常务委员会会议，并向社会公布。
前一环节结束后的事项时序
-/
def check_d463517bf8b4_18 : Rule :=
  ⟨"立法规划草案和年度立法计划草案经市人民代表大会法制委员会审议后", .done, "，提请市人民代表大会常务委员会主任会议通过，报省人民代表大会常务委员会，印发市人民代表大会常务委员会会议，并向社会公布"⟩
theorem rule_d463517bf8b4_18 (e : Evidence) :
    review check_d463517bf8b4_18 e = .inOrder ↔ e.scope check_d463517bf8b4_18.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d463517bf8b4_18.before = .yes ∧ requiredOutcome check_d463517bf8b4_18 e = .yes ∧
      e.secondRecorded check_d463517bf8b4_18.next = .yes ∧ ∃ i j, e.position check_d463517bf8b4_18.before = some i ∧
        e.position check_d463517bf8b4_18.next = some j ∧ i < j :=
  order_iff check_d463517bf8b4_18 e
example : tests check_d463517bf8b4_18 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第三十条（节选）　向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经常务委员会会议依照本条例第五章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_d463517bf8b4_30 : Rule :=
  ⟨"向市人民代表大会提出的地方性法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经常务委员会会议依照本条例第五章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_d463517bf8b4_30 (e : Evidence) :
    review check_d463517bf8b4_30 e = .inOrder ↔ e.scope check_d463517bf8b4_30.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d463517bf8b4_30.before = .yes ∧ requiredOutcome check_d463517bf8b4_30 e = .yes ∧
      e.secondRecorded check_d463517bf8b4_30.next = .yes ∧ ∃ i j, e.position check_d463517bf8b4_30.before = some i ∧
        e.position check_d463517bf8b4_30.next = some j ∧ i < j :=
  order_iff check_d463517bf8b4_30 e
example : tests check_d463517bf8b4_30 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
