import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业高质量发展
立法目的中相邻的多项目标
-/
def check_91cccdceef71_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业高质量发展"], none, none⟩
theorem rule_91cccdceef71_1 (e : Review) :
    linked check_91cccdceef71_1 e = true ↔ e.sameVersion = true ∧ check_91cccdceef71_1.goals ≠ [] ∧
      (∀ g ∈ check_91cccdceef71_1.goals, e.supported g = true) ∧
      (∀ s, check_91cccdceef71_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_91cccdceef71_1.background = some s → e.identified s = true) :=
  linked_iff check_91cccdceef71_1 e
set_option maxRecDepth 4096 in
example : tests check_91cccdceef71_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_4797477adf6c_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_4797477adf6c_1 (e : Review) :
    linked check_4797477adf6c_1 e = true ↔ e.sameVersion = true ∧ check_4797477adf6c_1.goals ≠ [] ∧
      (∀ g ∈ check_4797477adf6c_1.goals, e.supported g = true) ∧
      (∀ s, check_4797477adf6c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4797477adf6c_1.background = some s → e.identified s = true) :=
  linked_iff check_4797477adf6c_1 e
set_option maxRecDepth 4096 in
example : tests check_4797477adf6c_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
