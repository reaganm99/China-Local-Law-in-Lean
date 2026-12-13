import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《玉树藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0
原文节选
第一条（节选）　为了传承和弘扬藏医药，促进藏医药事业发展，保护人民健康，根据《中华人民共和国中医药法》《青海省中医药条例》等法律、法规，结合本州实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1ac4fad5f85f_1 : Rule :=
  ⟨["传承和弘扬藏医药，促进藏医药事业发展，保护人民健康"], some "根据《中华人民共和国中医药法》《青海省中医药条例》等法律、法规", some "结合本州实际"⟩
theorem rule_1ac4fad5f85f_1 (e : Review) :
    linked check_1ac4fad5f85f_1 e = true ↔ e.sameVersion = true ∧ check_1ac4fad5f85f_1.goals ≠ [] ∧
      (∀ g ∈ check_1ac4fad5f85f_1.goals, e.supported g = true) ∧
      (∀ s, check_1ac4fad5f85f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1ac4fad5f85f_1.background = some s → e.identified s = true) :=
  linked_iff check_1ac4fad5f85f_1 e
set_option maxRecDepth 4096 in
example : tests check_1ac4fad5f85f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《玉树藏族自治州野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d
原文节选
第一条（节选）　为了保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生，根据《中华人民共和国野生动物保护法》《中华人民共和国青藏高原生态保护法》等法律、法规，结合本州实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_c31caf11170d_1 : Rule :=
  ⟨["保护野生动物，拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，推进生态文明建设，促进人与自然和谐共生"], some "根据《中华人民共和国野生动物保护法》《中华人民共和国青藏高原生态保护法》等法律、法规", some "结合本州实际"⟩
theorem rule_c31caf11170d_1 (e : Review) :
    linked check_c31caf11170d_1 e = true ↔ e.sameVersion = true ∧ check_c31caf11170d_1.goals ≠ [] ∧
      (∀ g ∈ check_c31caf11170d_1.goals, e.supported g = true) ∧
      (∀ s, check_c31caf11170d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c31caf11170d_1.background = some s → e.identified s = true) :=
  linked_iff check_c31caf11170d_1 e
set_option maxRecDepth 4096 in
example : tests check_c31caf11170d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
