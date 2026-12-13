import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第七条（节选）　市、县（市）住房和城乡建设主管部门应当根据城市经济、社会发展和城市总体规划，会同本级有关部门编制市政设施建设的发展规划、年度实施计划，经本级人民政府批准后组织实施。
经准许或通过后的事项时序
-/
def check_bf4c1a855f11_7 : Rule :=
  ⟨"市、县（市）住房和城乡建设主管部门应当根据城市经济、社会发展和城市总体规划，会同本级有关部门编制市政设施建设的发展规划、年度实施计划，经本级人民政府批准后", .positive, "组织实施"⟩
theorem rule_bf4c1a855f11_7 (e : Evidence) :
    review check_bf4c1a855f11_7 e = .inOrder ↔ e.scope check_bf4c1a855f11_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bf4c1a855f11_7.before = .yes ∧ requiredOutcome check_bf4c1a855f11_7 e = .yes ∧
      e.secondRecorded check_bf4c1a855f11_7.next = .yes ∧ ∃ i j, e.position check_bf4c1a855f11_7.before = some i ∧
        e.position check_bf4c1a855f11_7.next = some j ∧ i < j :=
  order_iff check_bf4c1a855f11_7 e
example : tests check_bf4c1a855f11_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
