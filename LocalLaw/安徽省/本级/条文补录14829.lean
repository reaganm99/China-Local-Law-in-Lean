import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十七条（节选）　全省和跨市的水中长期供求规划，由省人民政府水行政主管部门会同同级有关部门制定，经省人民政府发展计划部门审查批准后执行。
经准许或通过后的事项时序
-/
def check_d947b7882b46_27 : Rule :=
  ⟨"全省和跨市的水中长期供求规划，由省人民政府水行政主管部门会同同级有关部门制定，经省人民政府发展计划部门审查批准后", .positive, "执行"⟩
theorem rule_d947b7882b46_27 (e : Evidence) :
    review check_d947b7882b46_27 e = .inOrder ↔ e.scope check_d947b7882b46_27.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_d947b7882b46_27.before = .yes ∧ requiredOutcome check_d947b7882b46_27 e = .yes ∧
      e.secondRecorded check_d947b7882b46_27.next = .yes ∧ ∃ i j, e.position check_d947b7882b46_27.before = some i ∧
        e.position check_d947b7882b46_27.next = some j ∧ i < j :=
  order_iff check_d947b7882b46_27 e
example : tests check_d947b7882b46_27 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
