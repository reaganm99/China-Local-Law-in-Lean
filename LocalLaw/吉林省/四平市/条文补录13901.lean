import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第三条（节选）　市、区住房和城乡建设部门根据市人民政府确定的分工范围，负责挖掘许可、监督、验收和修复工作。
指定主体实际经办的核对
-/
def check_8fee130c769f_3 : Rule :=
  ⟨"市、区住房和城乡建设部门", "市、区住房和城乡建设部门", "根据市人民政府确定的分工范围，负责挖掘许可、监督、验收和修复工作", .routine⟩
theorem rule_8fee130c769f_3 (e : Evidence) :
    completed check_8fee130c769f_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fee130c769f_3.scope = .yes ∧
    e.identity check_8fee130c769f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fee130c769f_3.office check_8fee130c769f_3.task = .yes ∧
    e.recorded check_8fee130c769f_3.office check_8fee130c769f_3.task = .yes ∧ routeCheck check_8fee130c769f_3.route e = .yes :=
  completed_iff check_8fee130c769f_3 e
example : tests check_8fee130c769f_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第三条（节选）　网信部门负责统筹协调网络信息发布和相关监督管理工作，并负责本规定的组织实施。
指定主体实际经办的核对
-/
def check_2241d44201ff_3 : Rule :=
  ⟨"网信部门", "网信部门", "负责统筹协调网络信息发布和相关监督管理工作，并负责本规定的组织实施", .routine⟩
theorem rule_2241d44201ff_3 (e : Evidence) :
    completed check_2241d44201ff_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_2241d44201ff_3.scope = .yes ∧
    e.identity check_2241d44201ff_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2241d44201ff_3.office check_2241d44201ff_3.task = .yes ∧
    e.recorded check_2241d44201ff_3.office check_2241d44201ff_3.task = .yes ∧ routeCheck check_2241d44201ff_3.route e = .yes :=
  completed_iff check_2241d44201ff_3 e
example : tests check_2241d44201ff_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
