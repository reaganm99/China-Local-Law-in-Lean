import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第四十一条（节选）　学校和教师应当按照国家规定的课程，合理安排教学计划，提高课堂效率，减轻学生课业负担，并不得利用节假日组织学生补课。
对应履行行为与禁止行为
-/
def check_824ff4829c3a_41 : Rule :=
  ⟨"学校和教师", "按照国家规定的课程，合理安排教学计划，提高课堂效率，减轻学生课业负担", "利用节假日组织学生补课"⟩
theorem rule_824ff4829c3a_41 (e : Evidence) :
    (review check_824ff4829c3a_41 e = .bothMet ↔
      e.scope check_824ff4829c3a_41.context = .yes ∧ e.linked = .yes ∧
      e.performed check_824ff4829c3a_41.required = .yes ∧ e.occurred check_824ff4829c3a_41.forbidden = .no) ∧
    (review check_824ff4829c3a_41 e = .bothFailed ↔
      e.scope check_824ff4829c3a_41.context = .yes ∧ e.linked = .yes ∧
      e.performed check_824ff4829c3a_41.required = .no ∧ e.occurred check_824ff4829c3a_41.forbidden = .yes) :=
  outcomes check_824ff4829c3a_41 e
example : tests check_824ff4829c3a_41 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
