import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，预防和减少安全事故，保护公民生命财产安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》、《中华人民共和国产品质量法》等法律法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_023a6a3a325c_1 : Rule :=
  ⟨["加强电动自行车管理，维护道路交通秩序，预防和减少安全事故，保护公民生命财产安全"], some "根据《中华人民共和国道路交通安全法》、《中华人民共和国消防法》、《中华人民共和国产品质量法》等法律法规", some "结合凉山彝族自治州（以下简称自治州）实际"⟩
theorem rule_023a6a3a325c_1 (e : Review) :
    linked check_023a6a3a325c_1 e = true ↔ e.sameVersion = true ∧ check_023a6a3a325c_1.goals ≠ [] ∧
      (∀ g ∈ check_023a6a3a325c_1.goals, e.supported g = true) ∧
      (∀ s, check_023a6a3a325c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_023a6a3a325c_1.background = some s → e.identified s = true) :=
  linked_iff check_023a6a3a325c_1 e
set_option maxRecDepth 4096 in
example : tests check_023a6a3a325c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
