import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第二十条（节选）　向市人民代表大会提出法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
前一环节结束后的事项时序
-/
def check_1da5582e4105_20 : Rule :=
  ⟨"向市人民代表大会提出法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后", .done, "，决定提请市人民代表大会审议，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明"⟩
theorem rule_1da5582e4105_20 (e : Evidence) :
    review check_1da5582e4105_20 e = .inOrder ↔ e.scope check_1da5582e4105_20.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1da5582e4105_20.before = .yes ∧ requiredOutcome check_1da5582e4105_20 e = .yes ∧
      e.secondRecorded check_1da5582e4105_20.next = .yes ∧ ∃ i j, e.position check_1da5582e4105_20.before = some i ∧
        e.position check_1da5582e4105_20.next = some j ∧ i < j :=
  order_iff check_1da5582e4105_20 e
example : tests check_1da5582e4105_20 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会协同制定法规，经依法批准后在本行政区域或者有关区域内实施。
经准许或通过后的事项时序
-/
def check_1da5582e4105_67 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市人民代表大会及其常务委员会协同制定法规，经依法批准后", .positive, "在本行政区域或者有关区域内实施"⟩
theorem rule_1da5582e4105_67 (e : Evidence) :
    review check_1da5582e4105_67 e = .inOrder ↔ e.scope check_1da5582e4105_67.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_1da5582e4105_67.before = .yes ∧ requiredOutcome check_1da5582e4105_67 e = .yes ∧
      e.secondRecorded check_1da5582e4105_67.next = .yes ∧ ∃ i j, e.position check_1da5582e4105_67.before = some i ∧
        e.position check_1da5582e4105_67.next = some j ∧ i < j :=
  order_iff check_1da5582e4105_67 e
example : tests check_1da5582e4105_67 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
