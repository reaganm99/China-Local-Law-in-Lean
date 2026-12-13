import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第九条（节选）　施工单位依法对工程施工质量负责。
指定主体实际经办的核对
-/
def check_8dc7d9afe504_9 : Rule :=
  ⟨"施工单位", "施工单位", "依法对工程施工质量负责", .routine⟩
theorem rule_8dc7d9afe504_9 (e : Evidence) :
    completed check_8dc7d9afe504_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_8dc7d9afe504_9.scope = .yes ∧
    e.identity check_8dc7d9afe504_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8dc7d9afe504_9.office check_8dc7d9afe504_9.task = .yes ∧
    e.recorded check_8dc7d9afe504_9.office check_8dc7d9afe504_9.task = .yes ∧ routeCheck check_8dc7d9afe504_9.route e = .yes :=
  completed_iff check_8dc7d9afe504_9 e
example : tests check_8dc7d9afe504_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第十四条（节选）　监理单位项目负责人对施工质量承担监理责任。
指定主体实际经办的核对
-/
def check_8dc7d9afe504_14 : Rule :=
  ⟨"监理单位项目负责人", "监理单位项目负责人", "对施工质量承担监理责任", .routine⟩
theorem rule_8dc7d9afe504_14 (e : Evidence) :
    completed check_8dc7d9afe504_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_8dc7d9afe504_14.scope = .yes ∧
    e.identity check_8dc7d9afe504_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8dc7d9afe504_14.office check_8dc7d9afe504_14.task = .yes ∧
    e.recorded check_8dc7d9afe504_14.office check_8dc7d9afe504_14.task = .yes ∧ routeCheck check_8dc7d9afe504_14.route e = .yes :=
  completed_iff check_8dc7d9afe504_14 e
example : tests check_8dc7d9afe504_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《盘锦市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41
原文节选
第五条（节选）　湿地保护实行综合协调、分部门实施的管理体制。
指定主体实际经办的核对
-/
def check_5cacc39e9402_5 : Rule :=
  ⟨"湿地保护实行综合协调、分部门", "湿地保护实行综合协调、分部门", "实施的管理体制", .routine⟩
theorem rule_5cacc39e9402_5 (e : Evidence) :
    completed check_5cacc39e9402_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5cacc39e9402_5.scope = .yes ∧
    e.identity check_5cacc39e9402_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5cacc39e9402_5.office check_5cacc39e9402_5.task = .yes ∧
    e.recorded check_5cacc39e9402_5.office check_5cacc39e9402_5.task = .yes ∧ routeCheck check_5cacc39e9402_5.route e = .yes :=
  completed_iff check_5cacc39e9402_5 e
example : tests check_5cacc39e9402_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
