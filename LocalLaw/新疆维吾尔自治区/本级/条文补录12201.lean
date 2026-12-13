import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第一条（节选）　为了规范和保障自治区民族团结进步模范区创建，创新推进民族团结进步事业，铸牢中华民族共同体意识，根据宪法、《中华人民共和国民族区域自治法》和有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4959a571f2ad_1 : Rule :=
  ⟨["规范和保障自治区民族团结进步模范区创建", "创新推进民族团结进步事业", "铸牢中华民族共同体意识"], some "根据宪法、《中华人民共和国民族区域自治法》和有关法律法规", some "结合自治区实际"⟩
theorem rule_4959a571f2ad_1 (e : Review) :
    linked check_4959a571f2ad_1 e = true ↔ e.sameVersion = true ∧ check_4959a571f2ad_1.goals ≠ [] ∧
      (∀ g ∈ check_4959a571f2ad_1.goals, e.supported g = true) ∧
      (∀ s, check_4959a571f2ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4959a571f2ad_1.background = some s → e.identified s = true) :=
  linked_iff check_4959a571f2ad_1 e
set_option maxRecDepth 4096 in
example : tests check_4959a571f2ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
