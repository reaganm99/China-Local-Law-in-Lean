import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《福建省企业事业单位保卫工作责任条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
原文节选
第一条（节选）　维护单位治安秩序，保障单位工作和生产的顺利进行
立法目的中相邻的多项目标
-/
def check_cb1dedc137d1_1 : Rule :=
  ⟨["维护单位治安秩序", "保障单位工作和生产的顺利进行"], none, none⟩
theorem rule_cb1dedc137d1_1 (e : Review) :
    linked check_cb1dedc137d1_1 e = true ↔ e.sameVersion = true ∧ check_cb1dedc137d1_1.goals ≠ [] ∧
      (∀ g ∈ check_cb1dedc137d1_1.goals, e.supported g = true) ∧
      (∀ s, check_cb1dedc137d1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cb1dedc137d1_1.background = some s → e.identified s = true) :=
  linked_iff check_cb1dedc137d1_1 e
set_option maxRecDepth 4096 in
example : tests check_cb1dedc137d1_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第一条（节选）　为了加强拥军优属工作，巩固发展军政军民团结
立法目的中相邻的多项目标
-/
def check_e28281b09d7b_1 : Rule :=
  ⟨["加强拥军优属工作", "巩固发展军政军民团结"], none, none⟩
theorem rule_e28281b09d7b_1 (e : Review) :
    linked check_e28281b09d7b_1 e = true ↔ e.sameVersion = true ∧ check_e28281b09d7b_1.goals ≠ [] ∧
      (∀ g ∈ check_e28281b09d7b_1.goals, e.supported g = true) ∧
      (∀ s, check_e28281b09d7b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e28281b09d7b_1.background = some s → e.identified s = true) :=
  linked_iff check_e28281b09d7b_1 e
set_option maxRecDepth 4096 in
example : tests check_e28281b09d7b_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第一条（节选）　为了有效防治林业有害生物，保护森林资源，维护生态安全，促进生态文明建设
立法目的中相邻的多项目标
-/
def check_cdf282c000bd_1 : Rule :=
  ⟨["有效防治林业有害生物", "保护森林资源", "维护生态安全", "促进生态文明建设"], none, none⟩
theorem rule_cdf282c000bd_1 (e : Review) :
    linked check_cdf282c000bd_1 e = true ↔ e.sameVersion = true ∧ check_cdf282c000bd_1.goals ≠ [] ∧
      (∀ g ∈ check_cdf282c000bd_1.goals, e.supported g = true) ∧
      (∀ s, check_cdf282c000bd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cdf282c000bd_1.background = some s → e.identified s = true) :=
  linked_iff check_cdf282c000bd_1 e
set_option maxRecDepth 4096 in
example : tests check_cdf282c000bd_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第一条（节选）　为了加强对武夷山国家公园的保护，保持自然生态系统的原真性和完整性，维护生物多样性和生态安全，保护传承世界文化和自然遗产，促进人与自然和谐共生
立法目的中相邻的多项目标
-/
def check_3111ea86d4ef_1 : Rule :=
  ⟨["加强对武夷山国家公园的保护", "保持自然生态系统的原真性和完整性", "维护生物多样性和生态安全", "保护传承世界文化和自然遗产", "促进人与自然和谐共生"], none, none⟩
theorem rule_3111ea86d4ef_1 (e : Review) :
    linked check_3111ea86d4ef_1 e = true ↔ e.sameVersion = true ∧ check_3111ea86d4ef_1.goals ≠ [] ∧
      (∀ g ∈ check_3111ea86d4ef_1.goals, e.supported g = true) ∧
      (∀ s, check_3111ea86d4ef_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3111ea86d4ef_1.background = some s → e.identified s = true) :=
  linked_iff check_3111ea86d4ef_1 e
set_option maxRecDepth 4096 in
example : tests check_3111ea86d4ef_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第一条（节选）　为了加强牲畜屠宰管理，保证牲畜产品质量安全，保障人民身体健康
立法目的中相邻的多项目标
-/
def check_f61940fa982d_1 : Rule :=
  ⟨["加强牲畜屠宰管理", "保证牲畜产品质量安全", "保障人民身体健康"], none, none⟩
theorem rule_f61940fa982d_1 (e : Review) :
    linked check_f61940fa982d_1 e = true ↔ e.sameVersion = true ∧ check_f61940fa982d_1.goals ≠ [] ∧
      (∀ g ∈ check_f61940fa982d_1.goals, e.supported g = true) ∧
      (∀ s, check_f61940fa982d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f61940fa982d_1.background = some s → e.identified s = true) :=
  linked_iff check_f61940fa982d_1 e
set_option maxRecDepth 4096 in
example : tests check_f61940fa982d_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第一条（节选）　为了保证医疗临床用血需要和安全，保障献血者和用血者的身体健康
立法目的中相邻的多项目标
-/
def check_87af5dab2e76_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者的身体健康"], none, none⟩
theorem rule_87af5dab2e76_1 (e : Review) :
    linked check_87af5dab2e76_1 e = true ↔ e.sameVersion = true ∧ check_87af5dab2e76_1.goals ≠ [] ∧
      (∀ g ∈ check_87af5dab2e76_1.goals, e.supported g = true) ∧
      (∀ s, check_87af5dab2e76_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_87af5dab2e76_1.background = some s → e.identified s = true) :=
  linked_iff check_87af5dab2e76_1 e
set_option maxRecDepth 4096 in
example : tests check_87af5dab2e76_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_573f0acfc483_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_573f0acfc483_1 (e : Review) :
    linked check_573f0acfc483_1 e = true ↔ e.sameVersion = true ∧ check_573f0acfc483_1.goals ≠ [] ∧
      (∀ g ∈ check_573f0acfc483_1.goals, e.supported g = true) ∧
      (∀ s, check_573f0acfc483_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_573f0acfc483_1.background = some s → e.identified s = true) :=
  linked_iff check_573f0acfc483_1 e
set_option maxRecDepth 4096 in
example : tests check_573f0acfc483_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
