import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第二十二条（节选）　向自治州人民代表大会提出的自治条例、单行条例、地方性法规案，在州人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的程序审议后，决定提请州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_79f67560119f_22 : Rule :=
  ⟨"向自治州人民代表大会提出的自治条例、单行条例、地方性法规案，在州人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的程序审议后", .done, "，决定提请州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_79f67560119f_22 (e : Evidence) :
    review check_79f67560119f_22 e = .inOrder ↔ e.scope check_79f67560119f_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_79f67560119f_22.before = .yes ∧ requiredOutcome check_79f67560119f_22 e = .yes ∧
      e.secondRecorded check_79f67560119f_22.next = .yes ∧ ∃ i j, e.position check_79f67560119f_22.before = some i ∧
        e.position check_79f67560119f_22.next = some j ∧ i < j :=
  order_iff check_79f67560119f_22 e
example : tests check_79f67560119f_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第四十六条（节选）　常务委员会通过的地方性法规，由常务委员会报请省人大常委会批准后，发布公告予以公布。
经准许或通过后的事项时序
-/
def check_79f67560119f_46 : Rule :=
  ⟨"常务委员会通过的地方性法规，由常务委员会报请省人大常委会批准后", .positive, "，发布公告予以公布"⟩
theorem rule_79f67560119f_46 (e : Evidence) :
    review check_79f67560119f_46 e = .inOrder ↔ e.scope check_79f67560119f_46.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_79f67560119f_46.before = .yes ∧ requiredOutcome check_79f67560119f_46 e = .yes ∧
      e.secondRecorded check_79f67560119f_46.next = .yes ∧ ∃ i j, e.position check_79f67560119f_46.before = some i ∧
        e.position check_79f67560119f_46.next = some j ∧ i < j :=
  order_iff check_79f67560119f_46 e
example : tests check_79f67560119f_46 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
