import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第二十二条（节选）　向自治州人民代表大会提出的自治条例、单行条例、地方性法规案，在大会闭会期间，可以先向常务委员会提出，经常务委员会会议按照本条例第四章规定的程序审议后，再决定提请自治州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_07667c5b673a_22 : Rule :=
  ⟨"向自治州人民代表大会提出的自治条例、单行条例、地方性法规案，在大会闭会期间，可以先向常务委员会提出，经常务委员会会议按照本条例第四章规定的程序审议后", .done, "，再决定提请自治州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_07667c5b673a_22 (e : Evidence) :
    review check_07667c5b673a_22 e = .inOrder ↔ e.scope check_07667c5b673a_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_07667c5b673a_22.before = .yes ∧ requiredOutcome check_07667c5b673a_22 e = .yes ∧
      e.secondRecorded check_07667c5b673a_22.next = .yes ∧ ∃ i j, e.position check_07667c5b673a_22.before = some i ∧
        e.position check_07667c5b673a_22.next = some j ∧ i < j :=
  order_iff check_07667c5b673a_22 e
example : tests check_07667c5b673a_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第五十四条（节选）　对自治条例、单行条例、地方性法规具体问题的询问，由法工委会同有关专门委员会进行研究，报主任会议决定后予以答复，并报常务委员会备案。
前一环节结束后的事项时序
-/
def check_07667c5b673a_54 : Rule :=
  ⟨"对自治条例、单行条例、地方性法规具体问题的询问，由法工委会同有关专门委员会进行研究，报主任会议决定后", .done, "予以答复，并报常务委员会备案"⟩
theorem rule_07667c5b673a_54 (e : Evidence) :
    review check_07667c5b673a_54 e = .inOrder ↔ e.scope check_07667c5b673a_54.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_07667c5b673a_54.before = .yes ∧ requiredOutcome check_07667c5b673a_54 e = .yes ∧
      e.secondRecorded check_07667c5b673a_54.next = .yes ∧ ∃ i j, e.position check_07667c5b673a_54.before = some i ∧
        e.position check_07667c5b673a_54.next = some j ∧ i < j :=
  order_iff check_07667c5b673a_54 e
example : tests check_07667c5b673a_54 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
