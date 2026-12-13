import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第一条（节选）　为了维护道路交通秩序，保障道路交通安全，提高道路通行效率
立法目的中相邻的多项目标
-/
def check_aaa2613985c0_1 : Rule :=
  ⟨["维护道路交通秩序", "保障道路交通安全", "提高道路通行效率"], none, none⟩
theorem rule_aaa2613985c0_1 (e : Review) :
    linked check_aaa2613985c0_1 e = true ↔ e.sameVersion = true ∧ check_aaa2613985c0_1.goals ≠ [] ∧
      (∀ g ∈ check_aaa2613985c0_1.goals, e.supported g = true) ∧
      (∀ s, check_aaa2613985c0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aaa2613985c0_1.background = some s → e.identified s = true) :=
  linked_iff check_aaa2613985c0_1 e
set_option maxRecDepth 4096 in
example : tests check_aaa2613985c0_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第一条（节选）　为了预防、控制和消除黑热病的发生与流行，营造健康卫生的公共环境，保障公民身体健康
立法目的中相邻的多项目标
-/
def check_1ee0c16b754a_1 : Rule :=
  ⟨["预防、控制和消除黑热病的发生与流行", "营造健康卫生的公共环境", "保障公民身体健康"], none, none⟩
theorem rule_1ee0c16b754a_1 (e : Review) :
    linked check_1ee0c16b754a_1 e = true ↔ e.sameVersion = true ∧ check_1ee0c16b754a_1.goals ≠ [] ∧
      (∀ g ∈ check_1ee0c16b754a_1.goals, e.supported g = true) ∧
      (∀ s, check_1ee0c16b754a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1ee0c16b754a_1.background = some s → e.identified s = true) :=
  linked_iff check_1ee0c16b754a_1 e
set_option maxRecDepth 4096 in
example : tests check_1ee0c16b754a_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
