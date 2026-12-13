import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第九条（节选）　市排水主管部门会同有关部门，根据国民经济和社会发展规划、国土空间规划、生态环境保护规划和防洪规划拟订市排水规划草案，报市人民政府批准后实施，并报省人民政府排水主管部门备案。
经准许或通过后的事项时序
-/
def check_3f62efd9da1e_9 : Rule :=
  ⟨"市排水主管部门会同有关部门，根据国民经济和社会发展规划、国土空间规划、生态环境保护规划和防洪规划拟订市排水规划草案，报市人民政府批准后", .positive, "实施，并报省人民政府排水主管部门备案"⟩
theorem rule_3f62efd9da1e_9 (e : Evidence) :
    review check_3f62efd9da1e_9 e = .inOrder ↔ e.scope check_3f62efd9da1e_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_3f62efd9da1e_9.before = .yes ∧ requiredOutcome check_3f62efd9da1e_9 e = .yes ∧
      e.secondRecorded check_3f62efd9da1e_9.next = .yes ∧ ∃ i j, e.position check_3f62efd9da1e_9.before = some i ∧
        e.position check_3f62efd9da1e_9.next = some j ∧ i < j :=
  order_iff check_3f62efd9da1e_9 e
example : tests check_3f62efd9da1e_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
