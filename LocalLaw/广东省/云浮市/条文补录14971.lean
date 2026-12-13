import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第一条（节选）　为了加强暴雨灾害防御，避免、减轻暴雨灾害造成的损失，保障人民生命财产安全，根据《中华人民共和国突发事件应对法》、《中华人民共和国气象法》、《气象灾害防御条例》等法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a3bfdf7b4694_1 : Rule :=
  ⟨["加强暴雨灾害防御，避免、减轻暴雨灾害造成的损失，保障人民生命财产安全"], some "根据《中华人民共和国突发事件应对法》、《中华人民共和国气象法》、《气象灾害防御条例》等法律法规", some "结合本市实际"⟩
theorem rule_a3bfdf7b4694_1 (e : Review) :
    linked check_a3bfdf7b4694_1 e = true ↔ e.sameVersion = true ∧ check_a3bfdf7b4694_1.goals ≠ [] ∧
      (∀ g ∈ check_a3bfdf7b4694_1.goals, e.supported g = true) ∧
      (∀ s, check_a3bfdf7b4694_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3bfdf7b4694_1.background = some s → e.identified s = true) :=
  linked_iff check_a3bfdf7b4694_1 e
set_option maxRecDepth 4096 in
example : tests check_a3bfdf7b4694_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
