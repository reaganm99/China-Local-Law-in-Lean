import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第一条（节选）　为了传承弘扬、创新发展“晋江经验”，加强社会信用体系建设，提高诚信意识和社会信用水平，持续优化营商环境，促进经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c3f7e276aea0_1 : Rule :=
  ⟨["传承弘扬、创新发展“晋江经验”", "加强社会信用体系建设", "提高诚信意识和社会信用水平", "持续优化营商环境", "促进经济社会高质量发展"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_c3f7e276aea0_1 (e : Review) :
    linked check_c3f7e276aea0_1 e = true ↔ e.sameVersion = true ∧ check_c3f7e276aea0_1.goals ≠ [] ∧
      (∀ g ∈ check_c3f7e276aea0_1.goals, e.supported g = true) ∧
      (∀ s, check_c3f7e276aea0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c3f7e276aea0_1.background = some s → e.identified s = true) :=
  linked_iff check_c3f7e276aea0_1 e
set_option maxRecDepth 4096 in
example : tests check_c3f7e276aea0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
