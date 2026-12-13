import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十条（节选）　立法规划项目库和年度立法计划在实施中需要调整的，由市人民代表大会常务委员会法制工作机构根据有关方面的意见、建议，提出意见，经市人民代表大会法制委员会会议审议后报请主任会议决定。
前一环节结束后的事项时序
-/
def check_fd807b6b9127_10 : Rule :=
  ⟨"立法规划项目库和年度立法计划在实施中需要调整的，由市人民代表大会常务委员会法制工作机构根据有关方面的意见、建议，提出意见，经市人民代表大会法制委员会会议审议后", .done, "报请主任会议决定"⟩
theorem rule_fd807b6b9127_10 (e : Evidence) :
    review check_fd807b6b9127_10 e = .inOrder ↔ e.scope check_fd807b6b9127_10.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_fd807b6b9127_10.before = .yes ∧ requiredOutcome check_fd807b6b9127_10 e = .yes ∧
      e.secondRecorded check_fd807b6b9127_10.next = .yes ∧ ∃ i j, e.position check_fd807b6b9127_10.before = some i ∧
        e.position check_fd807b6b9127_10.next = some j ∧ i < j :=
  order_iff check_fd807b6b9127_10 e
example : tests check_fd807b6b9127_10 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
