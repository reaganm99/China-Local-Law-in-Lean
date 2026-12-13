import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《鹰潭市建设工地扬尘污染防治管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa
原文节选
第九条（节选）　5.施工现场、取土点的出口处按照规定设置车辆冲洗设施，
明列依据与办理记录核对
-/
def check_344396f4155e_9 : Rule :=
  ⟨"5.施工现场、取土点的出口处", .record, .rule, "按照规定", "设置车辆冲洗设施"⟩
theorem rule_344396f4155e_9 (e : Evidence) :
    review check_344396f4155e_9 e = .matched ↔ confirmed check_344396f4155e_9 e :=
  matched_iff check_344396f4155e_9 e
example : tests check_344396f4155e_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第十三条（节选）　市人民代表大会常务委员会法制工作机构按照常务委员会的要求，督促立法规划项目库和年度立法计划的落实，
明列依据与办理记录核对
-/
def check_ac889c8e4b5b_13 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", .record, .requirement, "按照常务委员会的要求", "督促立法规划项目库和年度立法计划的落实"⟩
theorem rule_ac889c8e4b5b_13 (e : Evidence) :
    review check_ac889c8e4b5b_13 e = .matched ↔ confirmed check_ac889c8e4b5b_13 e :=
  matched_iff check_ac889c8e4b5b_13 e
example : tests check_ac889c8e4b5b_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
