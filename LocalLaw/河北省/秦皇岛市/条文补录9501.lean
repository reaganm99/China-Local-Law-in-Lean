import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第十二条（节选）　山海关古城应当整体保护，保护各类文化遗产，保持传统格局、历史风貌和空间尺度，不得擅自改变与其相互依存的自然景观和环境。
对应履行行为与禁止行为
-/
def check_0dc296fb761a_12 : Rule :=
  ⟨"山海关古城", "整体保护，保护各类文化遗产，保持传统格局、历史风貌和空间尺度", "擅自改变与其相互依存的自然景观和环境"⟩
theorem rule_0dc296fb761a_12 (e : Evidence) :
    (review check_0dc296fb761a_12 e = .bothMet ↔
      e.scope check_0dc296fb761a_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0dc296fb761a_12.required = .yes ∧ e.occurred check_0dc296fb761a_12.forbidden = .no) ∧
    (review check_0dc296fb761a_12 e = .bothFailed ↔
      e.scope check_0dc296fb761a_12.context = .yes ∧ e.linked = .yes ∧
      e.performed check_0dc296fb761a_12.required = .no ∧ e.occurred check_0dc296fb761a_12.forbidden = .yes) :=
  outcomes check_0dc296fb761a_12 e
example : tests check_0dc296fb761a_12 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第四十五条（节选）　巡游出租汽车应当依法经营，按照国家巡游出租汽车服务标准提供服务，选择合理路线，依据计价器收费，不得故意绕道行驶或者拒载、议价。
对应履行行为与禁止行为
-/
def check_c815a808ddc9_45 : Rule :=
  ⟨"巡游出租汽车", "依法经营，按照国家巡游出租汽车服务标准提供服务，选择合理路线，依据计价器收费", "故意绕道行驶或者拒载、议价"⟩
theorem rule_c815a808ddc9_45 (e : Evidence) :
    (review check_c815a808ddc9_45 e = .bothMet ↔
      e.scope check_c815a808ddc9_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c815a808ddc9_45.required = .yes ∧ e.occurred check_c815a808ddc9_45.forbidden = .no) ∧
    (review check_c815a808ddc9_45 e = .bothFailed ↔
      e.scope check_c815a808ddc9_45.context = .yes ∧ e.linked = .yes ∧
      e.performed check_c815a808ddc9_45.required = .no ∧ e.occurred check_c815a808ddc9_45.forbidden = .yes) :=
  outcomes check_c815a808ddc9_45 e
example : tests check_c815a808ddc9_45 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement
