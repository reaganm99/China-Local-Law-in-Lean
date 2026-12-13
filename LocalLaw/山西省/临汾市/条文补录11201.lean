import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十八条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第五章规定的程序审议后，决定提请市人民代表大会审议。
前一环节结束后的事项时序
-/
def check_832ca0ef4d41_28 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第五章规定的程序审议后", .done, "，决定提请市人民代表大会审议"⟩
theorem rule_832ca0ef4d41_28 (e : Evidence) :
    review check_832ca0ef4d41_28 e = .inOrder ↔ e.scope check_832ca0ef4d41_28.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_832ca0ef4d41_28.before = .yes ∧ requiredOutcome check_832ca0ef4d41_28 e = .yes ∧
      e.secondRecorded check_832ca0ef4d41_28.next = .yes ∧ ∃ i j, e.position check_832ca0ef4d41_28.before = some i ∧
        e.position check_832ca0ef4d41_28.next = some j ∧ i < j :=
  order_iff check_832ca0ef4d41_28 e
example : tests check_832ca0ef4d41_28 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第六十二条（节选）　法规草案应当在常务委员会第一次审议修改后，送省人民代表大会常务委员会法制工作委员会征求意见。
前一环节结束后的事项时序
-/
def check_832ca0ef4d41_62 : Rule :=
  ⟨"法规草案应当在常务委员会第一次审议修改后", .done, "，送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_832ca0ef4d41_62 (e : Evidence) :
    review check_832ca0ef4d41_62 e = .inOrder ↔ e.scope check_832ca0ef4d41_62.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_832ca0ef4d41_62.before = .yes ∧ requiredOutcome check_832ca0ef4d41_62 e = .yes ∧
      e.secondRecorded check_832ca0ef4d41_62.next = .yes ∧ ∃ i j, e.position check_832ca0ef4d41_62.before = some i ∧
        e.position check_832ca0ef4d41_62.next = some j ∧ i < j :=
  order_iff check_832ca0ef4d41_62 e
example : tests check_832ca0ef4d41_62 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第七十二条（节选）　法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见，提出法规解释草案表决稿。
前一环节结束后的事项时序
-/
def check_832ca0ef4d41_72 : Rule :=
  ⟨"法规解释草案经常务委员会会议审议后", .done, "，由法制委员会根据常务委员会组成人员的审议意见，提出法规解释草案表决稿"⟩
theorem rule_832ca0ef4d41_72 (e : Evidence) :
    review check_832ca0ef4d41_72 e = .inOrder ↔ e.scope check_832ca0ef4d41_72.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_832ca0ef4d41_72.before = .yes ∧ requiredOutcome check_832ca0ef4d41_72 e = .yes ∧
      e.secondRecorded check_832ca0ef4d41_72.next = .yes ∧ ∃ i j, e.position check_832ca0ef4d41_72.before = some i ∧
        e.position check_832ca0ef4d41_72.next = some j ∧ i < j :=
  order_iff check_832ca0ef4d41_72 e
example : tests check_832ca0ef4d41_72 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
