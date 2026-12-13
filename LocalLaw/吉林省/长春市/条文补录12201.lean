import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第一条（节选）　为了实施《中华人民共和国乡村振兴促进法》《吉林省乡村振兴促进条例》，结合本市实际，制定本条例。
制定目的与本地前提核对
-/
def check_d99aee4c0f45_1 : Rule :=
  ⟨["实施《中华人民共和国乡村振兴促进法》《吉林省乡村振兴促进条例》"], none, some "结合本市实际"⟩
theorem rule_d99aee4c0f45_1 (e : Review) :
    linked check_d99aee4c0f45_1 e = true ↔ e.sameVersion = true ∧ check_d99aee4c0f45_1.goals ≠ [] ∧
      (∀ g ∈ check_d99aee4c0f45_1.goals, e.supported g = true) ∧
      (∀ s, check_d99aee4c0f45_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d99aee4c0f45_1.background = some s → e.identified s = true) :=
  linked_iff check_d99aee4c0f45_1 e
set_option maxRecDepth 4096 in
example : tests check_d99aee4c0f45_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第一条（节选）　为了加强城市房屋安全管理，保障房屋使用安全，维护公共安全和公众利益,根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f9676546c285_1 : Rule :=
  ⟨["加强城市房屋安全管理", "保障房屋使用安全", "维护公共安全和公众利益"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_f9676546c285_1 (e : Review) :
    linked check_f9676546c285_1 e = true ↔ e.sameVersion = true ∧ check_f9676546c285_1.goals ≠ [] ∧
      (∀ g ∈ check_f9676546c285_1.goals, e.supported g = true) ∧
      (∀ s, check_f9676546c285_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9676546c285_1.background = some s → e.identified s = true) :=
  linked_iff check_f9676546c285_1 e
set_option maxRecDepth 4096 in
example : tests check_f9676546c285_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第一条（节选）　为了对永久基本农田实行特殊保护，稳定耕地面积，促进农业生产和国民经济的发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》、国务院《基本农田保护条例》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ed6aa9107147_1 : Rule :=
  ⟨["对永久基本农田实行特殊保护", "稳定耕地面积", "促进农业生产和国民经济的发展"], some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》、国务院《基本农田保护条例》等有关法律法规的规定", some "结合本市实际"⟩
theorem rule_ed6aa9107147_1 (e : Review) :
    linked check_ed6aa9107147_1 e = true ↔ e.sameVersion = true ∧ check_ed6aa9107147_1.goals ≠ [] ∧
      (∀ g ∈ check_ed6aa9107147_1.goals, e.supported g = true) ∧
      (∀ s, check_ed6aa9107147_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ed6aa9107147_1.background = some s → e.identified s = true) :=
  linked_iff check_ed6aa9107147_1 e
set_option maxRecDepth 4096 in
example : tests check_ed6aa9107147_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第一条（节选）　为了促进轨道交通发展,保证轨道交通建设和运营安全,维护轨道交通运营秩序,根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2ed894ca30c5_1 : Rule :=
  ⟨["促进轨道交通发展", "保证轨道交通建设和运营安全", "维护轨道交通运营秩序"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_2ed894ca30c5_1 (e : Review) :
    linked check_2ed894ca30c5_1 e = true ↔ e.sameVersion = true ∧ check_2ed894ca30c5_1.goals ≠ [] ∧
      (∀ g ∈ check_2ed894ca30c5_1.goals, e.supported g = true) ∧
      (∀ s, check_2ed894ca30c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2ed894ca30c5_1.background = some s → e.identified s = true) :=
  linked_iff check_2ed894ca30c5_1 e
set_option maxRecDepth 4096 in
example : tests check_2ed894ca30c5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第一条（节选）　为促进和保障长春高新技术产业开发区（以下简称高新区）的建设与发展，加快推进高新技术产业化进程，为高新区的组织和个人提供良好环境和优质高效服务，规范高新区管理，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4604e8b75234_1 : Rule :=
  ⟨["促进和保障长春高新技术产业开发区（以下简称高新区）的建设与发展", "加快推进高新技术产业化进程", "为高新区的组织和个人提供良好环境和优质高效服务", "规范高新区管理"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_4604e8b75234_1 (e : Review) :
    linked check_4604e8b75234_1 e = true ↔ e.sameVersion = true ∧ check_4604e8b75234_1.goals ≠ [] ∧
      (∀ g ∈ check_4604e8b75234_1.goals, e.supported g = true) ∧
      (∀ s, check_4604e8b75234_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4604e8b75234_1.background = some s → e.identified s = true) :=
  linked_iff check_4604e8b75234_1 e
set_option maxRecDepth 4096 in
example : tests check_4604e8b75234_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
