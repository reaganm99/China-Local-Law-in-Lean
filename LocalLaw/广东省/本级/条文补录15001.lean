import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第六条（节选）　县级以上人民政府有关部门按照各自职责，加强保障铁路安全的教育，
明列依据与办理记录核对
-/
def check_e0da50bc38ba_6 : Rule :=
  ⟨"县级以上人民政府有关部门", .record, .division, "按照各自职责", "加强保障铁路安全的教育"⟩
theorem rule_e0da50bc38ba_6 (e : Evidence) :
    review check_e0da50bc38ba_6 e = .matched ↔ confirmed check_e0da50bc38ba_6 e :=
  matched_iff check_e0da50bc38ba_6 e
example : tests check_e0da50bc38ba_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
