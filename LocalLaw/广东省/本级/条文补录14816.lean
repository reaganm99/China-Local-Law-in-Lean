import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第一条（节选）　为了规范商事登记活动，推进商事登记便利化，保护商事主体的合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9722add26f57_1 : Rule :=
  ⟨["规范商事登记活动", "推进商事登记便利化", "保护商事主体的合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_9722add26f57_1 (e : Review) :
    linked check_9722add26f57_1 e = true ↔ e.sameVersion = true ∧ check_9722add26f57_1.goals ≠ [] ∧
      (∀ g ∈ check_9722add26f57_1.goals, e.supported g = true) ∧
      (∀ s, check_9722add26f57_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9722add26f57_1.background = some s → e.identified s = true) :=
  linked_iff check_9722add26f57_1 e
set_option maxRecDepth 4096 in
example : tests check_9722add26f57_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第一条（节选）　为了规范社会信用管理，保障自然人、法人和非法人组织等信用主体合法权益，促进社会信用体系建设，营造诚实守信的社会环境，优化营商环境，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f33edbcd2fa9_1 : Rule :=
  ⟨["规范社会信用管理", "保障自然人、法人和非法人组织等信用主体合法权益", "促进社会信用体系建设", "营造诚实守信的社会环境", "优化营商环境"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_f33edbcd2fa9_1 (e : Review) :
    linked check_f33edbcd2fa9_1 e = true ↔ e.sameVersion = true ∧ check_f33edbcd2fa9_1.goals ≠ [] ∧
      (∀ g ∈ check_f33edbcd2fa9_1.goals, e.supported g = true) ∧
      (∀ s, check_f33edbcd2fa9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f33edbcd2fa9_1.background = some s → e.identified s = true) :=
  linked_iff check_f33edbcd2fa9_1 e
set_option maxRecDepth 4096 in
example : tests check_f33edbcd2fa9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
