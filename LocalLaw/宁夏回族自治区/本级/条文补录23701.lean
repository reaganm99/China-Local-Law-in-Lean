import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_4a2c796ccf81_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_4a2c796ccf81_1 (e : Review) :
    linked check_4a2c796ccf81_1 e = true ↔ e.sameVersion = true ∧ check_4a2c796ccf81_1.goals ≠ [] ∧
      (∀ g ∈ check_4a2c796ccf81_1.goals, e.supported g = true) ∧
      (∀ s, check_4a2c796ccf81_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4a2c796ccf81_1.background = some s → e.identified s = true) :=
  linked_iff check_4a2c796ccf81_1 e
set_option maxRecDepth 4096 in
example : tests check_4a2c796ccf81_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第一条（节选）　维护建设工程勘察、设计市场秩序，保证建设工程质量
立法目的中相邻的多项目标
-/
def check_6ee58cbdb214_1 : Rule :=
  ⟨["维护建设工程勘察、设计市场秩序", "保证建设工程质量"], none, none⟩
theorem rule_6ee58cbdb214_1 (e : Review) :
    linked check_6ee58cbdb214_1 e = true ↔ e.sameVersion = true ∧ check_6ee58cbdb214_1.goals ≠ [] ∧
      (∀ g ∈ check_6ee58cbdb214_1.goals, e.supported g = true) ∧
      (∀ s, check_6ee58cbdb214_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6ee58cbdb214_1.background = some s → e.identified s = true) :=
  linked_iff check_6ee58cbdb214_1 e
set_option maxRecDepth 4096 in
example : tests check_6ee58cbdb214_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第一条（节选）　为了保证生活饮用水卫生安全，保障人体健康
立法目的中相邻的多项目标
-/
def check_ab2880f1a728_1 : Rule :=
  ⟨["保证生活饮用水卫生安全", "保障人体健康"], none, none⟩
theorem rule_ab2880f1a728_1 (e : Review) :
    linked check_ab2880f1a728_1 e = true ↔ e.sameVersion = true ∧ check_ab2880f1a728_1.goals ≠ [] ∧
      (∀ g ∈ check_ab2880f1a728_1.goals, e.supported g = true) ∧
      (∀ s, check_ab2880f1a728_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ab2880f1a728_1.background = some s → e.identified s = true) :=
  linked_iff check_ab2880f1a728_1 e
set_option maxRecDepth 4096 in
example : tests check_ab2880f1a728_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_031f7a523a6c_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_031f7a523a6c_1 (e : Review) :
    linked check_031f7a523a6c_1 e = true ↔ e.sameVersion = true ∧ check_031f7a523a6c_1.goals ≠ [] ∧
      (∀ g ∈ check_031f7a523a6c_1.goals, e.supported g = true) ∧
      (∀ s, check_031f7a523a6c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_031f7a523a6c_1.background = some s → e.identified s = true) :=
  linked_iff check_031f7a523a6c_1 e
set_option maxRecDepth 4096 in
example : tests check_031f7a523a6c_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
原文节选
第一条（节选）　为了预防、控制结核病传播和流行，保障人民身体健康
立法目的中相邻的多项目标
-/
def check_2e395d601de4_1 : Rule :=
  ⟨["预防、控制结核病传播和流行", "保障人民身体健康"], none, none⟩
theorem rule_2e395d601de4_1 (e : Review) :
    linked check_2e395d601de4_1 e = true ↔ e.sameVersion = true ∧ check_2e395d601de4_1.goals ≠ [] ∧
      (∀ g ∈ check_2e395d601de4_1.goals, e.supported g = true) ∧
      (∀ s, check_2e395d601de4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2e395d601de4_1.background = some s → e.identified s = true) :=
  linked_iff check_2e395d601de4_1 e
set_option maxRecDepth 4096 in
example : tests check_2e395d601de4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
