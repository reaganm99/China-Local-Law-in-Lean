import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
原文节选
第一条（节选）　为了有效预防控制病媒生物的孳生与扩散，保障人民群众的身体健康
立法目的中相邻的多项目标
-/
def check_060b251a21fb_1 : Rule :=
  ⟨["有效预防控制病媒生物的孳生与扩散", "保障人民群众的身体健康"], none, none⟩
theorem rule_060b251a21fb_1 (e : Review) :
    linked check_060b251a21fb_1 e = true ↔ e.sameVersion = true ∧ check_060b251a21fb_1.goals ≠ [] ∧
      (∀ g ∈ check_060b251a21fb_1.goals, e.supported g = true) ∧
      (∀ s, check_060b251a21fb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_060b251a21fb_1.background = some s → e.identified s = true) :=
  linked_iff check_060b251a21fb_1 e
set_option maxRecDepth 4096 in
example : tests check_060b251a21fb_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
