import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《黑龙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725
原文节选
第十条（节选）　法律援助人员应当恪守职业道德和执业纪律，为受援人提供符合标准的法律援助服务，维护其合法权益，不得向受援人收取任何财物或者谋取其他不正当利益。
对应履行行为与禁止行为
-/
def check_f3f7af0b30d0_10 : Rule :=
  ⟨"法律援助人员", "恪守职业道德和执业纪律，为受援人提供符合标准的法律援助服务，维护其合法权益", "向受援人收取任何财物或者谋取其他不正当利益"⟩
theorem rule_f3f7af0b30d0_10 (e : Evidence) :
    (review check_f3f7af0b30d0_10 e = .bothMet ↔
      e.scope check_f3f7af0b30d0_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f3f7af0b30d0_10.required = .yes ∧ e.occurred check_f3f7af0b30d0_10.forbidden = .no) ∧
    (review check_f3f7af0b30d0_10 e = .bothFailed ↔
      e.scope check_f3f7af0b30d0_10.context = .yes ∧ e.linked = .yes ∧
      e.performed check_f3f7af0b30d0_10.required = .no ∧ e.occurred check_f3f7af0b30d0_10.forbidden = .yes) :=
  outcomes check_f3f7af0b30d0_10 e
example : tests check_f3f7af0b30d0_10 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第四十条（节选）　负有知识产权管理职责的部门依法行使第一款规定的行政措施时，当事人应当予以协助、配合，不得拒绝、阻挠。
对应履行行为与禁止行为
-/
def check_7035628d2f11_40 : Rule :=
  ⟨"负有知识产权管理职责的部门依法行使第一款规定的行政措施时，当事人", "予以协助、配合", "拒绝、阻挠"⟩
theorem rule_7035628d2f11_40 (e : Evidence) :
    (review check_7035628d2f11_40 e = .bothMet ↔
      e.scope check_7035628d2f11_40.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7035628d2f11_40.required = .yes ∧ e.occurred check_7035628d2f11_40.forbidden = .no) ∧
    (review check_7035628d2f11_40 e = .bothFailed ↔
      e.scope check_7035628d2f11_40.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7035628d2f11_40.required = .no ∧ e.occurred check_7035628d2f11_40.forbidden = .yes) :=
  outcomes check_7035628d2f11_40 e
example : tests check_7035628d2f11_40 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第十一条（节选）　对已安排但尚未实施的退耕还林还草任务，应当严格限定在本省耕地保护目标范围外实施，不得擅自扩大退耕范围。
对应履行行为与禁止行为
-/
def check_7a7488f3677f_11 : Rule :=
  ⟨"对已安排但尚未实施的退耕还林还草任务，", "严格限定在本省耕地保护目标范围外实施", "擅自扩大退耕范围"⟩
theorem rule_7a7488f3677f_11 (e : Evidence) :
    (review check_7a7488f3677f_11 e = .bothMet ↔
      e.scope check_7a7488f3677f_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7a7488f3677f_11.required = .yes ∧ e.occurred check_7a7488f3677f_11.forbidden = .no) ∧
    (review check_7a7488f3677f_11 e = .bothFailed ↔
      e.scope check_7a7488f3677f_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_7a7488f3677f_11.required = .no ∧ e.occurred check_7a7488f3677f_11.forbidden = .yes) :=
  outcomes check_7a7488f3677f_11 e
example : tests check_7a7488f3677f_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
