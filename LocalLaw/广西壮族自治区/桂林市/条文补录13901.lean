import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第四条（节选）　市人民政府城市绿化行政主管部门负责全市的城市绿化工作，组织实施本条例。
指定主体实际经办的核对
-/
def check_745aa61d92a0_4 : Rule :=
  ⟨"市人民政府城市绿化行政主管部门", "市人民政府城市绿化行政主管部门", "负责全市的城市绿化工作，组织实施本条例", .routine⟩
theorem rule_745aa61d92a0_4 (e : Evidence) :
    completed check_745aa61d92a0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_745aa61d92a0_4.scope = .yes ∧
    e.identity check_745aa61d92a0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_745aa61d92a0_4.office check_745aa61d92a0_4.task = .yes ∧
    e.recorded check_745aa61d92a0_4.office check_745aa61d92a0_4.task = .yes ∧ routeCheck check_745aa61d92a0_4.route e = .yes :=
  completed_iff check_745aa61d92a0_4 e
example : tests check_745aa61d92a0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
