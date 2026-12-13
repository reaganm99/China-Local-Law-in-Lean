import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第一条（节选）　为了坚持和完善人民代表大会制度，规范和健全省人民代表大会常务委员会的议事程序，保障其依法行使职权
立法目的中相邻的多项目标
-/
def check_52d9ef2a5f71_1 : Rule :=
  ⟨["坚持和完善人民代表大会制度", "规范和健全省人民代表大会常务委员会的议事程序", "保障其依法行使职权"], none, none⟩
theorem rule_52d9ef2a5f71_1 (e : Review) :
    linked check_52d9ef2a5f71_1 e = true ↔ e.sameVersion = true ∧ check_52d9ef2a5f71_1.goals ≠ [] ∧
      (∀ g ∈ check_52d9ef2a5f71_1.goals, e.supported g = true) ∧
      (∀ s, check_52d9ef2a5f71_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_52d9ef2a5f71_1.background = some s → e.identified s = true) :=
  linked_iff check_52d9ef2a5f71_1 e
set_option maxRecDepth 4096 in
example : tests check_52d9ef2a5f71_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第一条（节选）　保护生态环境，保障公众健康
立法目的中相邻的多项目标
-/
def check_66410aa3f088_1 : Rule :=
  ⟨["保护生态环境", "保障公众健康"], none, none⟩
theorem rule_66410aa3f088_1 (e : Review) :
    linked check_66410aa3f088_1 e = true ↔ e.sameVersion = true ∧ check_66410aa3f088_1.goals ≠ [] ∧
      (∀ g ∈ check_66410aa3f088_1.goals, e.supported g = true) ∧
      (∀ s, check_66410aa3f088_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_66410aa3f088_1.background = some s → e.identified s = true) :=
  linked_iff check_66410aa3f088_1 e
set_option maxRecDepth 4096 in
example : tests check_66410aa3f088_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第一条（节选）　为了预防和治理林业有害生物，保护森林资源
立法目的中相邻的多项目标
-/
def check_c71534bd0c83_1 : Rule :=
  ⟨["预防和治理林业有害生物", "保护森林资源"], none, none⟩
theorem rule_c71534bd0c83_1 (e : Review) :
    linked check_c71534bd0c83_1 e = true ↔ e.sameVersion = true ∧ check_c71534bd0c83_1.goals ≠ [] ∧
      (∀ g ∈ check_c71534bd0c83_1.goals, e.supported g = true) ∧
      (∀ s, check_c71534bd0c83_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c71534bd0c83_1.background = some s → e.identified s = true) :=
  linked_iff check_c71534bd0c83_1 e
set_option maxRecDepth 4096 in
example : tests check_c71534bd0c83_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第一条（节选）　加强畜禽屠宰管理，保证畜禽产品质量安全，保障人民身体健康
立法目的中相邻的多项目标
-/
def check_68a00af2e0b4_1 : Rule :=
  ⟨["加强畜禽屠宰管理", "保证畜禽产品质量安全", "保障人民身体健康"], none, none⟩
theorem rule_68a00af2e0b4_1 (e : Review) :
    linked check_68a00af2e0b4_1 e = true ↔ e.sameVersion = true ∧ check_68a00af2e0b4_1.goals ≠ [] ∧
      (∀ g ∈ check_68a00af2e0b4_1.goals, e.supported g = true) ∧
      (∀ s, check_68a00af2e0b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_68a00af2e0b4_1.background = some s → e.identified s = true) :=
  linked_iff check_68a00af2e0b4_1 e
set_option maxRecDepth 4096 in
example : tests check_68a00af2e0b4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第一条（节选）　为了预防、控制艾滋病的发生与流行，保障人体健康和公共卫生
立法目的中相邻的多项目标
-/
def check_cd25b39cb4e5_1 : Rule :=
  ⟨["预防、控制艾滋病的发生与流行", "保障人体健康和公共卫生"], none, none⟩
theorem rule_cd25b39cb4e5_1 (e : Review) :
    linked check_cd25b39cb4e5_1 e = true ↔ e.sameVersion = true ∧ check_cd25b39cb4e5_1.goals ≠ [] ∧
      (∀ g ∈ check_cd25b39cb4e5_1.goals, e.supported g = true) ∧
      (∀ s, check_cd25b39cb4e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cd25b39cb4e5_1.background = some s → e.identified s = true) :=
  linked_iff check_cd25b39cb4e5_1 e
set_option maxRecDepth 4096 in
example : tests check_cd25b39cb4e5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
