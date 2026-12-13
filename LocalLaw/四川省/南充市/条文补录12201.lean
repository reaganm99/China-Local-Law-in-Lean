import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第一条（节选）　为了贯彻落实《四川省嘉陵江流域生态环境保护条例》，结合南充市实际，制定本实施办法。
制定目的与本地前提核对
-/
def check_ca9bca9bef45_1 : Rule :=
  ⟨["贯彻落实《四川省嘉陵江流域生态环境保护条例》"], none, some "结合南充市实际"⟩
theorem rule_ca9bca9bef45_1 (e : Review) :
    linked check_ca9bca9bef45_1 e = true ↔ e.sameVersion = true ∧ check_ca9bca9bef45_1.goals ≠ [] ∧
      (∀ g ∈ check_ca9bca9bef45_1.goals, e.supported g = true) ∧
      (∀ s, check_ca9bca9bef45_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ca9bca9bef45_1.background = some s → e.identified s = true) :=
  linked_iff check_ca9bca9bef45_1 e
set_option maxRecDepth 4096 in
example : tests check_ca9bca9bef45_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
