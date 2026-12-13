import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第一条（节选）　为了传承发展“后陈经验”，推进基层治理体系和治理能力现代化，根据《中华人民共和国村民委员会组织法》《中华人民共和国农村集体经济组织法》《浙江省实施〈中华人民共和国村民委员会组织法〉办法》等有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_57f679e08763_1 : Rule :=
  ⟨["传承发展“后陈经验”", "推进基层治理体系和治理能力现代化"], some "根据《中华人民共和国村民委员会组织法》《中华人民共和国农村集体经济组织法》《浙江省实施〈中华人民共和国村民委员会组织法〉办法》等有关法律法规", some "结合本市实际"⟩
theorem rule_57f679e08763_1 (e : Review) :
    linked check_57f679e08763_1 e = true ↔ e.sameVersion = true ∧ check_57f679e08763_1.goals ≠ [] ∧
      (∀ g ∈ check_57f679e08763_1.goals, e.supported g = true) ∧
      (∀ s, check_57f679e08763_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57f679e08763_1.background = some s → e.identified s = true) :=
  linked_iff check_57f679e08763_1 e
set_option maxRecDepth 4096 in
example : tests check_57f679e08763_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第一条（节选）　为了促进城市绿化事业发展，改善生态环境，美化生活环境，建设生态宜居城市，增进公众身心健康，根据国务院《城市绿化条例》和其他有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_76c62f684cd1_1 : Rule :=
  ⟨["促进城市绿化事业发展", "改善生态环境", "美化生活环境", "建设生态宜居城市", "增进公众身心健康"], some "根据国务院《城市绿化条例》和其他有关法律、法规", some "结合本市实际"⟩
theorem rule_76c62f684cd1_1 (e : Review) :
    linked check_76c62f684cd1_1 e = true ↔ e.sameVersion = true ∧ check_76c62f684cd1_1.goals ≠ [] ∧
      (∀ g ∈ check_76c62f684cd1_1.goals, e.supported g = true) ∧
      (∀ s, check_76c62f684cd1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_76c62f684cd1_1.background = some s → e.identified s = true) :=
  linked_iff check_76c62f684cd1_1 e
set_option maxRecDepth 4096 in
example : tests check_76c62f684cd1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
