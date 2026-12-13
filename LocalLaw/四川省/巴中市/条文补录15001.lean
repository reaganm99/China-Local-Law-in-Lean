import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《巴中市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047817a3e3731
原文节选
第四条（节选）　城市建成区的具体范围，由市、县人民政府确定并向社会公布。
指定主体实际经办的核对
-/
def check_7226f18ca2a7_4 : Rule :=
  ⟨"城市建成区的具体范围，由", "市、县人民政府", "确定并向社会公布", .routine⟩
theorem rule_7226f18ca2a7_4 (e : Evidence) :
    completed check_7226f18ca2a7_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_7226f18ca2a7_4.scope = .yes ∧
    e.identity check_7226f18ca2a7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7226f18ca2a7_4.office check_7226f18ca2a7_4.task = .yes ∧
    e.recorded check_7226f18ca2a7_4.office check_7226f18ca2a7_4.task = .yes ∧ routeCheck check_7226f18ca2a7_4.route e = .yes :=
  completed_iff check_7226f18ca2a7_4 e
example : tests check_7226f18ca2a7_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
