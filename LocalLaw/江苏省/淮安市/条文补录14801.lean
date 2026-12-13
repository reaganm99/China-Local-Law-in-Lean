import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第七条（节选）　在经济技术开发区、产（创）业园区、政府指定集中登记地等集中办公场所内，根据国家和省有关规定开展住所登记，
明列依据与办理记录核对
-/
def check_86e46b5115c1_7 : Rule :=
  ⟨"在经济技术开发区、产（创）业园区、政府指定集中登记地等集中办公场所内，", .record, .rule, "根据国家和省有关规定", "开展住所登记"⟩
theorem rule_86e46b5115c1_7 (e : Evidence) :
    review check_86e46b5115c1_7 e = .matched ↔ confirmed check_86e46b5115c1_7 e :=
  matched_iff check_86e46b5115c1_7 e
example : tests check_86e46b5115c1_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
