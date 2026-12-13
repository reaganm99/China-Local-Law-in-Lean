import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第一条（节选）　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全，保障社会主义现代化建设顺利进行
立法目的中相邻的多项目标
-/
def check_b04108c9d107_1 : Rule :=
  ⟨["防治洪水", "防御、减轻洪涝灾害", "维护人民的生命和财产安全", "保障社会主义现代化建设顺利进行"], none, none⟩
theorem rule_b04108c9d107_1 (e : Review) :
    linked check_b04108c9d107_1 e = true ↔ e.sameVersion = true ∧ check_b04108c9d107_1.goals ≠ [] ∧
      (∀ g ∈ check_b04108c9d107_1.goals, e.supported g = true) ∧
      (∀ s, check_b04108c9d107_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b04108c9d107_1.background = some s → e.identified s = true) :=
  linked_iff check_b04108c9d107_1 e
set_option maxRecDepth 4096 in
example : tests check_b04108c9d107_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
