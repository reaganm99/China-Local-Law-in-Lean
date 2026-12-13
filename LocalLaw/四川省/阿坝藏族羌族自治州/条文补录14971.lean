import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第一条（节选）　为了科学预防和扑救森林草原火灾，保障人民生命财产安全，保护森林草原资源，维护生态安全，根据《中华人民共和国森林法》《中华人民共和国草原法》《森林防火条例》《草原防火条例》等有关法律法规，结合阿坝藏族羌族自治州（以下简称自治州）实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_16a9b8ecc40f_1 : Rule :=
  ⟨["科学预防和扑救森林草原火灾，保障人民生命财产安全，保护森林草原资源，维护生态安全"], some "根据《中华人民共和国森林法》《中华人民共和国草原法》《森林防火条例》《草原防火条例》等有关法律法规", some "结合阿坝藏族羌族自治州（以下简称自治州）实际"⟩
theorem rule_16a9b8ecc40f_1 (e : Review) :
    linked check_16a9b8ecc40f_1 e = true ↔ e.sameVersion = true ∧ check_16a9b8ecc40f_1.goals ≠ [] ∧
      (∀ g ∈ check_16a9b8ecc40f_1.goals, e.supported g = true) ∧
      (∀ s, check_16a9b8ecc40f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_16a9b8ecc40f_1.background = some s → e.identified s = true) :=
  linked_iff check_16a9b8ecc40f_1 e
set_option maxRecDepth 4096 in
example : tests check_16a9b8ecc40f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第一条（节选）　为了加强红色资源保护，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》《四川省红色资源保护传承条例》等法律、法规，结合阿坝藏族羌族自治州（以下简称自治州）实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2f393b72f51d_1 : Rule :=
  ⟨["加强红色资源保护，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观"], some "根据《中华人民共和国英雄烈士保护法》《中华人民共和国文物保护法》《四川省红色资源保护传承条例》等法律、法规", some "结合阿坝藏族羌族自治州（以下简称自治州）实际"⟩
theorem rule_2f393b72f51d_1 (e : Review) :
    linked check_2f393b72f51d_1 e = true ↔ e.sameVersion = true ∧ check_2f393b72f51d_1.goals ≠ [] ∧
      (∀ g ∈ check_2f393b72f51d_1.goals, e.supported g = true) ∧
      (∀ s, check_2f393b72f51d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2f393b72f51d_1.background = some s → e.identified s = true) :=
  linked_iff check_2f393b72f51d_1 e
set_option maxRecDepth 4096 in
example : tests check_2f393b72f51d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
