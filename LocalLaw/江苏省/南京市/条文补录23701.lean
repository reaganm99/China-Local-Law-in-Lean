import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第一条（节选）　为了加强对动物重大疫病免疫活动的管理，预防和控制动物疫病，促进养殖业发展，保护人体健康，维护公共卫生安全
立法目的中相邻的多项目标
-/
def check_7d869faea8dd_1 : Rule :=
  ⟨["加强对动物重大疫病免疫活动的管理", "预防和控制动物疫病", "促进养殖业发展", "保护人体健康", "维护公共卫生安全"], none, none⟩
theorem rule_7d869faea8dd_1 (e : Review) :
    linked check_7d869faea8dd_1 e = true ↔ e.sameVersion = true ∧ check_7d869faea8dd_1.goals ≠ [] ∧
      (∀ g ∈ check_7d869faea8dd_1.goals, e.supported g = true) ∧
      (∀ s, check_7d869faea8dd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7d869faea8dd_1.background = some s → e.identified s = true) :=
  linked_iff check_7d869faea8dd_1 e
set_option maxRecDepth 4096 in
example : tests check_7d869faea8dd_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第一条（节选）　为了保证医疗临床用血的需要和安全，保障献血者和用血者的身体健康
立法目的中相邻的多项目标
-/
def check_64ce80d6b047_1 : Rule :=
  ⟨["保证医疗临床用血的需要和安全", "保障献血者和用血者的身体健康"], none, none⟩
theorem rule_64ce80d6b047_1 (e : Review) :
    linked check_64ce80d6b047_1 e = true ↔ e.sameVersion = true ∧ check_64ce80d6b047_1.goals ≠ [] ∧
      (∀ g ∈ check_64ce80d6b047_1.goals, e.supported g = true) ∧
      (∀ s, check_64ce80d6b047_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_64ce80d6b047_1.background = some s → e.identified s = true) :=
  linked_iff check_64ce80d6b047_1 e
set_option maxRecDepth 4096 in
example : tests check_64ce80d6b047_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
