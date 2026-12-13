import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第一条（节选）　为维护和保障妇女的合法权益，促进男女平等和社会和谐，依据《中华人民共和国妇女权益保障法》和《广东省实施〈中华人民共和国妇女权益保障法〉办法》等相关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ccfc7a60feb6_1 : Rule :=
  ⟨["维护和保障妇女的合法权益，促进男女平等和社会和谐"], some "依据《中华人民共和国妇女权益保障法》和《广东省实施〈中华人民共和国妇女权益保障法〉办法》等相关法律、法规", some "结合本市实际"⟩
theorem rule_ccfc7a60feb6_1 (e : Review) :
    linked check_ccfc7a60feb6_1 e = true ↔ e.sameVersion = true ∧ check_ccfc7a60feb6_1.goals ≠ [] ∧
      (∀ g ∈ check_ccfc7a60feb6_1.goals, e.supported g = true) ∧
      (∀ s, check_ccfc7a60feb6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ccfc7a60feb6_1.background = some s → e.identified s = true) :=
  linked_iff check_ccfc7a60feb6_1 e
set_option maxRecDepth 4096 in
example : tests check_ccfc7a60feb6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
