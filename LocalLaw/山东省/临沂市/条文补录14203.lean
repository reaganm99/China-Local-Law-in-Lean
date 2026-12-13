import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第八条（节选）　市、县（区）人民政府对热线工作成绩突出的单位和个人，按照有关规定给予表扬，并通过“12345·临沂首发”客户端等媒体向社会发布。
指定主体实际经办的核对
-/
def check_40881c0ebe39_8 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "对热线工作成绩突出的单位和个人，按照有关规定给予表扬，并通过“12345·临沂首发”客户端等媒体向社会发布", .routine⟩
theorem rule_40881c0ebe39_8 (e : Evidence) :
    completed check_40881c0ebe39_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_40881c0ebe39_8.scope = .yes ∧
    e.identity check_40881c0ebe39_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_40881c0ebe39_8.office check_40881c0ebe39_8.task = .yes ∧
    e.recorded check_40881c0ebe39_8.office check_40881c0ebe39_8.task = .yes ∧ routeCheck check_40881c0ebe39_8.route e = .yes :=
  completed_iff check_40881c0ebe39_8 e
example : tests check_40881c0ebe39_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五条（节选）　市、县（区）人民政府民政部门主管本行政区域内的养老服务工作。
指定主体实际经办的核对
-/
def check_dfa819ccc36d_5 : Rule :=
  ⟨"市、县（区）人民政府民政部门", "市、县（区）人民政府民政部门", "主管本行政区域内的养老服务工作", .routine⟩
theorem rule_dfa819ccc36d_5 (e : Evidence) :
    completed check_dfa819ccc36d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_dfa819ccc36d_5.scope = .yes ∧
    e.identity check_dfa819ccc36d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dfa819ccc36d_5.office check_dfa819ccc36d_5.task = .yes ∧
    e.recorded check_dfa819ccc36d_5.office check_dfa819ccc36d_5.task = .yes ∧ routeCheck check_dfa819ccc36d_5.route e = .yes :=
  completed_iff check_dfa819ccc36d_5 e
example : tests check_dfa819ccc36d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第五条（节选）　市人民政府生态环境主管部门对本市行政区域内大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_e9af02c37e22_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对本市行政区域内大气污染防治实施统一监督管理", .routine⟩
theorem rule_e9af02c37e22_5 (e : Evidence) :
    completed check_e9af02c37e22_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e9af02c37e22_5.scope = .yes ∧
    e.identity check_e9af02c37e22_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e9af02c37e22_5.office check_e9af02c37e22_5.task = .yes ∧
    e.recorded check_e9af02c37e22_5.office check_e9af02c37e22_5.task = .yes ∧ routeCheck check_e9af02c37e22_5.route e = .yes :=
  completed_iff check_e9af02c37e22_5 e
example : tests check_e9af02c37e22_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第五条（节选）　市、县（区）人民政府领导本行政区域内的献血工作，建立献血工作协调机制，统一规划并组织、协调有关部门共同做好献血工作，将献血工作经费纳入本级财政预算。
指定主体实际经办的核对
-/
def check_ac1a5c626e46_5 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "领导本行政区域内的献血工作，建立献血工作协调机制，统一规划并组织、协调有关部门共同做好献血工作，将献血工作经费纳入本级财政预算", .routine⟩
theorem rule_ac1a5c626e46_5 (e : Evidence) :
    completed check_ac1a5c626e46_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ac1a5c626e46_5.scope = .yes ∧
    e.identity check_ac1a5c626e46_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ac1a5c626e46_5.office check_ac1a5c626e46_5.task = .yes ∧
    e.recorded check_ac1a5c626e46_5.office check_ac1a5c626e46_5.task = .yes ∧ routeCheck check_ac1a5c626e46_5.route e = .yes :=
  completed_iff check_ac1a5c626e46_5 e
example : tests check_ac1a5c626e46_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
