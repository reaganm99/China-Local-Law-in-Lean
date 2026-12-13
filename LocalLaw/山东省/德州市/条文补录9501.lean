import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第十一条（节选）　换热站的建设应当符合国家有关设计规范和建筑节能强制性标准，在供热区域独立设置，采取隔声减振措施，避免噪声扰民，除特殊情况外，不得设置在地下室、地下车库等地下空间。
对应履行行为与禁止行为
-/
def check_43aa2e61ea56_11 : Rule :=
  ⟨"换热站的建设", "符合国家有关设计规范和建筑节能强制性标准，在供热区域独立设置，采取隔声减振措施，避免噪声扰民，除特殊情况外", "设置在地下室、地下车库等地下空间"⟩
theorem rule_43aa2e61ea56_11 (e : Evidence) :
    (review check_43aa2e61ea56_11 e = .bothMet ↔
      e.scope check_43aa2e61ea56_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_43aa2e61ea56_11.required = .yes ∧ e.occurred check_43aa2e61ea56_11.forbidden = .no) ∧
    (review check_43aa2e61ea56_11 e = .bothFailed ↔
      e.scope check_43aa2e61ea56_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_43aa2e61ea56_11.required = .no ∧ e.occurred check_43aa2e61ea56_11.forbidden = .yes) :=
  outcomes check_43aa2e61ea56_11 e
example : tests check_43aa2e61ea56_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
