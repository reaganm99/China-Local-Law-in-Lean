import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第一条（节选）　为了加强自治州农田防护林体系建设，充分发挥农田防护林的作用，推进生态文明建设、乡村振兴和高质量发展，根据《中华人民共和国森林法》等法律、法规，结合自治州实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_89e37bd3c846_1 : Rule :=
  ⟨["加强自治州农田防护林体系建设，充分发挥农田防护林的作用，推进生态文明建设、乡村振兴和高质量发展"], some "根据《中华人民共和国森林法》等法律、法规", some "结合自治州实际"⟩
theorem rule_89e37bd3c846_1 (e : Review) :
    linked check_89e37bd3c846_1 e = true ↔ e.sameVersion = true ∧ check_89e37bd3c846_1.goals ≠ [] ∧
      (∀ g ∈ check_89e37bd3c846_1.goals, e.supported g = true) ∧
      (∀ s, check_89e37bd3c846_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89e37bd3c846_1.background = some s → e.identified s = true) :=
  linked_iff check_89e37bd3c846_1 e
set_option maxRecDepth 4096 in
example : tests check_89e37bd3c846_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
