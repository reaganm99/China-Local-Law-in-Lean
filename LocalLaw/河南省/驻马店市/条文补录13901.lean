import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第六条（节选）　教育行政部门负责指导和督促中小学校幼儿园落实校园食品安全责任，推进中小学校幼儿园食堂建设，建立健全餐饮管理制度，加强餐饮安全教育和日常管理。
指定主体实际经办的核对
-/
def check_1074fba9df06_6 : Rule :=
  ⟨"教育行政部门", "教育行政部门", "负责指导和督促中小学校幼儿园落实校园食品安全责任，推进中小学校幼儿园食堂建设，建立健全餐饮管理制度，加强餐饮安全教育和日常管理", .routine⟩
theorem rule_1074fba9df06_6 (e : Evidence) :
    completed check_1074fba9df06_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_1074fba9df06_6.scope = .yes ∧
    e.identity check_1074fba9df06_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1074fba9df06_6.office check_1074fba9df06_6.task = .yes ∧
    e.recorded check_1074fba9df06_6.office check_1074fba9df06_6.task = .yes ∧ routeCheck check_1074fba9df06_6.route e = .yes :=
  completed_iff check_1074fba9df06_6 e
example : tests check_1074fba9df06_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第四条（节选）　市人民政府生态环境主管部门在其职责范围内对本行政区域内的大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_814908832c88_4 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "在其职责范围内对本行政区域内的大气污染防治实施统一监督管理", .routine⟩
theorem rule_814908832c88_4 (e : Evidence) :
    completed check_814908832c88_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_814908832c88_4.scope = .yes ∧
    e.identity check_814908832c88_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_814908832c88_4.office check_814908832c88_4.task = .yes ∧
    e.recorded check_814908832c88_4.office check_814908832c88_4.task = .yes ∧ routeCheck check_814908832c88_4.route e = .yes :=
  completed_iff check_814908832c88_4 e
example : tests check_814908832c88_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
