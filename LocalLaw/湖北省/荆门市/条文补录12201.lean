import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第一条（节选）　为了规范和引导文明行为，培育和践行社会主义核心价值观，提升公民文明素养和社会文明程度，推进社会主义精神文明建设，结合本市实际，制定本条例。
制定目的与本地前提核对
-/
def check_9d27e3a0d5f8_1 : Rule :=
  ⟨["规范和引导文明行为", "培育和践行社会主义核心价值观", "提升公民文明素养和社会文明程度", "推进社会主义精神文明建设"], none, some "结合本市实际"⟩
theorem rule_9d27e3a0d5f8_1 (e : Review) :
    linked check_9d27e3a0d5f8_1 e = true ↔ e.sameVersion = true ∧ check_9d27e3a0d5f8_1.goals ≠ [] ∧
      (∀ g ∈ check_9d27e3a0d5f8_1.goals, e.supported g = true) ∧
      (∀ s, check_9d27e3a0d5f8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9d27e3a0d5f8_1.background = some s → e.identified s = true) :=
  linked_iff check_9d27e3a0d5f8_1 e
set_option maxRecDepth 4096 in
example : tests check_9d27e3a0d5f8_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
