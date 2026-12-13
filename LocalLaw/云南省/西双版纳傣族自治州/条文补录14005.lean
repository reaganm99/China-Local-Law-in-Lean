import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西双版纳傣族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064
原文节选
第一条（节选）　为了全面实施乡村振兴战略，改善乡村人居环境，建设生态美丽文明宜居乡村，推进世界旅游名城建设，根据有关法律、法规，结合西双版纳傣族自治州（以下简称自治州）实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7444f6a4f3d9_1 : Rule :=
  ⟨["全面实施乡村振兴战略", "改善乡村人居环境", "建设生态美丽文明宜居乡村", "推进世界旅游名城建设"], some "根据有关法律、法规", some "结合西双版纳傣族自治州（以下简称自治州）实际"⟩
theorem rule_7444f6a4f3d9_1 (e : Review) :
    linked check_7444f6a4f3d9_1 e = true ↔ e.sameVersion = true ∧ check_7444f6a4f3d9_1.goals ≠ [] ∧
      (∀ g ∈ check_7444f6a4f3d9_1.goals, e.supported g = true) ∧
      (∀ s, check_7444f6a4f3d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7444f6a4f3d9_1.background = some s → e.identified s = true) :=
  linked_iff check_7444f6a4f3d9_1 e
set_option maxRecDepth 4096 in
example : tests check_7444f6a4f3d9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
