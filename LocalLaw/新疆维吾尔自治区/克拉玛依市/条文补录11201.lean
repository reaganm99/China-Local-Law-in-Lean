import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十四条（节选）　大会秘书处根据各代表团的意见，起草关于有关工作报告决议草案，提请主席团会议审议后，交由各代表团审议。
前一环节结束后的事项时序
-/
def check_7867c84ff0fc_34 : Rule :=
  ⟨"大会秘书处根据各代表团的意见，起草关于有关工作报告决议草案，提请主席团会议审议后", .done, "，交由各代表团审议"⟩
theorem rule_7867c84ff0fc_34 (e : Evidence) :
    review check_7867c84ff0fc_34 e = .inOrder ↔ e.scope check_7867c84ff0fc_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_7867c84ff0fc_34.before = .yes ∧ requiredOutcome check_7867c84ff0fc_34 e = .yes ∧
      e.secondRecorded check_7867c84ff0fc_34.next = .yes ∧ ∃ i j, e.position check_7867c84ff0fc_34.before = some i ∧
        e.position check_7867c84ff0fc_34.next = some j ∧ i < j :=
  order_iff check_7867c84ff0fc_34 e
example : tests check_7867c84ff0fc_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
