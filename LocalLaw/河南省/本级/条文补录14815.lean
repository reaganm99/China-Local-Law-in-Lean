import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第一条（节选）　为加强开封城墙的保护管理，根据《中华人民共和国文物保护法》等有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_56719b7be624_1 : Rule :=
  ⟨["加强开封城墙的保护管理"], some "根据《中华人民共和国文物保护法》等有关法律、法规", none⟩
theorem rule_56719b7be624_1 (e : Review) :
    linked check_56719b7be624_1 e = true ↔ e.sameVersion = true ∧ check_56719b7be624_1.goals ≠ [] ∧
      (∀ g ∈ check_56719b7be624_1.goals, e.supported g = true) ∧
      (∀ s, check_56719b7be624_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_56719b7be624_1.background = some s → e.identified s = true) :=
  linked_iff check_56719b7be624_1 e
set_option maxRecDepth 4096 in
example : tests check_56719b7be624_1 =
    [true, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
