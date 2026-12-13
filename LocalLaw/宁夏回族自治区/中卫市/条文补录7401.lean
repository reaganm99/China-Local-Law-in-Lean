import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第十条（节选）　市、县（区）人民政府自然资源部门根据停车场专项规划，将停车场用地纳入建设用地计划予以保障。
明列依据与办理记录核对
-/
def check_be880f346a46_10 : Rule :=
  ⟨"市、县（区）人民政府自然资源部门", .record, .plan, "根据停车场专项规划", "将停车场用地纳入建设用地计划予以保障"⟩
theorem rule_be880f346a46_10 (e : Evidence) :
    review check_be880f346a46_10 e = .matched ↔ confirmed check_be880f346a46_10 e :=
  matched_iff check_be880f346a46_10 e
example : tests check_be880f346a46_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
