import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第三十五条（节选）　接送幼儿园、小学、中学学生的机动车，应当在学生上下学时段，按照划定的区域停靠，即停即走，不得影响其他车辆通行。
对应履行行为与禁止行为
-/
def check_75f9b2eea2da_35 : Rule :=
  ⟨"接送幼儿园、小学、中学学生的机动车，", "在学生上下学时段，按照划定的区域停靠，即停即走", "影响其他车辆通行"⟩
theorem rule_75f9b2eea2da_35 (e : Evidence) :
    (review check_75f9b2eea2da_35 e = .bothMet ↔
      e.scope check_75f9b2eea2da_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_75f9b2eea2da_35.required = .yes ∧ e.occurred check_75f9b2eea2da_35.forbidden = .no) ∧
    (review check_75f9b2eea2da_35 e = .bothFailed ↔
      e.scope check_75f9b2eea2da_35.context = .yes ∧ e.linked = .yes ∧
      e.performed check_75f9b2eea2da_35.required = .no ∧ e.occurred check_75f9b2eea2da_35.forbidden = .yes) :=
  outcomes check_75f9b2eea2da_35 e
example : tests check_75f9b2eea2da_35 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
