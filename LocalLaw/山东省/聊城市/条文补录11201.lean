import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第五条（节选）　市、县（市、区）文物主管部门应当根据国民经济和社会发展规划、国土空间规划，以及文物保护管理工作的实际需要，会同同级自然资源和规划等部门组织编制文物保护管理专项规划，经市、县（市、区）人民政府批准后公布。
经准许或通过后的事项时序
-/
def check_306def16cd77_5 : Rule :=
  ⟨"市、县（市、区）文物主管部门应当根据国民经济和社会发展规划、国土空间规划，以及文物保护管理工作的实际需要，会同同级自然资源和规划等部门组织编制文物保护管理专项规划，经市、县（市、区）人民政府批准后", .positive, "公布"⟩
theorem rule_306def16cd77_5 (e : Evidence) :
    review check_306def16cd77_5 e = .inOrder ↔ e.scope check_306def16cd77_5.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_306def16cd77_5.before = .yes ∧ requiredOutcome check_306def16cd77_5 e = .yes ∧
      e.secondRecorded check_306def16cd77_5.next = .yes ∧ ∃ i j, e.position check_306def16cd77_5.before = some i ∧
        e.position check_306def16cd77_5.next = some j ∧ i < j :=
  order_iff check_306def16cd77_5 e
set_option maxRecDepth 4096 in
example : tests check_306def16cd77_5 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
