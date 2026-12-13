import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第一条（节选）　为了全面、客观、系统地记载区域地情，科学、合理地开发利用地方史志资源，服务经济建设和社会发展，根据国务院《地方志工作条例》和《山东省地方史志工作条例》，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8b1025dee55c_1 : Rule :=
  ⟨["全面、客观、系统地记载区域地情", "科学、合理地开发利用地方史志资源", "服务经济建设和社会发展"], some "根据国务院《地方志工作条例》和《山东省地方史志工作条例》", some "结合本市实际"⟩
theorem rule_8b1025dee55c_1 (e : Review) :
    linked check_8b1025dee55c_1 e = true ↔ e.sameVersion = true ∧ check_8b1025dee55c_1.goals ≠ [] ∧
      (∀ g ∈ check_8b1025dee55c_1.goals, e.supported g = true) ∧
      (∀ s, check_8b1025dee55c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b1025dee55c_1.background = some s → e.identified s = true) :=
  linked_iff check_8b1025dee55c_1 e
set_option maxRecDepth 4096 in
example : tests check_8b1025dee55c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
