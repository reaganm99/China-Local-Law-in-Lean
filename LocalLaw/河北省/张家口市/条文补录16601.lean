import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第一条（节选）　为了加强河道和水库的管理，改善水生态环境，推进首都水源涵养功能区和生态环境支撑区建设，根据《中华人民共和国防洪法》《中华人民共和国河道管理条例》《河北省河湖保护和治理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2d43a677dec4_1 : Rule :=
  ⟨["加强河道和水库的管理，改善水生态环境，推进首都水源涵养功能区和生态环境支撑区建设"], some "根据《中华人民共和国防洪法》《中华人民共和国河道管理条例》《河北省河湖保护和治理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_2d43a677dec4_1 (e : Review) :
    linked check_2d43a677dec4_1 e = true ↔ e.sameVersion = true ∧ check_2d43a677dec4_1.goals ≠ [] ∧
      (∀ g ∈ check_2d43a677dec4_1.goals, e.supported g = true) ∧
      (∀ s, check_2d43a677dec4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2d43a677dec4_1.background = some s → e.identified s = true) :=
  linked_iff check_2d43a677dec4_1 e
set_option maxRecDepth 4096 in
example : tests check_2d43a677dec4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第一条（节选）　为了加强烟花爆竹安全管理，保障公共安全和人身、财产安全，改善大气环境质量，根据国家有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_cadff61806c5_1 : Rule :=
  ⟨["加强烟花爆竹安全管理，保障公共安全和人身、财产安全，改善大气环境质量"], some "根据国家有关法律、法规", some "结合本市实际"⟩
theorem rule_cadff61806c5_1 (e : Review) :
    linked check_cadff61806c5_1 e = true ↔ e.sameVersion = true ∧ check_cadff61806c5_1.goals ≠ [] ∧
      (∀ g ∈ check_cadff61806c5_1.goals, e.supported g = true) ∧
      (∀ s, check_cadff61806c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cadff61806c5_1.background = some s → e.identified s = true) :=
  linked_iff check_cadff61806c5_1 e
set_option maxRecDepth 4096 in
example : tests check_cadff61806c5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
