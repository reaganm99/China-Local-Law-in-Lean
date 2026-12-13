import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第十一条（节选）　市政务服务数据主管部门牵头建设市场主体综合服务平台，为市场主体提供政策查询、涉企政务服务、企业诉求办理、融资贷款、政企互动等一站式服务。
指定主体实际经办的核对
-/
def check_29b4573f3cc0_11 : Rule :=
  ⟨"市政务服务数据主管部门", "市政务服务数据主管部门", "牵头建设市场主体综合服务平台，为市场主体提供政策查询、涉企政务服务、企业诉求办理、融资贷款、政企互动等一站式服务", .routine⟩
theorem rule_29b4573f3cc0_11 (e : Evidence) :
    completed check_29b4573f3cc0_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_29b4573f3cc0_11.scope = .yes ∧
    e.identity check_29b4573f3cc0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_29b4573f3cc0_11.office check_29b4573f3cc0_11.task = .yes ∧
    e.recorded check_29b4573f3cc0_11.office check_29b4573f3cc0_11.task = .yes ∧ routeCheck check_29b4573f3cc0_11.route e = .yes :=
  completed_iff check_29b4573f3cc0_11 e
example : tests check_29b4573f3cc0_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第四条（节选）　市城市管理和综合执法部门负责指导、协调、监督全市市容和环境卫生管理工作，并组织实施本条例。
指定主体实际经办的核对
-/
def check_1efbe0267573_4 : Rule :=
  ⟨"市城市管理和综合执法部门", "市城市管理和综合执法部门", "负责指导、协调、监督全市市容和环境卫生管理工作，并组织实施本条例", .routine⟩
theorem rule_1efbe0267573_4 (e : Evidence) :
    completed check_1efbe0267573_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_1efbe0267573_4.scope = .yes ∧
    e.identity check_1efbe0267573_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1efbe0267573_4.office check_1efbe0267573_4.task = .yes ∧
    e.recorded check_1efbe0267573_4.office check_1efbe0267573_4.task = .yes ∧ routeCheck check_1efbe0267573_4.route e = .yes :=
  completed_iff check_1efbe0267573_4 e
example : tests check_1efbe0267573_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
