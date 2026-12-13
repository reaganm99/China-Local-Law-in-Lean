import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第四条（节选）　市、县（市、区）人民政府及其有关部门，乡（镇）人民政府、街道办事处按照各自职责做好文明行为促进工作。
明列依据与办理记录核对
-/
def check_32d176ff7408_4 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门，乡（镇）人民政府、街道办事处", .record, .division, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_32d176ff7408_4 (e : Evidence) :
    review check_32d176ff7408_4 e = .matched ↔ confirmed check_32d176ff7408_4 e :=
  matched_iff check_32d176ff7408_4 e
example : tests check_32d176ff7408_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第二十二条（节选）　各级人民政府、有关单位根据有关规定开展群众性精神文明创建活动。
明列依据与办理记录核对
-/
def check_32d176ff7408_22 : Rule :=
  ⟨"各级人民政府、有关单位", .record, .rule, "根据有关规定", "开展群众性精神文明创建活动"⟩
theorem rule_32d176ff7408_22 (e : Evidence) :
    review check_32d176ff7408_22 e = .matched ↔ confirmed check_32d176ff7408_22 e :=
  matched_iff check_32d176ff7408_22 e
example : tests check_32d176ff7408_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第六条（节选）　在物业管理区域内，根据中国共产党章程的规定，设立党的基层组织，
明列依据与办理记录核对
-/
def check_a02c5e47175c_6 : Rule :=
  ⟨"在物业管理区域内，", .record, .rule, "根据中国共产党章程的规定", "设立党的基层组织"⟩
theorem rule_a02c5e47175c_6 (e : Evidence) :
    review check_a02c5e47175c_6 e = .matched ↔ confirmed check_a02c5e47175c_6 e :=
  matched_iff check_a02c5e47175c_6 e
example : tests check_a02c5e47175c_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
