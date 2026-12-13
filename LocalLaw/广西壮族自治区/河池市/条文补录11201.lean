import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第二十二条（节选）　申报民间传世铜鼓区域性保护的乡（镇）、村，由所在乡（镇）人民政府向县（区）人民政府文化行政部门提出，经组织专家评审并公示后，由县（区）人民政府报市人民政府批准命名为民间传世铜鼓重点保护乡（镇）、村。
前一环节结束后的事项时序
-/
def check_f16056c8603f_22 : Rule :=
  ⟨"申报民间传世铜鼓区域性保护的乡（镇）、村，由所在乡（镇）人民政府向县（区）人民政府文化行政部门提出，经组织专家评审并公示后", .done, "，由县（区）人民政府报市人民政府批准命名为民间传世铜鼓重点保护乡（镇）、村"⟩
theorem rule_f16056c8603f_22 (e : Evidence) :
    review check_f16056c8603f_22 e = .inOrder ↔ e.scope check_f16056c8603f_22.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_f16056c8603f_22.before = .yes ∧ requiredOutcome check_f16056c8603f_22 e = .yes ∧
      e.secondRecorded check_f16056c8603f_22.next = .yes ∧ ∃ i j, e.position check_f16056c8603f_22.before = some i ∧
        e.position check_f16056c8603f_22.next = some j ∧ i < j :=
  order_iff check_f16056c8603f_22 e
example : tests check_f16056c8603f_22 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
