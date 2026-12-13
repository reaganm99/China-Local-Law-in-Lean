import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第三十三条（节选）　城市管理部门依照法定程序开展执法活动，
明列依据与办理记录核对
-/
def check_ee8032f9c823_33 : Rule :=
  ⟨"城市管理部门", .record, .process, "依照法定程序", "开展执法活动"⟩
theorem rule_ee8032f9c823_33 (e : Evidence) :
    review check_ee8032f9c823_33 e = .matched ↔ confirmed check_ee8032f9c823_33 e :=
  matched_iff check_ee8032f9c823_33 e
example : tests check_ee8032f9c823_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
