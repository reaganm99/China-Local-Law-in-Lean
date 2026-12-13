import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第一条（节选）　预防、控制、净化、消灭动物疫病，促进养殖业发展
立法目的中相邻的多项目标
-/
def check_3a8f10ad27ae_1 : Rule :=
  ⟨["预防、控制、净化、消灭动物疫病", "促进养殖业发展"], none, none⟩
theorem rule_3a8f10ad27ae_1 (e : Review) :
    linked check_3a8f10ad27ae_1 e = true ↔ e.sameVersion = true ∧ check_3a8f10ad27ae_1.goals ≠ [] ∧
      (∀ g ∈ check_3a8f10ad27ae_1.goals, e.supported g = true) ∧
      (∀ s, check_3a8f10ad27ae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3a8f10ad27ae_1.background = some s → e.identified s = true) :=
  linked_iff check_3a8f10ad27ae_1 e
set_option maxRecDepth 4096 in
example : tests check_3a8f10ad27ae_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《山西省禁止公共场所随地吐痰的规定》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4
原文节选
第一条（节选）　提高公民公共卫生意识和文明素养，营造健康卫生的公共环境，保障公民身体健康
立法目的中相邻的多项目标
-/
def check_9e62fb888857_1 : Rule :=
  ⟨["提高公民公共卫生意识和文明素养", "营造健康卫生的公共环境", "保障公民身体健康"], none, none⟩
theorem rule_9e62fb888857_1 (e : Review) :
    linked check_9e62fb888857_1 e = true ↔ e.sameVersion = true ∧ check_9e62fb888857_1.goals ≠ [] ∧
      (∀ g ∈ check_9e62fb888857_1.goals, e.supported g = true) ∧
      (∀ s, check_9e62fb888857_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9e62fb888857_1.background = some s → e.identified s = true) :=
  linked_iff check_9e62fb888857_1 e
set_option maxRecDepth 4096 in
example : tests check_9e62fb888857_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_71629d58bdc4_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_71629d58bdc4_1 (e : Review) :
    linked check_71629d58bdc4_1 e = true ↔ e.sameVersion = true ∧ check_71629d58bdc4_1.goals ≠ [] ∧
      (∀ g ∈ check_71629d58bdc4_1.goals, e.supported g = true) ∧
      (∀ s, check_71629d58bdc4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_71629d58bdc4_1.background = some s → e.identified s = true) :=
  linked_iff check_71629d58bdc4_1 e
set_option maxRecDepth 4096 in
example : tests check_71629d58bdc4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
