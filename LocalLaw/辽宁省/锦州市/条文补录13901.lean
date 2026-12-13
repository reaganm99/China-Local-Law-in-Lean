import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《锦州市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db
原文节选
第六条（节选）　市、沿海县级人民政府海洋行政主管部门牵头负责本行政区域海岸带保护与利用工作的指导、协调和监督管理。
指定主体实际经办的核对
-/
def check_305e53522c2a_6 : Rule :=
  ⟨"市、沿海县级人民政府海洋行政主管部门", "市、沿海县级人民政府海洋行政主管部门", "牵头负责本行政区域海岸带保护与利用工作的指导、协调和监督管理", .routine⟩
theorem rule_305e53522c2a_6 (e : Evidence) :
    completed check_305e53522c2a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_305e53522c2a_6.scope = .yes ∧
    e.identity check_305e53522c2a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_305e53522c2a_6.office check_305e53522c2a_6.task = .yes ∧
    e.recorded check_305e53522c2a_6.office check_305e53522c2a_6.task = .yes ∧ routeCheck check_305e53522c2a_6.route e = .yes :=
  completed_iff check_305e53522c2a_6 e
example : tests check_305e53522c2a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
