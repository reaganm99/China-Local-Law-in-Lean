import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十七条（节选）　向自治州人民代表大会提出的法规案，在自治州人民代表大会闭会期间，可以先向自治州人民代表大会常务委员会提出，经自治州人民代表大会常务委员会会议依照有关程序审议后，决定提请自治州人民代表大会审议。
前一环节结束后的事项时序
-/
def check_e565cc57b887_27 : Rule :=
  ⟨"向自治州人民代表大会提出的法规案，在自治州人民代表大会闭会期间，可以先向自治州人民代表大会常务委员会提出，经自治州人民代表大会常务委员会会议依照有关程序审议后", .done, "，决定提请自治州人民代表大会审议"⟩
theorem rule_e565cc57b887_27 (e : Evidence) :
    review check_e565cc57b887_27 e = .inOrder ↔ e.scope check_e565cc57b887_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e565cc57b887_27.before = .yes ∧ requiredOutcome check_e565cc57b887_27 e = .yes ∧
      e.secondRecorded check_e565cc57b887_27.next = .yes ∧ ∃ i j, e.position check_e565cc57b887_27.before = some i ∧
        e.position check_e565cc57b887_27.next = some j ∧ i < j :=
  order_iff check_e565cc57b887_27 e
example : tests check_e565cc57b887_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
