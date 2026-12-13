import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第一条（节选）　为了保护、建设和合理利用草原，改善生态环境，发展现代畜牧业，促进草原的可持续利用和生态、经济、社会可持续发展
立法目的中相邻的多项目标
-/
def check_d4116681597b_1 : Rule :=
  ⟨["保护、建设和合理利用草原", "改善生态环境", "发展现代畜牧业", "促进草原的可持续利用和生态、经济、社会可持续发展"], none, none⟩
theorem rule_d4116681597b_1 (e : Review) :
    linked check_d4116681597b_1 e = true ↔ e.sameVersion = true ∧ check_d4116681597b_1.goals ≠ [] ∧
      (∀ g ∈ check_d4116681597b_1.goals, e.supported g = true) ∧
      (∀ s, check_d4116681597b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4116681597b_1.background = some s → e.identified s = true) :=
  linked_iff check_d4116681597b_1 e
set_option maxRecDepth 4096 in
example : tests check_d4116681597b_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
