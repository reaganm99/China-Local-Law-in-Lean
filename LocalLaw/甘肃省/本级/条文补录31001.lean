import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第一条（节选）　为了预防土地沙化，治理沙化土地，维护生态安全，促进经济和社会的可持续发展
立法目的中相邻的多项目标
-/
def check_1355fee6d584_1 : Rule :=
  ⟨["预防土地沙化", "治理沙化土地", "维护生态安全", "促进经济和社会的可持续发展"], none, none⟩
theorem rule_1355fee6d584_1 (e : Review) :
    linked check_1355fee6d584_1 e = true ↔ e.sameVersion = true ∧ check_1355fee6d584_1.goals ≠ [] ∧
      (∀ g ∈ check_1355fee6d584_1.goals, e.supported g = true) ∧
      (∀ s, check_1355fee6d584_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1355fee6d584_1.background = some s → e.identified s = true) :=
  linked_iff check_1355fee6d584_1 e
set_option maxRecDepth 4096 in
example : tests check_1355fee6d584_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第一条（节选）　为了防治洪水，防御、减轻洪涝灾害，维护人民的生命和财产安全
立法目的中相邻的多项目标
-/
def check_1f2c3ed51a00_1 : Rule :=
  ⟨["防治洪水", "防御、减轻洪涝灾害", "维护人民的生命和财产安全"], none, none⟩
theorem rule_1f2c3ed51a00_1 (e : Review) :
    linked check_1f2c3ed51a00_1 e = true ↔ e.sameVersion = true ∧ check_1f2c3ed51a00_1.goals ≠ [] ∧
      (∀ g ∈ check_1f2c3ed51a00_1.goals, e.supported g = true) ∧
      (∀ s, check_1f2c3ed51a00_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f2c3ed51a00_1.background = some s → e.identified s = true) :=
  linked_iff check_1f2c3ed51a00_1 e
set_option maxRecDepth 4096 in
example : tests check_1f2c3ed51a00_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
