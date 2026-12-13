import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第一条（节选）　为了促进农村集体经济健康发展，保护农村集体经济组织及其成员的合法权益，加强和规范农村集体经济组织管理
立法目的中相邻的多项目标
-/
def check_dfdb2f762c2a_1 : Rule :=
  ⟨["促进农村集体经济健康发展", "保护农村集体经济组织及其成员的合法权益", "加强和规范农村集体经济组织管理"], none, none⟩
theorem rule_dfdb2f762c2a_1 (e : Review) :
    linked check_dfdb2f762c2a_1 e = true ↔ e.sameVersion = true ∧ check_dfdb2f762c2a_1.goals ≠ [] ∧
      (∀ g ∈ check_dfdb2f762c2a_1.goals, e.supported g = true) ∧
      (∀ s, check_dfdb2f762c2a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dfdb2f762c2a_1.background = some s → e.identified s = true) :=
  linked_iff check_dfdb2f762c2a_1 e
set_option maxRecDepth 4096 in
example : tests check_dfdb2f762c2a_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_d327951cded6_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_d327951cded6_1 (e : Review) :
    linked check_d327951cded6_1 e = true ↔ e.sameVersion = true ∧ check_d327951cded6_1.goals ≠ [] ∧
      (∀ g ∈ check_d327951cded6_1.goals, e.supported g = true) ∧
      (∀ s, check_d327951cded6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d327951cded6_1.background = some s → e.identified s = true) :=
  linked_iff check_d327951cded6_1 e
set_option maxRecDepth 4096 in
example : tests check_d327951cded6_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第一条（节选）　为了加强对历史文化建筑的保护，传承优秀历史文化，促进城乡建设与社会文化协调发展
立法目的中相邻的多项目标
-/
def check_6a7768162515_1 : Rule :=
  ⟨["加强对历史文化建筑的保护", "传承优秀历史文化", "促进城乡建设与社会文化协调发展"], none, none⟩
theorem rule_6a7768162515_1 (e : Review) :
    linked check_6a7768162515_1 e = true ↔ e.sameVersion = true ∧ check_6a7768162515_1.goals ≠ [] ∧
      (∀ g ∈ check_6a7768162515_1.goals, e.supported g = true) ∧
      (∀ s, check_6a7768162515_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6a7768162515_1.background = some s → e.identified s = true) :=
  linked_iff check_6a7768162515_1 e
set_option maxRecDepth 4096 in
example : tests check_6a7768162515_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人的合法权益，促进未成年人在品德、智力、体质等方面全面发展
立法目的中相邻的多项目标
-/
def check_8e306630cda0_1 : Rule :=
  ⟨["保护未成年人的身心健康", "保障未成年人的合法权益", "促进未成年人在品德、智力、体质等方面全面发展"], none, none⟩
theorem rule_8e306630cda0_1 (e : Review) :
    linked check_8e306630cda0_1 e = true ↔ e.sameVersion = true ∧ check_8e306630cda0_1.goals ≠ [] ∧
      (∀ g ∈ check_8e306630cda0_1.goals, e.supported g = true) ∧
      (∀ s, check_8e306630cda0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8e306630cda0_1.background = some s → e.identified s = true) :=
  linked_iff check_8e306630cda0_1 e
set_option maxRecDepth 4096 in
example : tests check_8e306630cda0_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第一条（节选）　为保证医疗临床用血的需要和安全，保障献血者和用血者的健康
立法目的中相邻的多项目标
-/
def check_0bad8bc0616e_1 : Rule :=
  ⟨["保证医疗临床用血的需要和安全", "保障献血者和用血者的健康"], none, none⟩
theorem rule_0bad8bc0616e_1 (e : Review) :
    linked check_0bad8bc0616e_1 e = true ↔ e.sameVersion = true ∧ check_0bad8bc0616e_1.goals ≠ [] ∧
      (∀ g ∈ check_0bad8bc0616e_1.goals, e.supported g = true) ∧
      (∀ s, check_0bad8bc0616e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0bad8bc0616e_1.background = some s → e.identified s = true) :=
  linked_iff check_0bad8bc0616e_1 e
set_option maxRecDepth 4096 in
example : tests check_0bad8bc0616e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第一条（节选）　保护公民身心健康，维护公共安全与社会秩序
立法目的中相邻的多项目标
-/
def check_f2c9fc2b78f2_1 : Rule :=
  ⟨["保护公民身心健康", "维护公共安全与社会秩序"], none, none⟩
theorem rule_f2c9fc2b78f2_1 (e : Review) :
    linked check_f2c9fc2b78f2_1 e = true ↔ e.sameVersion = true ∧ check_f2c9fc2b78f2_1.goals ≠ [] ∧
      (∀ g ∈ check_f2c9fc2b78f2_1.goals, e.supported g = true) ∧
      (∀ s, check_f2c9fc2b78f2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f2c9fc2b78f2_1.background = some s → e.identified s = true) :=
  linked_iff check_f2c9fc2b78f2_1 e
set_option maxRecDepth 4096 in
example : tests check_f2c9fc2b78f2_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
