import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《岳阳市危险货物道路运输站场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce
原文节选
第二条（节选）　市、县（市、区）人民政府组织领导本行政区域内危货站（场）管理工作，统筹危货站（场）规划与建设，建立健全联合执法机制。
指定主体实际经办的核对
-/
def check_8054b392227b_2 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "组织领导本行政区域内危货站（场）管理工作，统筹危货站（场）规划与建设，建立健全联合执法机制", .routine⟩
theorem rule_8054b392227b_2 (e : Evidence) :
    completed check_8054b392227b_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_8054b392227b_2.scope = .yes ∧
    e.identity check_8054b392227b_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8054b392227b_2.office check_8054b392227b_2.task = .yes ∧
    e.recorded check_8054b392227b_2.office check_8054b392227b_2.task = .yes ∧ routeCheck check_8054b392227b_2.route e = .yes :=
  completed_iff check_8054b392227b_2 e
example : tests check_8054b392227b_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第五条（节选）　民政部门主管居家养老服务工作，负责指导、管理、监督居家养老服务活动。
指定主体实际经办的核对
-/
def check_aa3aadd37932_5 : Rule :=
  ⟨"民政部门", "民政部门", "主管居家养老服务工作，负责指导、管理、监督居家养老服务活动", .routine⟩
theorem rule_aa3aadd37932_5 (e : Evidence) :
    completed check_aa3aadd37932_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa3aadd37932_5.scope = .yes ∧
    e.identity check_aa3aadd37932_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa3aadd37932_5.office check_aa3aadd37932_5.task = .yes ∧
    e.recorded check_aa3aadd37932_5.office check_aa3aadd37932_5.task = .yes ∧ routeCheck check_aa3aadd37932_5.route e = .yes :=
  completed_iff check_aa3aadd37932_5 e
example : tests check_aa3aadd37932_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第六条（节选）　公民、法人和其他组织依法享有获取扬尘污染防治信息、参与和监督扬尘污染防治及投诉、举报扬尘污染行为的权利，并负有保护大气环境、防治扬尘污染的义务。
指定主体实际经办的核对
-/
def check_0aa6eda68f80_6 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "依法享有获取扬尘污染防治信息、参与和监督扬尘污染防治及投诉、举报扬尘污染行为的权利，并负有保护大气环境、防治扬尘污染的义务", .routine⟩
theorem rule_0aa6eda68f80_6 (e : Evidence) :
    completed check_0aa6eda68f80_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_0aa6eda68f80_6.scope = .yes ∧
    e.identity check_0aa6eda68f80_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0aa6eda68f80_6.office check_0aa6eda68f80_6.task = .yes ∧
    e.recorded check_0aa6eda68f80_6.office check_0aa6eda68f80_6.task = .yes ∧ routeCheck check_0aa6eda68f80_6.route e = .yes :=
  completed_iff check_0aa6eda68f80_6 e
example : tests check_0aa6eda68f80_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
