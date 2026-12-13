import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《驻马店市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489
原文节选
第十三条（节选）　市政设施移交前由建设单位负责养护、维修，移交后由市政设施主管部门确定的单位负责养护、维修。
前一环节结束后的事项时序
-/
def check_6bfc63f50cca_13 : Rule :=
  ⟨"市政设施移交前由建设单位负责养护、维修，移交后", .done, "由市政设施主管部门确定的单位负责养护、维修"⟩
theorem rule_6bfc63f50cca_13 (e : Evidence) :
    review check_6bfc63f50cca_13 e = .inOrder ↔ e.scope check_6bfc63f50cca_13.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6bfc63f50cca_13.before = .yes ∧ requiredOutcome check_6bfc63f50cca_13 e = .yes ∧
      e.secondRecorded check_6bfc63f50cca_13.next = .yes ∧ ∃ i j, e.position check_6bfc63f50cca_13.before = some i ∧
        e.position check_6bfc63f50cca_13.next = some j ∧ i < j :=
  order_iff check_6bfc63f50cca_13 e
example : tests check_6bfc63f50cca_13 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
