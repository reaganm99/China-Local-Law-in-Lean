import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第一条（节选）　促进养殖业发展，保障公共卫生安全和人体健康
立法目的中相邻的多项目标
-/
def check_6db6170ec30e_1 : Rule :=
  ⟨["促进养殖业发展", "保障公共卫生安全和人体健康"], none, none⟩
theorem rule_6db6170ec30e_1 (e : Review) :
    linked check_6db6170ec30e_1 e = true ↔ e.sameVersion = true ∧ check_6db6170ec30e_1.goals ≠ [] ∧
      (∀ g ∈ check_6db6170ec30e_1.goals, e.supported g = true) ∧
      (∀ s, check_6db6170ec30e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6db6170ec30e_1.background = some s → e.identified s = true) :=
  linked_iff check_6db6170ec30e_1 e
set_option maxRecDepth 4096 in
example : tests check_6db6170ec30e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第一条（节选）　为了保证医疗临床用血需要和安全，推动和规范献血工作
立法目的中相邻的多项目标
-/
def check_0d1e46b165a9_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "推动和规范献血工作"], none, none⟩
theorem rule_0d1e46b165a9_1 (e : Review) :
    linked check_0d1e46b165a9_1 e = true ↔ e.sameVersion = true ∧ check_0d1e46b165a9_1.goals ≠ [] ∧
      (∀ g ∈ check_0d1e46b165a9_1.goals, e.supported g = true) ∧
      (∀ s, check_0d1e46b165a9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0d1e46b165a9_1.background = some s → e.identified s = true) :=
  linked_iff check_0d1e46b165a9_1 e
set_option maxRecDepth 4096 in
example : tests check_0d1e46b165a9_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
