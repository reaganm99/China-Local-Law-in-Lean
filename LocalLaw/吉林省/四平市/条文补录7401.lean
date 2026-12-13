import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第四条（节选）　其他有关部门按照职责分工，做好海绵城市建设管理相关工作。
明列依据与办理记录核对
-/
def check_15444477d86f_4 : Rule :=
  ⟨"其他有关部门", .record, .division, "按照职责分工", "做好海绵城市建设管理相关工作"⟩
theorem rule_15444477d86f_4 (e : Evidence) :
    review check_15444477d86f_4 e = .matched ↔ confirmed check_15444477d86f_4 e :=
  matched_iff check_15444477d86f_4 e
example : tests check_15444477d86f_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
