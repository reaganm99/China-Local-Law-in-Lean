import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第一条（节选）　预防、控制和扑灭疫病,促进养殖业发展,保护人体健康,维护公共卫生安全
立法目的中相邻的多项目标
-/
def check_971ca9ff90e5_1 : Rule :=
  ⟨["预防、控制和扑灭疫病", "促进养殖业发展", "保护人体健康", "维护公共卫生安全"], none, none⟩
theorem rule_971ca9ff90e5_1 (e : Review) :
    linked check_971ca9ff90e5_1 e = true ↔ e.sameVersion = true ∧ check_971ca9ff90e5_1.goals ≠ [] ∧
      (∀ g ∈ check_971ca9ff90e5_1.goals, e.supported g = true) ∧
      (∀ s, check_971ca9ff90e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_971ca9ff90e5_1.background = some s → e.identified s = true) :=
  linked_iff check_971ca9ff90e5_1 e
set_option maxRecDepth 4096 in
example : tests check_971ca9ff90e5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第一条（节选）　为了健全四川省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权
立法目的中相邻的多项目标
-/
def check_ccd1be703674_1 : Rule :=
  ⟨["健全四川省人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保障和规范其行使职权"], none, none⟩
theorem rule_ccd1be703674_1 (e : Review) :
    linked check_ccd1be703674_1 e = true ↔ e.sameVersion = true ∧ check_ccd1be703674_1.goals ≠ [] ∧
      (∀ g ∈ check_ccd1be703674_1.goals, e.supported g = true) ∧
      (∀ s, check_ccd1be703674_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ccd1be703674_1.background = some s → e.identified s = true) :=
  linked_iff check_ccd1be703674_1 e
set_option maxRecDepth 4096 in
example : tests check_ccd1be703674_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第一条（节选）　为了防止危害植物的危险性病、虫、杂草传播蔓延，保护农业、林业生产安全
立法目的中相邻的多项目标
-/
def check_e3255757ff90_1 : Rule :=
  ⟨["防止危害植物的危险性病、虫、杂草传播蔓延", "保护农业、林业生产安全"], none, none⟩
theorem rule_e3255757ff90_1 (e : Review) :
    linked check_e3255757ff90_1 e = true ↔ e.sameVersion = true ∧ check_e3255757ff90_1.goals ≠ [] ∧
      (∀ g ∈ check_e3255757ff90_1.goals, e.supported g = true) ∧
      (∀ s, check_e3255757ff90_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e3255757ff90_1.background = some s → e.identified s = true) :=
  linked_iff check_e3255757ff90_1 e
set_option maxRecDepth 4096 in
example : tests check_e3255757ff90_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_7458e3c7f8a3_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_7458e3c7f8a3_1 (e : Review) :
    linked check_7458e3c7f8a3_1 e = true ↔ e.sameVersion = true ∧ check_7458e3c7f8a3_1.goals ≠ [] ∧
      (∀ g ∈ check_7458e3c7f8a3_1.goals, e.supported g = true) ∧
      (∀ s, check_7458e3c7f8a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7458e3c7f8a3_1.background = some s → e.identified s = true) :=
  linked_iff check_7458e3c7f8a3_1 e
set_option maxRecDepth 4096 in
example : tests check_7458e3c7f8a3_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第一条（节选）　为了规范和促进纠纷多元化解工作，保障当事人合法权益，提高社会治理能力，维护社会平安和谐与公平正义
立法目的中相邻的多项目标
-/
def check_626c251a338b_1 : Rule :=
  ⟨["规范和促进纠纷多元化解工作", "保障当事人合法权益", "提高社会治理能力", "维护社会平安和谐与公平正义"], none, none⟩
theorem rule_626c251a338b_1 (e : Review) :
    linked check_626c251a338b_1 e = true ↔ e.sameVersion = true ∧ check_626c251a338b_1.goals ≠ [] ∧
      (∀ g ∈ check_626c251a338b_1.goals, e.supported g = true) ∧
      (∀ s, check_626c251a338b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_626c251a338b_1.background = some s → e.identified s = true) :=
  linked_iff check_626c251a338b_1 e
set_option maxRecDepth 4096 in
example : tests check_626c251a338b_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第一条（节选）　为了防治辐射污染，维护环境安全，保障公众健康
立法目的中相邻的多项目标
-/
def check_a693e8884dc3_1 : Rule :=
  ⟨["防治辐射污染", "维护环境安全", "保障公众健康"], none, none⟩
theorem rule_a693e8884dc3_1 (e : Review) :
    linked check_a693e8884dc3_1 e = true ↔ e.sameVersion = true ∧ check_a693e8884dc3_1.goals ≠ [] ∧
      (∀ g ∈ check_a693e8884dc3_1.goals, e.supported g = true) ∧
      (∀ s, check_a693e8884dc3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a693e8884dc3_1.background = some s → e.identified s = true) :=
  linked_iff check_a693e8884dc3_1 e
set_option maxRecDepth 4096 in
example : tests check_a693e8884dc3_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
