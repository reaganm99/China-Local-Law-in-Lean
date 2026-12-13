import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第七条（节选）　市、县（市、区）人民政府对国际花园城市促进工作有突出贡献的单位和个人给予褒扬和奖励。
指定主体实际经办的核对
-/
def check_6479b605db2b_7 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "对国际花园城市促进工作有突出贡献的单位和个人给予褒扬和奖励", .routine⟩
theorem rule_6479b605db2b_7 (e : Evidence) :
    completed check_6479b605db2b_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_6479b605db2b_7.scope = .yes ∧
    e.identity check_6479b605db2b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6479b605db2b_7.office check_6479b605db2b_7.task = .yes ∧
    e.recorded check_6479b605db2b_7.office check_6479b605db2b_7.task = .yes ∧ routeCheck check_6479b605db2b_7.route e = .yes :=
  completed_iff check_6479b605db2b_7 e
example : tests check_6479b605db2b_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第六条（节选）　工会、共青团、妇联、残联、红十字会、计划生育协会、老年人协会、慈善组织等团体和组织根据职责或者章程参与居家养老服务工作。
指定主体实际经办的核对
-/
def check_e7d352b9b692_6 : Rule :=
  ⟨"工会、共青团、妇联、残联、红十字会、计划生育协会、老年人协会、慈善组织等团体和组织", "工会、共青团、妇联、残联、红十字会、计划生育协会、老年人协会、慈善组织等团体和组织", "根据职责或者章程参与居家养老服务工作", .routine⟩
theorem rule_e7d352b9b692_6 (e : Evidence) :
    completed check_e7d352b9b692_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7d352b9b692_6.scope = .yes ∧
    e.identity check_e7d352b9b692_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7d352b9b692_6.office check_e7d352b9b692_6.task = .yes ∧
    e.recorded check_e7d352b9b692_6.office check_e7d352b9b692_6.task = .yes ∧ routeCheck check_e7d352b9b692_6.route e = .yes :=
  completed_iff check_e7d352b9b692_6 e
example : tests check_e7d352b9b692_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第二十一条（节选）　县（市、区）人民政府在本行政区域内至少建立一家具备残疾人集中托养专业服务能力的机构，为十六周岁以上有托养照护需求和意愿的智力、精神（稳定期）残疾人及其他重度残疾人提供托养照护服务。
指定主体实际经办的核对
-/
def check_fd92070b0ad0_21 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "在本行政区域内至少建立一家具备残疾人集中托养专业服务能力的机构，为十六周岁以上有托养照护需求和意愿的智力、精神（稳定期）残疾人及其他重度残疾人提供托养照护服务", .routine⟩
theorem rule_fd92070b0ad0_21 (e : Evidence) :
    completed check_fd92070b0ad0_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_fd92070b0ad0_21.scope = .yes ∧
    e.identity check_fd92070b0ad0_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fd92070b0ad0_21.office check_fd92070b0ad0_21.task = .yes ∧
    e.recorded check_fd92070b0ad0_21.office check_fd92070b0ad0_21.task = .yes ∧ routeCheck check_fd92070b0ad0_21.route e = .yes :=
  completed_iff check_fd92070b0ad0_21 e
example : tests check_fd92070b0ad0_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
