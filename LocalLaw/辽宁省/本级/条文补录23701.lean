import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第一条（节选）　为了预防、控制和扑灭动物疫病，促进养殖业发展，保护人体健康，维护公共卫生安全
立法目的中相邻的多项目标
-/
def check_5f807ff1a5ba_1 : Rule :=
  ⟨["预防、控制和扑灭动物疫病", "促进养殖业发展", "保护人体健康", "维护公共卫生安全"], none, none⟩
theorem rule_5f807ff1a5ba_1 (e : Review) :
    linked check_5f807ff1a5ba_1 e = true ↔ e.sameVersion = true ∧ check_5f807ff1a5ba_1.goals ≠ [] ∧
      (∀ g ∈ check_5f807ff1a5ba_1.goals, e.supported g = true) ∧
      (∀ s, check_5f807ff1a5ba_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f807ff1a5ba_1.background = some s → e.identified s = true) :=
  linked_iff check_5f807ff1a5ba_1 e
set_option maxRecDepth 4096 in
example : tests check_5f807ff1a5ba_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第一条（节选）　促进高产优质高效农业的发展，实现农业现代化
立法目的中相邻的多项目标
-/
def check_32defba479e6_1 : Rule :=
  ⟨["促进高产优质高效农业的发展", "实现农业现代化"], none, none⟩
theorem rule_32defba479e6_1 (e : Review) :
    linked check_32defba479e6_1 e = true ↔ e.sameVersion = true ∧ check_32defba479e6_1.goals ≠ [] ∧
      (∀ g ∈ check_32defba479e6_1.goals, e.supported g = true) ∧
      (∀ s, check_32defba479e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_32defba479e6_1.background = some s → e.identified s = true) :=
  linked_iff check_32defba479e6_1 e
set_option maxRecDepth 4096 in
example : tests check_32defba479e6_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第一条（节选）　为保证医疗临床用血需要和安全，保障献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_cb6714bc0a13_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者身体健康"], none, none⟩
theorem rule_cb6714bc0a13_1 (e : Review) :
    linked check_cb6714bc0a13_1 e = true ↔ e.sameVersion = true ∧ check_cb6714bc0a13_1.goals ≠ [] ∧
      (∀ g ∈ check_cb6714bc0a13_1.goals, e.supported g = true) ∧
      (∀ s, check_cb6714bc0a13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cb6714bc0a13_1.background = some s → e.identified s = true) :=
  linked_iff check_cb6714bc0a13_1 e
set_option maxRecDepth 4096 in
example : tests check_cb6714bc0a13_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第一条（节选）　为了有效防治林业有害生物，保护森林资源
立法目的中相邻的多项目标
-/
def check_a57b32c2d1d4_1 : Rule :=
  ⟨["有效防治林业有害生物", "保护森林资源"], none, none⟩
theorem rule_a57b32c2d1d4_1 (e : Review) :
    linked check_a57b32c2d1d4_1 e = true ↔ e.sameVersion = true ∧ check_a57b32c2d1d4_1.goals ≠ [] ∧
      (∀ g ∈ check_a57b32c2d1d4_1.goals, e.supported g = true) ∧
      (∀ s, check_a57b32c2d1d4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a57b32c2d1d4_1.background = some s → e.identified s = true) :=
  linked_iff check_a57b32c2d1d4_1 e
set_option maxRecDepth 4096 in
example : tests check_a57b32c2d1d4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第一条（节选）　保护公民身心健康，维护公共安全与社会秩序
立法目的中相邻的多项目标
-/
def check_cb6b65fc9be5_1 : Rule :=
  ⟨["保护公民身心健康", "维护公共安全与社会秩序"], none, none⟩
theorem rule_cb6b65fc9be5_1 (e : Review) :
    linked check_cb6b65fc9be5_1 e = true ↔ e.sameVersion = true ∧ check_cb6b65fc9be5_1.goals ≠ [] ∧
      (∀ g ∈ check_cb6b65fc9be5_1.goals, e.supported g = true) ∧
      (∀ s, check_cb6b65fc9be5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cb6b65fc9be5_1.background = some s → e.identified s = true) :=
  linked_iff check_cb6b65fc9be5_1 e
set_option maxRecDepth 4096 in
example : tests check_cb6b65fc9be5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
