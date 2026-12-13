import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第四十二条（节选）　燃气经营企业、有关部门和单位接到报告后应当及时处理。
前一环节结束后的事项时序
-/
def check_31dd8a21a374_42 : Rule :=
  ⟨"燃气经营企业、有关部门和单位接到报告后", .done, "应当及时处理"⟩
theorem rule_31dd8a21a374_42 (e : Evidence) :
    review check_31dd8a21a374_42 e = .inOrder ↔ e.scope check_31dd8a21a374_42.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_31dd8a21a374_42.before = .yes ∧ requiredOutcome check_31dd8a21a374_42 e = .yes ∧
      e.secondRecorded check_31dd8a21a374_42.next = .yes ∧ ∃ i j, e.position check_31dd8a21a374_42.before = some i ∧
        e.position check_31dd8a21a374_42.next = some j ∧ i < j :=
  order_iff check_31dd8a21a374_42 e
example : tests check_31dd8a21a374_42 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
