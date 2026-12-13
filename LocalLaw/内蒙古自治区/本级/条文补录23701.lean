import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_5ece0de69ede_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_5ece0de69ede_1 (e : Review) :
    linked check_5ece0de69ede_1 e = true ↔ e.sameVersion = true ∧ check_5ece0de69ede_1.goals ≠ [] ∧
      (∀ g ∈ check_5ece0de69ede_1.goals, e.supported g = true) ∧
      (∀ s, check_5ece0de69ede_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5ece0de69ede_1.background = some s → e.identified s = true) :=
  linked_iff check_5ece0de69ede_1 e
set_option maxRecDepth 4096 in
example : tests check_5ece0de69ede_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第一条（节选）　为了加强畜禽屠宰管理，保证畜禽产品质量安全，保障公众身体健康
立法目的中相邻的多项目标
-/
def check_d307f81e550e_1 : Rule :=
  ⟨["加强畜禽屠宰管理", "保证畜禽产品质量安全", "保障公众身体健康"], none, none⟩
theorem rule_d307f81e550e_1 (e : Review) :
    linked check_d307f81e550e_1 e = true ↔ e.sameVersion = true ∧ check_d307f81e550e_1.goals ≠ [] ∧
      (∀ g ∈ check_d307f81e550e_1.goals, e.supported g = true) ∧
      (∀ s, check_d307f81e550e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d307f81e550e_1.background = some s → e.identified s = true) :=
  linked_iff check_d307f81e550e_1 e
set_option maxRecDepth 4096 in
example : tests check_d307f81e550e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《内蒙古自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7d3752b0898
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序和公共安全
立法目的中相邻的多项目标
-/
def check_ebdd3694c9a4_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序和公共安全"], none, none⟩
theorem rule_ebdd3694c9a4_1 (e : Review) :
    linked check_ebdd3694c9a4_1 e = true ↔ e.sameVersion = true ∧ check_ebdd3694c9a4_1.goals ≠ [] ∧
      (∀ g ∈ check_ebdd3694c9a4_1.goals, e.supported g = true) ∧
      (∀ s, check_ebdd3694c9a4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ebdd3694c9a4_1.background = some s → e.identified s = true) :=
  linked_iff check_ebdd3694c9a4_1 e
set_option maxRecDepth 4096 in
example : tests check_ebdd3694c9a4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《内蒙古自治区肉业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4362ff245c
原文节选
第一条（节选）　为了促进自治区肉业高质量发展，推动国家重要农畜产品生产基地建设
立法目的中相邻的多项目标
-/
def check_8c196b277867_1 : Rule :=
  ⟨["促进自治区肉业高质量发展", "推动国家重要农畜产品生产基地建设"], none, none⟩
theorem rule_8c196b277867_1 (e : Review) :
    linked check_8c196b277867_1 e = true ↔ e.sameVersion = true ∧ check_8c196b277867_1.goals ≠ [] ∧
      (∀ g ∈ check_8c196b277867_1.goals, e.supported g = true) ∧
      (∀ s, check_8c196b277867_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c196b277867_1.background = some s → e.identified s = true) :=
  linked_iff check_8c196b277867_1 e
set_option maxRecDepth 4096 in
example : tests check_8c196b277867_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
