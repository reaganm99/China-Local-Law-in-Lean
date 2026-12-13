import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第一条（节选）　为加强对三河历史文化名镇的保护和管理，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bc246a44de47_1 : Rule :=
  ⟨["加强对三河历史文化名镇的保护和管理"], some "根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》等法律、法规", some "结合实际"⟩
theorem rule_bc246a44de47_1 (e : Review) :
    linked check_bc246a44de47_1 e = true ↔ e.sameVersion = true ∧ check_bc246a44de47_1.goals ≠ [] ∧
      (∀ g ∈ check_bc246a44de47_1.goals, e.supported g = true) ∧
      (∀ s, check_bc246a44de47_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bc246a44de47_1.background = some s → e.identified s = true) :=
  linked_iff check_bc246a44de47_1 e
set_option maxRecDepth 4096 in
example : tests check_bc246a44de47_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第一条（节选）　为了对基本农田实行特殊保护，促进农业生产和社会经济的可持续发展，根据《中华人民共和国土地管理法》、《基本农田保护条例》和其他有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3f953737490f_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国土地管理法》、《基本农田保护条例》和其他有关法律法规", some "结合本市实际"⟩
theorem rule_3f953737490f_1 (e : Review) :
    linked check_3f953737490f_1 e = true ↔ e.sameVersion = true ∧ check_3f953737490f_1.goals ≠ [] ∧
      (∀ g ∈ check_3f953737490f_1.goals, e.supported g = true) ∧
      (∀ s, check_3f953737490f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3f953737490f_1.background = some s → e.identified s = true) :=
  linked_iff check_3f953737490f_1 e
set_option maxRecDepth 4096 in
example : tests check_3f953737490f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
