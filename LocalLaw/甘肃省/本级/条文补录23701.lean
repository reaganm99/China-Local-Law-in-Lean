import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_d2738782f38e_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_d2738782f38e_1 (e : Review) :
    linked check_d2738782f38e_1 e = true ↔ e.sameVersion = true ∧ check_d2738782f38e_1.goals ≠ [] ∧
      (∀ g ∈ check_d2738782f38e_1.goals, e.supported g = true) ∧
      (∀ s, check_d2738782f38e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d2738782f38e_1.background = some s → e.identified s = true) :=
  linked_iff check_d2738782f38e_1 e
set_option maxRecDepth 4096 in
example : tests check_d2738782f38e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《甘肃省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657e100c860ccc
原文节选
第一条（节选）　为了有效防治林业有害生物，保护森林资源，维护生态安全
立法目的中相邻的多项目标
-/
def check_633c78c6f876_1 : Rule :=
  ⟨["有效防治林业有害生物", "保护森林资源", "维护生态安全"], none, none⟩
theorem rule_633c78c6f876_1 (e : Review) :
    linked check_633c78c6f876_1 e = true ↔ e.sameVersion = true ∧ check_633c78c6f876_1.goals ≠ [] ∧
      (∀ g ∈ check_633c78c6f876_1.goals, e.supported g = true) ∧
      (∀ s, check_633c78c6f876_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_633c78c6f876_1.background = some s → e.identified s = true) :=
  linked_iff check_633c78c6f876_1 e
set_option maxRecDepth 4096 in
example : tests check_633c78c6f876_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第一条（节选）　为了保证生活饮用水卫生安全，保障人体健康
立法目的中相邻的多项目标
-/
def check_793aa82f8cb6_1 : Rule :=
  ⟨["保证生活饮用水卫生安全", "保障人体健康"], none, none⟩
theorem rule_793aa82f8cb6_1 (e : Review) :
    linked check_793aa82f8cb6_1 e = true ↔ e.sameVersion = true ∧ check_793aa82f8cb6_1.goals ≠ [] ∧
      (∀ g ∈ check_793aa82f8cb6_1.goals, e.supported g = true) ∧
      (∀ s, check_793aa82f8cb6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_793aa82f8cb6_1.background = some s → e.identified s = true) :=
  linked_iff check_793aa82f8cb6_1 e
set_option maxRecDepth 4096 in
example : tests check_793aa82f8cb6_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_1856cfe5cbc9_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_1856cfe5cbc9_1 (e : Review) :
    linked check_1856cfe5cbc9_1 e = true ↔ e.sameVersion = true ∧ check_1856cfe5cbc9_1.goals ≠ [] ∧
      (∀ g ∈ check_1856cfe5cbc9_1.goals, e.supported g = true) ∧
      (∀ s, check_1856cfe5cbc9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1856cfe5cbc9_1.background = some s → e.identified s = true) :=
  linked_iff check_1856cfe5cbc9_1 e
set_option maxRecDepth 4096 in
example : tests check_1856cfe5cbc9_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《甘肃省鼠疫预防和控制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d877970c9
原文节选
第一条（节选）　为了有效预防和控制鼠疫的发生与流行，保障人民群众身体健康与生命安全
立法目的中相邻的多项目标
-/
def check_56fc0a052800_1 : Rule :=
  ⟨["有效预防和控制鼠疫的发生与流行", "保障人民群众身体健康与生命安全"], none, none⟩
theorem rule_56fc0a052800_1 (e : Review) :
    linked check_56fc0a052800_1 e = true ↔ e.sameVersion = true ∧ check_56fc0a052800_1.goals ≠ [] ∧
      (∀ g ∈ check_56fc0a052800_1.goals, e.supported g = true) ∧
      (∀ s, check_56fc0a052800_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_56fc0a052800_1.background = some s → e.identified s = true) :=
  linked_iff check_56fc0a052800_1 e
set_option maxRecDepth 4096 in
example : tests check_56fc0a052800_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
