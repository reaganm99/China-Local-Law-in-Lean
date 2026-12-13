import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第一条（节选）　为了保障市人民代表大会代表依法行使提出代表议案，质询案，建议、批评和意见的权利，做好办理工作，发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》及其他有关法律法规的规定，结合我市实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_d7a4c312e6e7_1 : Rule :=
  ⟨["保障市人民代表大会代表依法行使提出代表议案，质询案，建议、批评和意见的权利，做好办理工作，发挥代表作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》及其他有关法律法规的规定", some "结合我市实际"⟩
theorem rule_d7a4c312e6e7_1 (e : Review) :
    linked check_d7a4c312e6e7_1 e = true ↔ e.sameVersion = true ∧ check_d7a4c312e6e7_1.goals ≠ [] ∧
      (∀ g ∈ check_d7a4c312e6e7_1.goals, e.supported g = true) ∧
      (∀ s, check_d7a4c312e6e7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d7a4c312e6e7_1.background = some s → e.identified s = true) :=
  linked_iff check_d7a4c312e6e7_1 e
set_option maxRecDepth 4096 in
example : tests check_d7a4c312e6e7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
