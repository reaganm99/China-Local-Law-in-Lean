import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第一条（节选）　为了促进城市绿化事业发展，保护和改善生态环境，建设体现北方水城特色的生态宜居园林城市，增进人民身心健康，根据国务院《城市绿化条例》等有关规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ef3f9f89286a_1 : Rule :=
  ⟨["促进城市绿化事业发展", "保护和改善生态环境", "建设体现北方水城特色的生态宜居园林城市", "增进人民身心健康"], some "根据国务院《城市绿化条例》等有关规定", some "结合本市实际"⟩
theorem rule_ef3f9f89286a_1 (e : Review) :
    linked check_ef3f9f89286a_1 e = true ↔ e.sameVersion = true ∧ check_ef3f9f89286a_1.goals ≠ [] ∧
      (∀ g ∈ check_ef3f9f89286a_1.goals, e.supported g = true) ∧
      (∀ s, check_ef3f9f89286a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ef3f9f89286a_1.background = some s → e.identified s = true) :=
  linked_iff check_ef3f9f89286a_1 e
set_option maxRecDepth 4096 in
example : tests check_ef3f9f89286a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
