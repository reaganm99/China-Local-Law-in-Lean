import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第一条（节选）　为了加强长城保护，规范长城利用行为，挖掘长城价值，传承长城文化，根据《中华人民共和国文物保护法》、国务院《长城保护条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f87695877851_1 : Rule :=
  ⟨["加强长城保护", "规范长城利用行为", "挖掘长城价值", "传承长城文化"], some "根据《中华人民共和国文物保护法》、国务院《长城保护条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_f87695877851_1 (e : Review) :
    linked check_f87695877851_1 e = true ↔ e.sameVersion = true ∧ check_f87695877851_1.goals ≠ [] ∧
      (∀ g ∈ check_f87695877851_1.goals, e.supported g = true) ∧
      (∀ s, check_f87695877851_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f87695877851_1.background = some s → e.identified s = true) :=
  linked_iff check_f87695877851_1 e
set_option maxRecDepth 4096 in
example : tests check_f87695877851_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
