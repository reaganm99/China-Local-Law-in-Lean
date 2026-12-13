import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《新疆维吾尔自治区实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7d6b2db61eb
原文节选
第一条（节选）　为了预防土地沙化，治理和利用沙化土地，维护生态安全，促进经济和社会高质量发展，加快推进人与自然和谐共生的现代化
立法目的中相邻的多项目标
-/
def check_dfe7bd8f41df_1 : Rule :=
  ⟨["预防土地沙化", "治理和利用沙化土地", "维护生态安全", "促进经济和社会高质量发展", "加快推进人与自然和谐共生的现代化"], none, none⟩
theorem rule_dfe7bd8f41df_1 (e : Review) :
    linked check_dfe7bd8f41df_1 e = true ↔ e.sameVersion = true ∧ check_dfe7bd8f41df_1.goals ≠ [] ∧
      (∀ g ∈ check_dfe7bd8f41df_1.goals, e.supported g = true) ∧
      (∀ s, check_dfe7bd8f41df_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dfe7bd8f41df_1.background = some s → e.identified s = true) :=
  linked_iff check_dfe7bd8f41df_1 e
set_option maxRecDepth 4096 in
example : tests check_dfe7bd8f41df_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
原文节选
第一条（节选）　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全
立法目的中相邻的多项目标
-/
def check_752bd0e5a611_1 : Rule :=
  ⟨["防治洪水", "防御、减轻洪涝灾害", "维护人民的生命和财产安全"], none, none⟩
theorem rule_752bd0e5a611_1 (e : Review) :
    linked check_752bd0e5a611_1 e = true ↔ e.sameVersion = true ∧ check_752bd0e5a611_1.goals ≠ [] ∧
      (∀ g ∈ check_752bd0e5a611_1.goals, e.supported g = true) ∧
      (∀ s, check_752bd0e5a611_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_752bd0e5a611_1.background = some s → e.identified s = true) :=
  linked_iff check_752bd0e5a611_1 e
set_option maxRecDepth 4096 in
example : tests check_752bd0e5a611_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第一条（节选）　保护公民生命和财产安全，促进经济社会的可持续发展
立法目的中相邻的多项目标
-/
def check_314815dd714e_1 : Rule :=
  ⟨["保护公民生命和财产安全", "促进经济社会的可持续发展"], none, none⟩
theorem rule_314815dd714e_1 (e : Review) :
    linked check_314815dd714e_1 e = true ↔ e.sameVersion = true ∧ check_314815dd714e_1.goals ≠ [] ∧
      (∀ g ∈ check_314815dd714e_1.goals, e.supported g = true) ∧
      (∀ s, check_314815dd714e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_314815dd714e_1.background = some s → e.identified s = true) :=
  linked_iff check_314815dd714e_1 e
set_option maxRecDepth 4096 in
example : tests check_314815dd714e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
