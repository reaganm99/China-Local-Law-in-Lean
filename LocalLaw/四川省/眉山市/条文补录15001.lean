import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第十四条（节选）　电动三轮车、四轮车应当按照规定依法进行登记，
明列依据与办理记录核对
-/
def check_35ace803d647_14 : Rule :=
  ⟨"电动三轮车、四轮车", .duty, .rule, "按照规定", "依法进行登记"⟩
theorem rule_35ace803d647_14 (e : Evidence) :
    review check_35ace803d647_14 e = .matched ↔ confirmed check_35ace803d647_14 e :=
  matched_iff check_35ace803d647_14 e
example : tests check_35ace803d647_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
