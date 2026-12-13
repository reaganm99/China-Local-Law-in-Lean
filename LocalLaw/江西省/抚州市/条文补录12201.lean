import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导、促进文明行为,制止不文明行为,提升社会文明程度,推进社会和谐进步,根据宪法和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fa826f46ec5b_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "引导、促进文明行为", "制止不文明行为", "提升社会文明程度", "推进社会和谐进步"], some "根据宪法和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_fa826f46ec5b_1 (e : Review) :
    linked check_fa826f46ec5b_1 e = true ↔ e.sameVersion = true ∧ check_fa826f46ec5b_1.goals ≠ [] ∧
      (∀ g ∈ check_fa826f46ec5b_1.goals, e.supported g = true) ∧
      (∀ s, check_fa826f46ec5b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fa826f46ec5b_1.background = some s → e.identified s = true) :=
  linked_iff check_fa826f46ec5b_1 e
set_option maxRecDepth 4096 in
example : tests check_fa826f46ec5b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
