import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四十七条（节选）　地方性法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
前一环节结束后的事项时序
-/
def check_125278d274f5_47 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议后", .done, "，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿"⟩
theorem rule_125278d274f5_47 (e : Evidence) :
    review check_125278d274f5_47 e = .inOrder ↔ e.scope check_125278d274f5_47.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_125278d274f5_47.before = .yes ∧ requiredOutcome check_125278d274f5_47 e = .yes ∧
      e.secondRecorded check_125278d274f5_47.next = .yes ∧ ∃ i j, e.position check_125278d274f5_47.before = some i ∧
        e.position check_125278d274f5_47.next = some j ∧ i < j :=
  order_iff check_125278d274f5_47 e
example : tests check_125278d274f5_47 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
