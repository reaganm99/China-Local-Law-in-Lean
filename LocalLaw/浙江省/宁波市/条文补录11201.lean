import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第七条（节选）　城市防洪规划，由市和县（市）水行政主管部门会同有关部门依据流域防洪规划和上一级政府区域防洪规划编制，报上级水行政主管部门审查和本级人民政府批准后纳入城市总体规划。
经准许或通过后的事项时序
-/
def check_80df588a594a_7 : Rule :=
  ⟨"城市防洪规划，由市和县（市）水行政主管部门会同有关部门依据流域防洪规划和上一级政府区域防洪规划编制，报上级水行政主管部门审查和本级人民政府批准后", .positive, "纳入城市总体规划"⟩
theorem rule_80df588a594a_7 (e : Evidence) :
    review check_80df588a594a_7 e = .inOrder ↔ e.scope check_80df588a594a_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_80df588a594a_7.before = .yes ∧ requiredOutcome check_80df588a594a_7 e = .yes ∧
      e.secondRecorded check_80df588a594a_7.next = .yes ∧ ∃ i j, e.position check_80df588a594a_7.before = some i ∧
        e.position check_80df588a594a_7.next = some j ∧ i < j :=
  order_iff check_80df588a594a_7 e
example : tests check_80df588a594a_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
