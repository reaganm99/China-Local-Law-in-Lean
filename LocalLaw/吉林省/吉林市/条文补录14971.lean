import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第一条（节选）　为保障吉林市人民代表大会各专门委员会依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，依照《吉林省人民代表大会专门委员会工作条例》，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_64dc60b689b6_1 : Rule :=
  ⟨["保障吉林市人民代表大会各专门委员会依法履行职责"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律规定，依照《吉林省人民代表大会专门委员会工作条例》", some "结合本市实际情况"⟩
theorem rule_64dc60b689b6_1 (e : Review) :
    linked check_64dc60b689b6_1 e = true ↔ e.sameVersion = true ∧ check_64dc60b689b6_1.goals ≠ [] ∧
      (∀ g ∈ check_64dc60b689b6_1.goals, e.supported g = true) ∧
      (∀ s, check_64dc60b689b6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_64dc60b689b6_1.background = some s → e.identified s = true) :=
  linked_iff check_64dc60b689b6_1 e
set_option maxRecDepth 4096 in
example : tests check_64dc60b689b6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
