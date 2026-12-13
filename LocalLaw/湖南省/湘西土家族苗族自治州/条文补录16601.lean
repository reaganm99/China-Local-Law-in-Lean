import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第一条（节选）　为了保护生物多样性，推进生态文明建设，实现人与自然和谐共生，根据有关法律法规，结合本州实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a95818d1caca_1 : Rule :=
  ⟨["保护生物多样性，推进生态文明建设，实现人与自然和谐共生"], some "根据有关法律法规", some "结合本州实际"⟩
theorem rule_a95818d1caca_1 (e : Review) :
    linked check_a95818d1caca_1 e = true ↔ e.sameVersion = true ∧ check_a95818d1caca_1.goals ≠ [] ∧
      (∀ g ∈ check_a95818d1caca_1.goals, e.supported g = true) ∧
      (∀ s, check_a95818d1caca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a95818d1caca_1.background = some s → e.identified s = true) :=
  linked_iff check_a95818d1caca_1 e
set_option maxRecDepth 4096 in
example : tests check_a95818d1caca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第一条（节选）　为了加强白云山国家级自然保护区(以下简称白云山保护区)的保护管理，根据《中华人民共和国森林法》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》等法律法规，结合白云山保护区实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_2b25ea31b048_1 : Rule :=
  ⟨["加强白云山国家级自然保护区(以下简称白云山保护区)的保护管理"], some "根据《中华人民共和国森林法》、《中华人民共和国野生动物保护法》、《中华人民共和国自然保护区条例》等法律法规", some "结合白云山保护区实际"⟩
theorem rule_2b25ea31b048_1 (e : Review) :
    linked check_2b25ea31b048_1 e = true ↔ e.sameVersion = true ∧ check_2b25ea31b048_1.goals ≠ [] ∧
      (∀ g ∈ check_2b25ea31b048_1.goals, e.supported g = true) ∧
      (∀ s, check_2b25ea31b048_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b25ea31b048_1.background = some s → e.identified s = true) :=
  linked_iff check_2b25ea31b048_1 e
set_option maxRecDepth 4096 in
example : tests check_2b25ea31b048_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
