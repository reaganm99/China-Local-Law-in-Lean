import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第三十七条（节选）　经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后，由法制委员会提出审议结果报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决。
前一环节结束后的事项时序
-/
def check_9585e9b28bbf_37 : Rule :=
  ⟨"经一次常务委员会会议审议即交付表决的地方性法规案，全体会议听取提案人的说明，由有关委员会作审议意见的报告并提供地方性法规草案建议修改稿，经分组会议审议后", .done, "，由法制委员会提出审议结果报告和地方性法规草案表决稿，由主任会议决定提请该次常务委员会全体会议表决"⟩
theorem rule_9585e9b28bbf_37 (e : Evidence) :
    review check_9585e9b28bbf_37 e = .inOrder ↔ e.scope check_9585e9b28bbf_37.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_9585e9b28bbf_37.before = .yes ∧ requiredOutcome check_9585e9b28bbf_37 e = .yes ∧
      e.secondRecorded check_9585e9b28bbf_37.next = .yes ∧ ∃ i j, e.position check_9585e9b28bbf_37.before = some i ∧
        e.position check_9585e9b28bbf_37.next = some j ∧ i < j :=
  order_iff check_9585e9b28bbf_37 e
example : tests check_9585e9b28bbf_37 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
