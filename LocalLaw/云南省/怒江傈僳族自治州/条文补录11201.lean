import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《怒江傈僳族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02
原文节选
第三十八条（节选）　经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后，由法制和监察司法委员会提出审议结果的报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决。
前一环节结束后的事项时序
-/
def check_78147a4f1b2b_38 : Rule :=
  ⟨"经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后", .done, "，由法制和监察司法委员会提出审议结果的报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决"⟩
theorem rule_78147a4f1b2b_38 (e : Evidence) :
    review check_78147a4f1b2b_38 e = .inOrder ↔ e.scope check_78147a4f1b2b_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_78147a4f1b2b_38.before = .yes ∧ requiredOutcome check_78147a4f1b2b_38 e = .yes ∧
      e.secondRecorded check_78147a4f1b2b_38.next = .yes ∧ ∃ i j, e.position check_78147a4f1b2b_38.before = some i ∧
        e.position check_78147a4f1b2b_38.next = some j ∧ i < j :=
  order_iff check_78147a4f1b2b_38 e
example : tests check_78147a4f1b2b_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
