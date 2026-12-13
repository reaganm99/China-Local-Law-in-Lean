import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《柳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166535c601d03b4
原文节选
第三条（节选）　市城市绿化行政主管部门负责全市的城市绿化工作，城区城市绿化行政主管部门负责本辖区职责范围内的城市绿化工作。
指定主体实际经办的核对
-/
def check_ee089d6b8452_3 : Rule :=
  ⟨"市城市绿化行政主管部门", "市城市绿化行政主管部门", "负责全市的城市绿化工作，城区城市绿化行政主管部门负责本辖区职责范围内的城市绿化工作", .routine⟩
theorem rule_ee089d6b8452_3 (e : Evidence) :
    completed check_ee089d6b8452_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_ee089d6b8452_3.scope = .yes ∧
    e.identity check_ee089d6b8452_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ee089d6b8452_3.office check_ee089d6b8452_3.task = .yes ∧
    e.recorded check_ee089d6b8452_3.office check_ee089d6b8452_3.task = .yes ∧ routeCheck check_ee089d6b8452_3.route e = .yes :=
  completed_iff check_ee089d6b8452_3 e
example : tests check_ee089d6b8452_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
