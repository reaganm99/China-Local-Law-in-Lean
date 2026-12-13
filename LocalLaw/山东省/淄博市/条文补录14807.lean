import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第一条（节选）　为了推动全市节约能源，提高能源利用效率，保护和改善环境，促进经济社会全面协调可持续发展，根据《中华人民共和国节约能源法》《山东省节约能源条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_95c5e029e881_1 : Rule :=
  ⟨["推动全市节约能源", "提高能源利用效率", "保护和改善环境", "促进经济社会全面协调可持续发展"], some "根据《中华人民共和国节约能源法》《山东省节约能源条例》和有关法律、法规", some "结合本市实际"⟩
theorem rule_95c5e029e881_1 (e : Review) :
    linked check_95c5e029e881_1 e = true ↔ e.sameVersion = true ∧ check_95c5e029e881_1.goals ≠ [] ∧
      (∀ g ∈ check_95c5e029e881_1.goals, e.supported g = true) ∧
      (∀ s, check_95c5e029e881_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_95c5e029e881_1.background = some s → e.identified s = true) :=
  linked_iff check_95c5e029e881_1 e
set_option maxRecDepth 4096 in
example : tests check_95c5e029e881_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
