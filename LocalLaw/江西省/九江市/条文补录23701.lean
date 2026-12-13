import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第一条（节选）　为了加强城市市容管理，建设整洁、优美、生态、文明的城市环境
立法目的中相邻的多项目标
-/
def check_61f000019b6e_1 : Rule :=
  ⟨["加强城市市容管理", "建设整洁、优美、生态、文明的城市环境"], none, none⟩
theorem rule_61f000019b6e_1 (e : Review) :
    linked check_61f000019b6e_1 e = true ↔ e.sameVersion = true ∧ check_61f000019b6e_1.goals ≠ [] ∧
      (∀ g ∈ check_61f000019b6e_1.goals, e.supported g = true) ∧
      (∀ s, check_61f000019b6e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_61f000019b6e_1.background = some s → e.identified s = true) :=
  linked_iff check_61f000019b6e_1 e
set_option maxRecDepth 4096 in
example : tests check_61f000019b6e_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
