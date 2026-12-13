import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第一条（节选）　为了发展气象事业，防御和减轻气象灾害，合理开发利用和保护气候资源
立法目的中相邻的多项目标
-/
def check_39ea35ecfdcb_1 : Rule :=
  ⟨["发展气象事业", "防御和减轻气象灾害", "合理开发利用和保护气候资源"], none, none⟩
theorem rule_39ea35ecfdcb_1 (e : Review) :
    linked check_39ea35ecfdcb_1 e = true ↔ e.sameVersion = true ∧ check_39ea35ecfdcb_1.goals ≠ [] ∧
      (∀ g ∈ check_39ea35ecfdcb_1.goals, e.supported g = true) ∧
      (∀ s, check_39ea35ecfdcb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_39ea35ecfdcb_1.background = some s → e.identified s = true) :=
  linked_iff check_39ea35ecfdcb_1 e
set_option maxRecDepth 4096 in
example : tests check_39ea35ecfdcb_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第一条（节选）　为了加强无规定动物疫病区的建设和管理，有效预防、控制、净化和消灭动物疫病，促进畜牧业发展，保障公共卫生安全和人体健康
立法目的中相邻的多项目标
-/
def check_3a76c6a7c110_1 : Rule :=
  ⟨["加强无规定动物疫病区的建设和管理", "有效预防、控制、净化和消灭动物疫病", "促进畜牧业发展", "保障公共卫生安全和人体健康"], none, none⟩
theorem rule_3a76c6a7c110_1 (e : Review) :
    linked check_3a76c6a7c110_1 e = true ↔ e.sameVersion = true ∧ check_3a76c6a7c110_1.goals ≠ [] ∧
      (∀ g ∈ check_3a76c6a7c110_1.goals, e.supported g = true) ∧
      (∀ s, check_3a76c6a7c110_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a76c6a7c110_1.background = some s → e.identified s = true) :=
  linked_iff check_3a76c6a7c110_1 e
set_option maxRecDepth 4096 in
example : tests check_3a76c6a7c110_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第一条（节选）　为了加强对珊瑚礁和砗磲资源的保护，促进海洋生态环境的改善
立法目的中相邻的多项目标
-/
def check_d6b24cae87af_1 : Rule :=
  ⟨["加强对珊瑚礁和砗磲资源的保护", "促进海洋生态环境的改善"], none, none⟩
theorem rule_d6b24cae87af_1 (e : Review) :
    linked check_d6b24cae87af_1 e = true ↔ e.sameVersion = true ∧ check_d6b24cae87af_1.goals ≠ [] ∧
      (∀ g ∈ check_d6b24cae87af_1.goals, e.supported g = true) ∧
      (∀ s, check_d6b24cae87af_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d6b24cae87af_1.background = some s → e.identified s = true) :=
  linked_iff check_d6b24cae87af_1 e
set_option maxRecDepth 4096 in
example : tests check_d6b24cae87af_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
