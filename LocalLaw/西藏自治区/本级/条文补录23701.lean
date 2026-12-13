import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_9996afb87eda_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_9996afb87eda_1 (e : Review) :
    linked check_9996afb87eda_1 e = true ↔ e.sameVersion = true ∧ check_9996afb87eda_1.goals ≠ [] ∧
      (∀ g ∈ check_9996afb87eda_1.goals, e.supported g = true) ∧
      (∀ s, check_9996afb87eda_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9996afb87eda_1.background = some s → e.identified s = true) :=
  linked_iff check_9996afb87eda_1 e
set_option maxRecDepth 4096 in
example : tests check_9996afb87eda_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第一条（节选）　为了保证医疗临床用血需要和安全，保障无偿献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_942944ab0fa6_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障无偿献血者和用血者身体健康"], none, none⟩
theorem rule_942944ab0fa6_1 (e : Review) :
    linked check_942944ab0fa6_1 e = true ↔ e.sameVersion = true ∧ check_942944ab0fa6_1.goals ≠ [] ∧
      (∀ g ∈ check_942944ab0fa6_1.goals, e.supported g = true) ∧
      (∀ s, check_942944ab0fa6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_942944ab0fa6_1.background = some s → e.identified s = true) :=
  linked_iff check_942944ab0fa6_1 e
set_option maxRecDepth 4096 in
example : tests check_942944ab0fa6_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
