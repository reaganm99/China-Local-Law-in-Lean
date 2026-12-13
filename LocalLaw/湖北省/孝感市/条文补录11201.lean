import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十七条（节选）　拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_94b268257578_17 : Rule :=
  ⟨"拟提请市人民代表大会审议的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第三章第二节规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_94b268257578_17 (e : Evidence) :
    review check_94b268257578_17 e = .inOrder ↔ e.scope check_94b268257578_17.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_94b268257578_17.before = .yes ∧ requiredOutcome check_94b268257578_17 e = .yes ∧
      e.secondRecorded check_94b268257578_17.next = .yes ∧ ∃ i j, e.position check_94b268257578_17.before = some i ∧
        e.position check_94b268257578_17.next = some j ∧ i < j :=
  order_iff check_94b268257578_17 e
example : tests check_94b268257578_17 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第二十条（节选）　经依法批准的城乡规划，确需修改的，必须符合《中华人民共和国城乡规划法》《湖北省城乡规划条例》所规定的情形，修改后应当依照原审批程序报批。
前一环节结束后的事项时序
-/
def check_1e8de67a4b4a_20 : Rule :=
  ⟨"经依法批准的城乡规划，确需修改的，必须符合《中华人民共和国城乡规划法》《湖北省城乡规划条例》所规定的情形，修改后", .done, "应当依照原审批程序报批"⟩
theorem rule_1e8de67a4b4a_20 (e : Evidence) :
    review check_1e8de67a4b4a_20 e = .inOrder ↔ e.scope check_1e8de67a4b4a_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1e8de67a4b4a_20.before = .yes ∧ requiredOutcome check_1e8de67a4b4a_20 e = .yes ∧
      e.secondRecorded check_1e8de67a4b4a_20.next = .yes ∧ ∃ i j, e.position check_1e8de67a4b4a_20.before = some i ∧
        e.position check_1e8de67a4b4a_20.next = some j ∧ i < j :=
  order_iff check_1e8de67a4b4a_20 e
example : tests check_1e8de67a4b4a_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
