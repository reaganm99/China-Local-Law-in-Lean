import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十九条（节选）　法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议的意见进行修改后，提出法规草案表决稿，由主席团提请大会全体会议表决。
前一环节结束后的事项时序
-/
def check_a43a4efdddf9_29 : Rule :=
  ⟨"法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议的意见进行修改后", .done, "，提出法规草案表决稿，由主席团提请大会全体会议表决"⟩
theorem rule_a43a4efdddf9_29 (e : Evidence) :
    review check_a43a4efdddf9_29 e = .inOrder ↔ e.scope check_a43a4efdddf9_29.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_a43a4efdddf9_29.before = .yes ∧ requiredOutcome check_a43a4efdddf9_29 e = .yes ∧
      e.secondRecorded check_a43a4efdddf9_29.next = .yes ∧ ∃ i j, e.position check_a43a4efdddf9_29.before = some i ∧
        e.position check_a43a4efdddf9_29.next = some j ∧ i < j :=
  order_iff check_a43a4efdddf9_29 e
example : tests check_a43a4efdddf9_29 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十七条（节选）　向自治区人民代表大会提出的法规案，在自治区人民代表大会闭会期间，可以先向自治区人民代表大会常务委员会提出，经自治区人民代表大会常务委员会会议依照有关程序审议后，决定提请自治区人民代表大会审议。
前一环节结束后的事项时序
-/
def check_f8fbae7d799a_27 : Rule :=
  ⟨"向自治区人民代表大会提出的法规案，在自治区人民代表大会闭会期间，可以先向自治区人民代表大会常务委员会提出，经自治区人民代表大会常务委员会会议依照有关程序审议后", .done, "，决定提请自治区人民代表大会审议"⟩
theorem rule_f8fbae7d799a_27 (e : Evidence) :
    review check_f8fbae7d799a_27 e = .inOrder ↔ e.scope check_f8fbae7d799a_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f8fbae7d799a_27.before = .yes ∧ requiredOutcome check_f8fbae7d799a_27 e = .yes ∧
      e.secondRecorded check_f8fbae7d799a_27.next = .yes ∧ ∃ i j, e.position check_f8fbae7d799a_27.before = some i ∧
        e.position check_f8fbae7d799a_27.next = some j ∧ i < j :=
  order_iff check_f8fbae7d799a_27 e
example : tests check_f8fbae7d799a_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
