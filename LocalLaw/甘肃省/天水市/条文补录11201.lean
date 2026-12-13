import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第二十六条（节选）　市人民代表大会闭会期间，向市人民代表大会提出的地方性法规案，可以先向常务委员会提出，经常务委员会会议依照本条例第五章第二节规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_ff11cf0aafc1_26 : Rule :=
  ⟨"市人民代表大会闭会期间，向市人民代表大会提出的地方性法规案，可以先向常务委员会提出，经常务委员会会议依照本条例第五章第二节规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会或者提案人向大会全体会议作说明"⟩
theorem rule_ff11cf0aafc1_26 (e : Evidence) :
    review check_ff11cf0aafc1_26 e = .inOrder ↔ e.scope check_ff11cf0aafc1_26.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ff11cf0aafc1_26.before = .yes ∧ requiredOutcome check_ff11cf0aafc1_26 e = .yes ∧
      e.secondRecorded check_ff11cf0aafc1_26.next = .yes ∧ ∃ i j, e.position check_ff11cf0aafc1_26.before = some i ∧
        e.position check_ff11cf0aafc1_26.next = some j ∧ i < j :=
  order_iff check_ff11cf0aafc1_26 e
example : tests check_ff11cf0aafc1_26 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第四十一条（节选）　地方性法规草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案修改稿，由主任会议决定提请常务委员会会议第三次审议。
前一环节结束后的事项时序
-/
def check_ff11cf0aafc1_41 : Rule :=
  ⟨"地方性法规草案经常务委员会会议审议后", .done, "，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案修改稿，由主任会议决定提请常务委员会会议第三次审议"⟩
theorem rule_ff11cf0aafc1_41 (e : Evidence) :
    review check_ff11cf0aafc1_41 e = .inOrder ↔ e.scope check_ff11cf0aafc1_41.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_ff11cf0aafc1_41.before = .yes ∧ requiredOutcome check_ff11cf0aafc1_41 e = .yes ∧
      e.secondRecorded check_ff11cf0aafc1_41.next = .yes ∧ ∃ i j, e.position check_ff11cf0aafc1_41.before = some i ∧
        e.position check_ff11cf0aafc1_41.next = some j ∧ i < j :=
  order_iff check_ff11cf0aafc1_41 e
example : tests check_ff11cf0aafc1_41 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
