import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十一条（节选）　市、县级人民政府水、生态环境、自然资源和规划等行政主管部门，根据发展规划、国土空间规划、首都水源涵养功能区和生态环境支撑区建设规划以及其他有关规划要求，组织编制河道治理、水污染防治、河道采砂与整治、重要河道岸线保护利用等专业规划，经依法批准后组织实施。
经准许或通过后的事项时序
-/
def check_2d43a677dec4_11 : Rule :=
  ⟨"市、县级人民政府水、生态环境、自然资源和规划等行政主管部门，根据发展规划、国土空间规划、首都水源涵养功能区和生态环境支撑区建设规划以及其他有关规划要求，组织编制河道治理、水污染防治、河道采砂与整治、重要河道岸线保护利用等专业规划，经依法批准后", .positive, "组织实施"⟩
theorem rule_2d43a677dec4_11 (e : Evidence) :
    review check_2d43a677dec4_11 e = .inOrder ↔ e.scope check_2d43a677dec4_11.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_2d43a677dec4_11.before = .yes ∧ requiredOutcome check_2d43a677dec4_11 e = .yes ∧
      e.secondRecorded check_2d43a677dec4_11.next = .yes ∧ ∃ i j, e.position check_2d43a677dec4_11.before = some i ∧
        e.position check_2d43a677dec4_11.next = some j ∧ i < j :=
  order_iff check_2d43a677dec4_11 e
set_option maxRecDepth 4096 in
example : tests check_2d43a677dec4_11 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
