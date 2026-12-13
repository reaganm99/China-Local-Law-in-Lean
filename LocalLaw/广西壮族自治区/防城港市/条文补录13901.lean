import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第八条（节选）　城市管理主管部门负责建立本级互联共享的建筑垃圾服务管理信息平台，及时汇总建筑垃圾消纳场、建设工程开挖、建筑垃圾回填以及建筑垃圾综合利用需求等信息，并向社会公开。
指定主体实际经办的核对
-/
def check_896600d8b3fc_8 : Rule :=
  ⟨"城市管理主管部门", "城市管理主管部门", "负责建立本级互联共享的建筑垃圾服务管理信息平台，及时汇总建筑垃圾消纳场、建设工程开挖、建筑垃圾回填以及建筑垃圾综合利用需求等信息，并向社会公开", .routine⟩
theorem rule_896600d8b3fc_8 (e : Evidence) :
    completed check_896600d8b3fc_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_896600d8b3fc_8.scope = .yes ∧
    e.identity check_896600d8b3fc_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_896600d8b3fc_8.office check_896600d8b3fc_8.task = .yes ∧
    e.recorded check_896600d8b3fc_8.office check_896600d8b3fc_8.task = .yes ∧ routeCheck check_896600d8b3fc_8.route e = .yes :=
  completed_iff check_896600d8b3fc_8 e
example : tests check_896600d8b3fc_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
