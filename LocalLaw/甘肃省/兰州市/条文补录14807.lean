import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第六条（节选）　凡在城市园林绿化规划、建设、保护、管理和科研工作中做出显著成绩的单位和个人，由市、区（县）人民政府或城市园林绿化行政主管部门给予表彰和奖励。
指定主体实际经办的核对
-/
def check_ea376b4fdee0_6 : Rule :=
  ⟨"凡在城市园林绿化规划、建设、保护、管理和科研工作中做出显著成绩的单位和个人，由", "市、区（县）人民政府或城市园林绿化行政主管部门", "给予表彰和奖励", .routine⟩
theorem rule_ea376b4fdee0_6 (e : Evidence) :
    completed check_ea376b4fdee0_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_ea376b4fdee0_6.scope = .yes ∧
    e.identity check_ea376b4fdee0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ea376b4fdee0_6.office check_ea376b4fdee0_6.task = .yes ∧
    e.recorded check_ea376b4fdee0_6.office check_ea376b4fdee0_6.task = .yes ∧ routeCheck check_ea376b4fdee0_6.route e = .yes :=
  completed_iff check_ea376b4fdee0_6 e
example : tests check_ea376b4fdee0_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
