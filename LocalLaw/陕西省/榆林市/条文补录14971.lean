import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第一条（节选）　为了加强气象灾害防御重点单位的安全管理，避免、减轻气象灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》、《陕西省气象灾害防御条例》等法律法规，结合本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_bfac67d6177d_1 : Rule :=
  ⟨["加强气象灾害防御重点单位的安全管理，避免、减轻气象灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》、《陕西省气象灾害防御条例》等法律法规", some "结合本市实际"⟩
theorem rule_bfac67d6177d_1 (e : Review) :
    linked check_bfac67d6177d_1 e = true ↔ e.sameVersion = true ∧ check_bfac67d6177d_1.goals ≠ [] ∧
      (∀ g ∈ check_bfac67d6177d_1.goals, e.supported g = true) ∧
      (∀ s, check_bfac67d6177d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bfac67d6177d_1.background = some s → e.identified s = true) :=
  linked_iff check_bfac67d6177d_1 e
set_option maxRecDepth 4096 in
example : tests check_bfac67d6177d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
