import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第一条（节选）　弘扬革命精神，培育和践行社会主义核心价值观
立法目的中相邻的多项目标
-/
def check_cf7f1cc76ff7_1 : Rule :=
  ⟨["弘扬革命精神", "培育和践行社会主义核心价值观"], none, none⟩
theorem rule_cf7f1cc76ff7_1 (e : Review) :
    linked check_cf7f1cc76ff7_1 e = true ↔ e.sameVersion = true ∧ check_cf7f1cc76ff7_1.goals ≠ [] ∧
      (∀ g ∈ check_cf7f1cc76ff7_1.goals, e.supported g = true) ∧
      (∀ s, check_cf7f1cc76ff7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cf7f1cc76ff7_1.background = some s → e.identified s = true) :=
  linked_iff check_cf7f1cc76ff7_1 e
set_option maxRecDepth 4096 in
example : tests check_cf7f1cc76ff7_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《荆州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
原文节选
第一条（节选）　为了规范电动自行车管理，维护道路交通秩序，预防和减少交通、火灾等安全事故，保护公民生命财产安全
立法目的中相邻的多项目标
-/
def check_158a42322335_1 : Rule :=
  ⟨["规范电动自行车管理", "维护道路交通秩序", "预防和减少交通、火灾等安全事故", "保护公民生命财产安全"], none, none⟩
theorem rule_158a42322335_1 (e : Review) :
    linked check_158a42322335_1 e = true ↔ e.sameVersion = true ∧ check_158a42322335_1.goals ≠ [] ∧
      (∀ g ∈ check_158a42322335_1.goals, e.supported g = true) ∧
      (∀ s, check_158a42322335_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_158a42322335_1.background = some s → e.identified s = true) :=
  linked_iff check_158a42322335_1 e
set_option maxRecDepth 4096 in
example : tests check_158a42322335_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
