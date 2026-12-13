import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第一条（节选）　为了保证省人民代表大会常务委员会依法行使讨论、决定重大事项的职权，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律有关规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_0912efa70dc0_1 : Rule :=
  ⟨["保证省人民代表大会常务委员会依法行使讨论、决定重大事项的职权"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律有关规定", some "结合本省实际"⟩
theorem rule_0912efa70dc0_1 (e : Review) :
    linked check_0912efa70dc0_1 e = true ↔ e.sameVersion = true ∧ check_0912efa70dc0_1.goals ≠ [] ∧
      (∀ g ∈ check_0912efa70dc0_1.goals, e.supported g = true) ∧
      (∀ s, check_0912efa70dc0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0912efa70dc0_1.background = some s → e.identified s = true) :=
  linked_iff check_0912efa70dc0_1 e
set_option maxRecDepth 4096 in
example : tests check_0912efa70dc0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
