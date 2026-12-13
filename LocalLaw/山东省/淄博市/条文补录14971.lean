import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第一条（节选）　为了加强电梯安全工作，预防电梯事故，保障人民群众生命和财产安全，提高人民生活质量，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_67190466cbb5_1 : Rule :=
  ⟨["加强电梯安全工作，预防电梯事故，保障人民群众生命和财产安全，提高人民生活质量"], some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、法规", some "结合本市实际"⟩
theorem rule_67190466cbb5_1 (e : Review) :
    linked check_67190466cbb5_1 e = true ↔ e.sameVersion = true ∧ check_67190466cbb5_1.goals ≠ [] ∧
      (∀ g ∈ check_67190466cbb5_1.goals, e.supported g = true) ∧
      (∀ s, check_67190466cbb5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67190466cbb5_1.background = some s → e.identified s = true) :=
  linked_iff check_67190466cbb5_1 e
set_option maxRecDepth 4096 in
example : tests check_67190466cbb5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
