import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《衡水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056dc87d0ea1
原文节选
第一条（节选）　保障公民健康和人身安全，维护社会公共秩序和市容环境卫生
立法目的中相邻的多项目标
-/
def check_12861f829f4b_1 : Rule :=
  ⟨["保障公民健康和人身安全", "维护社会公共秩序和市容环境卫生"], none, none⟩
theorem rule_12861f829f4b_1 (e : Review) :
    linked check_12861f829f4b_1 e = true ↔ e.sameVersion = true ∧ check_12861f829f4b_1.goals ≠ [] ∧
      (∀ g ∈ check_12861f829f4b_1.goals, e.supported g = true) ∧
      (∀ s, check_12861f829f4b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_12861f829f4b_1.background = some s → e.identified s = true) :=
  linked_iff check_12861f829f4b_1 e
set_option maxRecDepth 4096 in
example : tests check_12861f829f4b_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第一条（节选）　为了加强对文物的保护，传承优秀历史文化遗产
立法目的中相邻的多项目标
-/
def check_ccd1e62d2979_1 : Rule :=
  ⟨["加强对文物的保护", "传承优秀历史文化遗产"], none, none⟩
theorem rule_ccd1e62d2979_1 (e : Review) :
    linked check_ccd1e62d2979_1 e = true ↔ e.sameVersion = true ∧ check_ccd1e62d2979_1.goals ≠ [] ∧
      (∀ g ∈ check_ccd1e62d2979_1.goals, e.supported g = true) ∧
      (∀ s, check_ccd1e62d2979_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ccd1e62d2979_1.background = some s → e.identified s = true) :=
  linked_iff check_ccd1e62d2979_1 e
set_option maxRecDepth 4096 in
example : tests check_ccd1e62d2979_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
