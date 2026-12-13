import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广西壮族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff1fb1c7c3d4f
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_3e6731c08208_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_3e6731c08208_1 (e : Review) :
    linked check_3e6731c08208_1 e = true ↔ e.sameVersion = true ∧ check_3e6731c08208_1.goals ≠ [] ∧
      (∀ g ∈ check_3e6731c08208_1.goals, e.supported g = true) ∧
      (∀ s, check_3e6731c08208_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3e6731c08208_1.background = some s → e.identified s = true) :=
  linked_iff check_3e6731c08208_1 e
set_option maxRecDepth 4096 in
example : tests check_3e6731c08208_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区柑橘黄龙病防控规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01cdf42a06a6
原文节选
第一条（节选）　保障柑橘产业安全，促进柑橘产业可持续发展
立法目的中相邻的多项目标
-/
def check_869e5ca53212_1 : Rule :=
  ⟨["保障柑橘产业安全", "促进柑橘产业可持续发展"], none, none⟩
theorem rule_869e5ca53212_1 (e : Review) :
    linked check_869e5ca53212_1 e = true ↔ e.sameVersion = true ∧ check_869e5ca53212_1.goals ≠ [] ∧
      (∀ g ∈ check_869e5ca53212_1.goals, e.supported g = true) ∧
      (∀ s, check_869e5ca53212_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_869e5ca53212_1.background = some s → e.identified s = true) :=
  linked_iff check_869e5ca53212_1 e
set_option maxRecDepth 4096 in
example : tests check_869e5ca53212_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第一条（节选）　为保证医疗临床用血需要和安全，保障献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_7bc53df7de51_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者身体健康"], none, none⟩
theorem rule_7bc53df7de51_1 (e : Review) :
    linked check_7bc53df7de51_1 e = true ↔ e.sameVersion = true ∧ check_7bc53df7de51_1.goals ≠ [] ∧
      (∀ g ∈ check_7bc53df7de51_1.goals, e.supported g = true) ∧
      (∀ s, check_7bc53df7de51_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7bc53df7de51_1.background = some s → e.identified s = true) :=
  linked_iff check_7bc53df7de51_1 e
set_option maxRecDepth 4096 in
example : tests check_7bc53df7de51_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_fc4f32a08667_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_fc4f32a08667_1 (e : Review) :
    linked check_fc4f32a08667_1 e = true ↔ e.sameVersion = true ∧ check_fc4f32a08667_1.goals ≠ [] ∧
      (∀ g ∈ check_fc4f32a08667_1.goals, e.supported g = true) ∧
      (∀ s, check_fc4f32a08667_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc4f32a08667_1.background = some s → e.identified s = true) :=
  linked_iff check_fc4f32a08667_1 e
set_option maxRecDepth 4096 in
example : tests check_fc4f32a08667_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第一条（节选）　为了预防、控制艾滋病的发生与流行，保障人体健康和公共卫生安全
立法目的中相邻的多项目标
-/
def check_6bd0c9510954_1 : Rule :=
  ⟨["预防、控制艾滋病的发生与流行", "保障人体健康和公共卫生安全"], none, none⟩
theorem rule_6bd0c9510954_1 (e : Review) :
    linked check_6bd0c9510954_1 e = true ↔ e.sameVersion = true ∧ check_6bd0c9510954_1.goals ≠ [] ∧
      (∀ g ∈ check_6bd0c9510954_1.goals, e.supported g = true) ∧
      (∀ s, check_6bd0c9510954_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6bd0c9510954_1.background = some s → e.identified s = true) :=
  linked_iff check_6bd0c9510954_1 e
set_option maxRecDepth 4096 in
example : tests check_6bd0c9510954_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
