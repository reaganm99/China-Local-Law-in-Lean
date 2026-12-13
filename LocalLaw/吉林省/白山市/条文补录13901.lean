import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第三条（节选）　市城市供水行政主管部门负责组织实施本条例，按照管理职责，承担城市供水的监督管理工作。
指定主体实际经办的核对
-/
def check_7c72b167ed04_3 : Rule :=
  ⟨"市城市供水行政主管部门", "市城市供水行政主管部门", "负责组织实施本条例，按照管理职责，承担城市供水的监督管理工作", .routine⟩
theorem rule_7c72b167ed04_3 (e : Evidence) :
    completed check_7c72b167ed04_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_7c72b167ed04_3.scope = .yes ∧
    e.identity check_7c72b167ed04_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7c72b167ed04_3.office check_7c72b167ed04_3.task = .yes ∧
    e.recorded check_7c72b167ed04_3.office check_7c72b167ed04_3.task = .yes ∧ routeCheck check_7c72b167ed04_3.route e = .yes :=
  completed_iff check_7c72b167ed04_3 e
example : tests check_7c72b167ed04_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第三条（节选）　本条例由市、区城市市容和环境卫生行政主管部门负责组织实施。
指定主体实际经办的核对
-/
def check_042c20f82110_3 : Rule :=
  ⟨"本条例由", "市、区城市市容和环境卫生行政主管部门", "负责组织实施", .routine⟩
theorem rule_042c20f82110_3 (e : Evidence) :
    completed check_042c20f82110_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_042c20f82110_3.scope = .yes ∧
    e.identity check_042c20f82110_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_042c20f82110_3.office check_042c20f82110_3.task = .yes ∧
    e.recorded check_042c20f82110_3.office check_042c20f82110_3.task = .yes ∧ routeCheck check_042c20f82110_3.route e = .yes :=
  completed_iff check_042c20f82110_3 e
example : tests check_042c20f82110_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
