import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第九条（节选）　自治州、县（市）人民政府应当根据红色资源保护传承的需要，建立专业人才引进机制，
实际情况和需要核对
-/
def check_2f393b72f51d_9 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, .need, "根据红色资源保护传承的需要", "建立专业人才引进机制"⟩
theorem rule_2f393b72f51d_9 (e : Evidence) :
    review check_2f393b72f51d_9 e = .matched ↔ confirmed check_2f393b72f51d_9 e :=
  matched_iff check_2f393b72f51d_9 e
example : tests check_2f393b72f51d_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
