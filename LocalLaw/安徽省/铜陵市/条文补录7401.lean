import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第三十三条（节选）　生活垃圾处置单位应当按照分类标准接收生活垃圾，
明列依据与办理记录核对
-/
def check_31ab88d00845_33 : Rule :=
  ⟨"生活垃圾处置单位", .duty, .standard, "按照分类标准", "接收生活垃圾"⟩
theorem rule_31ab88d00845_33 (e : Evidence) :
    review check_31ab88d00845_33 e = .matched ↔ confirmed check_31ab88d00845_33 e :=
  matched_iff check_31ab88d00845_33 e
example : tests check_31ab88d00845_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
