import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第一条（节选）　为了预防、控制艾滋病的发生与流行，保障公众身心健康和公共卫生安全
立法目的中相邻的多项目标
-/
def check_bf2be12d91e4_1 : Rule :=
  ⟨["预防、控制艾滋病的发生与流行", "保障公众身心健康和公共卫生安全"], none, none⟩
theorem rule_bf2be12d91e4_1 (e : Review) :
    linked check_bf2be12d91e4_1 e = true ↔ e.sameVersion = true ∧ check_bf2be12d91e4_1.goals ≠ [] ∧
      (∀ g ∈ check_bf2be12d91e4_1.goals, e.supported g = true) ∧
      (∀ s, check_bf2be12d91e4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bf2be12d91e4_1.background = some s → e.identified s = true) :=
  linked_iff check_bf2be12d91e4_1 e
set_option maxRecDepth 4096 in
example : tests check_bf2be12d91e4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
