import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十九条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后，决定提请市人民代表大会审议。
前一环节结束后的事项时序
-/
def check_e0cec71978f7_29 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会会议依照有关程序审议后", .done, "，决定提请市人民代表大会审议"⟩
theorem rule_e0cec71978f7_29 (e : Evidence) :
    review check_e0cec71978f7_29 e = .inOrder ↔ e.scope check_e0cec71978f7_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e0cec71978f7_29.before = .yes ∧ requiredOutcome check_e0cec71978f7_29 e = .yes ∧
      e.secondRecorded check_e0cec71978f7_29.next = .yes ∧ ∃ i j, e.position check_e0cec71978f7_29.before = some i ∧
        e.position check_e0cec71978f7_29.next = some j ∧ i < j :=
  order_iff check_e0cec71978f7_29 e
example : tests check_e0cec71978f7_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
