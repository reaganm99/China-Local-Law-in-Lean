import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第二十二条（节选）　机动车所有人应当按照规定缴纳公路养路费，
明列依据与办理记录核对
-/
def check_45c91a7b44e6_22 : Rule :=
  ⟨"机动车所有人", .duty, .rule, "按照规定", "缴纳公路养路费"⟩
theorem rule_45c91a7b44e6_22 (e : Evidence) :
    review check_45c91a7b44e6_22 e = .matched ↔ confirmed check_45c91a7b44e6_22 e :=
  matched_iff check_45c91a7b44e6_22 e
example : tests check_45c91a7b44e6_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
