import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第一条（节选）　为保障维护社会治安见义勇为人员的合法权益，鼓励公民同违法犯罪行为作斗争，维护社会治安秩序，促进社会稳定和社会主义精神文明建设，根据有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2cb6c1df2582_1 : Rule :=
  ⟨["保障维护社会治安见义勇为人员的合法权益，鼓励公民同违法犯罪行为作斗争，维护社会治安秩序，促进社会稳定和社会主义精神文明建设"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_2cb6c1df2582_1 (e : Review) :
    linked check_2cb6c1df2582_1 e = true ↔ e.sameVersion = true ∧ check_2cb6c1df2582_1.goals ≠ [] ∧
      (∀ g ∈ check_2cb6c1df2582_1.goals, e.supported g = true) ∧
      (∀ s, check_2cb6c1df2582_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2cb6c1df2582_1.background = some s → e.identified s = true) :=
  linked_iff check_2cb6c1df2582_1 e
set_option maxRecDepth 4096 in
example : tests check_2cb6c1df2582_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
