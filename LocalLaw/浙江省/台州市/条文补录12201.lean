import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第一条（节选）　为了深化实施“千万工程”，推动和规范乡村片区组团发展，推进乡村全面振兴，促进共同富裕，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_09e0775738ae_1 : Rule :=
  ⟨["深化实施“千万工程”", "推动和规范乡村片区组团发展", "推进乡村全面振兴", "促进共同富裕"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_09e0775738ae_1 (e : Review) :
    linked check_09e0775738ae_1 e = true ↔ e.sameVersion = true ∧ check_09e0775738ae_1.goals ≠ [] ∧
      (∀ g ∈ check_09e0775738ae_1.goals, e.supported g = true) ∧
      (∀ s, check_09e0775738ae_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_09e0775738ae_1.background = some s → e.identified s = true) :=
  linked_iff check_09e0775738ae_1 e
set_option maxRecDepth 4096 in
example : tests check_09e0775738ae_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第一条（节选）　为了加强海洋塑料废弃物治理，推进“蓝色循环”治理模式，改善海洋生态环境，促进减污降碳、资源循环、共同富裕融合发展，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_938631de3541_1 : Rule :=
  ⟨["加强海洋塑料废弃物治理", "推进“蓝色循环”治理模式", "改善海洋生态环境", "促进减污降碳、资源循环、共同富裕融合发展"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_938631de3541_1 (e : Review) :
    linked check_938631de3541_1 e = true ↔ e.sameVersion = true ∧ check_938631de3541_1.goals ≠ [] ∧
      (∀ g ∈ check_938631de3541_1.goals, e.supported g = true) ∧
      (∀ s, check_938631de3541_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_938631de3541_1.background = some s → e.identified s = true) :=
  linked_iff check_938631de3541_1 e
set_option maxRecDepth 4096 in
example : tests check_938631de3541_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
