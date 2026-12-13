import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二十三条（节选）　城市垃圾及其他物料运输的车辆应当保持车体整洁、安全使用，按照有关规定设置密封式加盖装置，将垃圾运送到指定场所处理，防止沿途泄漏、散落或者飞扬，不得裸露、吊挂。
对应履行行为与禁止行为
-/
def check_08bf0beaa2b4_23 : Rule :=
  ⟨"城市垃圾及其他物料运输的车辆", "保持车体整洁、安全使用，按照有关规定设置密封式加盖装置，将垃圾运送到指定场所处理，防止沿途泄漏、散落或者飞扬", "裸露、吊挂"⟩
theorem rule_08bf0beaa2b4_23 (e : Evidence) :
    (review check_08bf0beaa2b4_23 e = .bothMet ↔
      e.scope check_08bf0beaa2b4_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_08bf0beaa2b4_23.required = .yes ∧ e.occurred check_08bf0beaa2b4_23.forbidden = .no) ∧
    (review check_08bf0beaa2b4_23 e = .bothFailed ↔
      e.scope check_08bf0beaa2b4_23.context = .yes ∧ e.linked = .yes ∧
      e.performed check_08bf0beaa2b4_23.required = .no ∧ e.occurred check_08bf0beaa2b4_23.forbidden = .yes) :=
  outcomes check_08bf0beaa2b4_23 e
example : tests check_08bf0beaa2b4_23 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
