import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第十六条（节选）　实行监理的工程，工程竣工报告须经总监理工程师签署意见;（二）建设单位收到工程竣工报告后，对符合质量验收要求的工程，组织勘察、设计、施工、监理等单位组成验收组，制定验收方案。
前一环节结束后的事项时序
-/
def check_8dc7d9afe504_16 : Rule :=
  ⟨"实行监理的工程，工程竣工报告须经总监理工程师签署意见;（二）建设单位收到工程竣工报告后", .done, "，对符合质量验收要求的工程，组织勘察、设计、施工、监理等单位组成验收组，制定验收方案"⟩
theorem rule_8dc7d9afe504_16 (e : Evidence) :
    review check_8dc7d9afe504_16 e = .inOrder ↔ e.scope check_8dc7d9afe504_16.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_8dc7d9afe504_16.before = .yes ∧ requiredOutcome check_8dc7d9afe504_16 e = .yes ∧
      e.secondRecorded check_8dc7d9afe504_16.next = .yes ∧ ∃ i j, e.position check_8dc7d9afe504_16.before = some i ∧
        e.position check_8dc7d9afe504_16.next = some j ∧ i < j :=
  order_iff check_8dc7d9afe504_16 e
example : tests check_8dc7d9afe504_16 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
