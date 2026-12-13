import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十六条（节选）　法律援助人员应当依法履行职责，恪守职业道德和执业纪律，按照国家和省有关规定及时提供法律援助服务，完成法律援助机构安排的其他工作任务，维护受援人的合法权益，不得向受援人收取任何财物。
对应履行行为与禁止行为
-/
def check_32614bfcebe5_16 : Rule :=
  ⟨"法律援助人员", "依法履行职责，恪守职业道德和执业纪律，按照国家和省有关规定及时提供法律援助服务，完成法律援助机构安排的其他工作任务，维护受援人的合法权益", "向受援人收取任何财物"⟩
theorem rule_32614bfcebe5_16 (e : Evidence) :
    (review check_32614bfcebe5_16 e = .bothMet ↔
      e.scope check_32614bfcebe5_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_32614bfcebe5_16.required = .yes ∧ e.occurred check_32614bfcebe5_16.forbidden = .no) ∧
    (review check_32614bfcebe5_16 e = .bothFailed ↔
      e.scope check_32614bfcebe5_16.context = .yes ∧ e.linked = .yes ∧
      e.performed check_32614bfcebe5_16.required = .no ∧ e.occurred check_32614bfcebe5_16.forbidden = .yes) :=
  outcomes check_32614bfcebe5_16 e
example : tests check_32614bfcebe5_16 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
