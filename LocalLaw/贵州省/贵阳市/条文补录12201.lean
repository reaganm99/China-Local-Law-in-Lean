import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第一条（节选）　为了做强做优数字经济，发挥引领支撑作用，发展新质生产力，加快数字经济发展创新区核心区建设，打造“中国数谷”，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_db32acbd181b_1 : Rule :=
  ⟨["做强做优数字经济", "发挥引领支撑作用", "发展新质生产力", "加快数字经济发展创新区核心区建设", "打造“中国数谷”"], some "根据有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_db32acbd181b_1 (e : Review) :
    linked check_db32acbd181b_1 e = true ↔ e.sameVersion = true ∧ check_db32acbd181b_1.goals ≠ [] ∧
      (∀ g ∈ check_db32acbd181b_1.goals, e.supported g = true) ∧
      (∀ s, check_db32acbd181b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db32acbd181b_1.background = some s → e.identified s = true) :=
  linked_iff check_db32acbd181b_1 e
set_option maxRecDepth 4096 in
example : tests check_db32acbd181b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第一条（节选）　为了促进贵阳综合保税区（以下简称综保区）发展，根据有关法律、法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_61a23c41406f_1 : Rule :=
  ⟨["促进贵阳综合保税区（以下简称综保区）发展"], some "根据有关法律、法规", some "结合实际"⟩
theorem rule_61a23c41406f_1 (e : Review) :
    linked check_61a23c41406f_1 e = true ↔ e.sameVersion = true ∧ check_61a23c41406f_1.goals ≠ [] ∧
      (∀ g ∈ check_61a23c41406f_1.goals, e.supported g = true) ∧
      (∀ s, check_61a23c41406f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_61a23c41406f_1.background = some s → e.identified s = true) :=
  linked_iff check_61a23c41406f_1 e
set_option maxRecDepth 4096 in
example : tests check_61a23c41406f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
