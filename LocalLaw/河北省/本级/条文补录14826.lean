import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第十四条（节选）　新建、改建和扩建公共体育设施，应当经县级以上人民政府体育行政主管部门批准后，到有关部门办理其他审批手续。
经准许或通过后的事项时序
-/
def check_d0ae82183e88_14 : Rule :=
  ⟨"新建、改建和扩建公共体育设施，应当经县级以上人民政府体育行政主管部门批准后", .positive, "，到有关部门办理其他审批手续"⟩
theorem rule_d0ae82183e88_14 (e : Evidence) :
    review check_d0ae82183e88_14 e = .inOrder ↔ e.scope check_d0ae82183e88_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d0ae82183e88_14.before = .yes ∧ requiredOutcome check_d0ae82183e88_14 e = .yes ∧
      e.secondRecorded check_d0ae82183e88_14.next = .yes ∧ ∃ i j, e.position check_d0ae82183e88_14.before = some i ∧
        e.position check_d0ae82183e88_14.next = some j ∧ i < j :=
  order_iff check_d0ae82183e88_14 e
example : tests check_d0ae82183e88_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
