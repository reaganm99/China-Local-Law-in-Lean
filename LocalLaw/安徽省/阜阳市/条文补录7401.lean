import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第六条（节选）　发展和改革、城乡规划、国土资源、环境保护、住房城乡建设、财政、房产等有关部门按照职责分工，共同做好生活垃圾管理工作。
明列依据与办理记录核对
-/
def check_3e9bab3be2d2_6 : Rule :=
  ⟨"发展和改革、城乡规划、国土资源、环境保护、住房城乡建设、财政、房产等有关部门", .record, .division, "按照职责分工", "共同做好生活垃圾管理工作"⟩
theorem rule_3e9bab3be2d2_6 (e : Evidence) :
    review check_3e9bab3be2d2_6 e = .matched ↔ confirmed check_3e9bab3be2d2_6 e :=
  matched_iff check_3e9bab3be2d2_6 e
example : tests check_3e9bab3be2d2_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
