import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第一条（节选）　为了保证市人民代表大会及其常务委员会有效地行使审查和批准本行政区的国民经济和社会发展计划的职权，监督计划的执行，发挥计划对国民经济和社会发展的宏观调控作用，根据宪法、地方组织法及有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_aec289d514b4_1 : Rule :=
  ⟨["保证市人民代表大会及其常务委员会有效地行使审查和批准本行政区的国民经济和社会发展计划的职权", "监督计划的执行", "发挥计划对国民经济和社会发展的宏观调控作用"], some "根据宪法、地方组织法及有关法律、法规", some "结合本市实际"⟩
theorem rule_aec289d514b4_1 (e : Review) :
    linked check_aec289d514b4_1 e = true ↔ e.sameVersion = true ∧ check_aec289d514b4_1.goals ≠ [] ∧
      (∀ g ∈ check_aec289d514b4_1.goals, e.supported g = true) ∧
      (∀ s, check_aec289d514b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aec289d514b4_1.background = some s → e.identified s = true) :=
  linked_iff check_aec289d514b4_1 e
set_option maxRecDepth 4096 in
example : tests check_aec289d514b4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
