import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第三条（节选）　市人民政府生态环境行政主管部门主管本行政区域内海龟保护工作。
指定主体实际经办的核对
-/
def check_3158c292a873_3 : Rule :=
  ⟨"市人民政府生态环境行政主管部门", "市人民政府生态环境行政主管部门", "主管本行政区域内海龟保护工作", .routine⟩
theorem rule_3158c292a873_3 (e : Evidence) :
    completed check_3158c292a873_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_3158c292a873_3.scope = .yes ∧
    e.identity check_3158c292a873_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3158c292a873_3.office check_3158c292a873_3.task = .yes ∧
    e.recorded check_3158c292a873_3.office check_3158c292a873_3.task = .yes ∧ routeCheck check_3158c292a873_3.route e = .yes :=
  completed_iff check_3158c292a873_3 e
example : tests check_3158c292a873_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
