import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第八条（节选）　向州人民代表大会提出的地方性法规案，在州人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第三章规定的有关程序审议后，决定提请州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_01bc652ff294_8 : Rule :=
  ⟨"向州人民代表大会提出的地方性法规案，在州人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会依照本条例第三章规定的有关程序审议后", .done, "，决定提请州人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_01bc652ff294_8 (e : Evidence) :
    review check_01bc652ff294_8 e = .inOrder ↔ e.scope check_01bc652ff294_8.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_01bc652ff294_8.before = .yes ∧ requiredOutcome check_01bc652ff294_8 e = .yes ∧
      e.secondRecorded check_01bc652ff294_8.next = .yes ∧ ∃ i j, e.position check_01bc652ff294_8.before = some i ∧
        e.position check_01bc652ff294_8.next = some j ∧ i < j :=
  order_iff check_01bc652ff294_8 e
example : tests check_01bc652ff294_8 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
