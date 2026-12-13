import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《辽阳市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9
原文节选
第六条（节选）　依照法律、行政法规和章程的规定，制定行业经营规范和服务标准，
明列依据与办理记录核对
-/
def check_a1555adecda5_6 : Rule :=
  ⟨"", .record, .rule, "依照法律、行政法规和章程的规定", "制定行业经营规范和服务标准"⟩
theorem rule_a1555adecda5_6 (e : Evidence) :
    review check_a1555adecda5_6 e = .matched ↔ confirmed check_a1555adecda5_6 e :=
  matched_iff check_a1555adecda5_6 e
example : tests check_a1555adecda5_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
