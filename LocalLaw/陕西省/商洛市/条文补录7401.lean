import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《商洛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193491d02ef445d
原文节选
第三十三条（节选）　市、县（区）人民政府对在文明城市、文明村镇（社区）、文明单位、文明校园、文明家庭等示范创建活动中表现突出、成效显著的单位、组织和个人，按照相关规定予以褒奖。
明列依据与办理记录核对
-/
def check_230b6b215b5e_33 : Rule :=
  ⟨"市、县（区）人民政府对在文明城市、文明村镇（社区）、文明单位、文明校园、文明家庭等示范创建活动中表现突出、成效显著的单位、组织和个人，", .record, .rule, "按照相关规定", "予以褒奖"⟩
theorem rule_230b6b215b5e_33 (e : Evidence) :
    review check_230b6b215b5e_33 e = .matched ↔ confirmed check_230b6b215b5e_33 e :=
  matched_iff check_230b6b215b5e_33 e
example : tests check_230b6b215b5e_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
