import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第七条（节选）　勘察单位应当按照法律法规和工程建设强制性标准开展勘察工作，
明列依据与办理记录核对
-/
def check_8dc7d9afe504_7 : Rule :=
  ⟨"勘察单位", .duty, .standard, "按照法律法规和工程建设强制性标准", "开展勘察工作"⟩
theorem rule_8dc7d9afe504_7 (e : Evidence) :
    review check_8dc7d9afe504_7 e = .matched ↔ confirmed check_8dc7d9afe504_7 e :=
  matched_iff check_8dc7d9afe504_7 e
example : tests check_8dc7d9afe504_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
