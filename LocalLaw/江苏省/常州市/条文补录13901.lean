import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五条（节选）　市发展改革部门负责组织实施本条例。
指定主体实际经办的核对
-/
def check_1b1079f1390b_5 : Rule :=
  ⟨"市发展改革部门", "市发展改革部门", "负责组织实施本条例", .routine⟩
theorem rule_1b1079f1390b_5 (e : Evidence) :
    completed check_1b1079f1390b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1b1079f1390b_5.scope = .yes ∧
    e.identity check_1b1079f1390b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1b1079f1390b_5.office check_1b1079f1390b_5.task = .yes ∧
    e.recorded check_1b1079f1390b_5.office check_1b1079f1390b_5.task = .yes ∧ routeCheck check_1b1079f1390b_5.route e = .yes :=
  completed_iff check_1b1079f1390b_5 e
example : tests check_1b1079f1390b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五条（节选）　市生态环境主管部门对水生态环境保护实施统一监督管理，并组织实施本条例。
指定主体实际经办的核对
-/
def check_16696d088346_5 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对水生态环境保护实施统一监督管理，并组织实施本条例", .routine⟩
theorem rule_16696d088346_5 (e : Evidence) :
    completed check_16696d088346_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_16696d088346_5.scope = .yes ∧
    e.identity check_16696d088346_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_16696d088346_5.office check_16696d088346_5.task = .yes ∧
    e.recorded check_16696d088346_5.office check_16696d088346_5.task = .yes ∧ routeCheck check_16696d088346_5.route e = .yes :=
  completed_iff check_16696d088346_5 e
example : tests check_16696d088346_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第五条（节选）　市水行政主管部门负责组织实施本条例。
指定主体实际经办的核对
-/
def check_9009cfd5370c_5 : Rule :=
  ⟨"市水行政主管部门", "市水行政主管部门", "负责组织实施本条例", .routine⟩
theorem rule_9009cfd5370c_5 (e : Evidence) :
    completed check_9009cfd5370c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9009cfd5370c_5.scope = .yes ∧
    e.identity check_9009cfd5370c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9009cfd5370c_5.office check_9009cfd5370c_5.task = .yes ∧
    e.recorded check_9009cfd5370c_5.office check_9009cfd5370c_5.task = .yes ∧ routeCheck check_9009cfd5370c_5.route e = .yes :=
  completed_iff check_9009cfd5370c_5 e
example : tests check_9009cfd5370c_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第二十七条（节选）　无住宅专项维修资金或者住宅专项维修资金不足的，住宅电梯进行修理、改造、更新所需费用的具体筹集和使用办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_31a59af7b458_27 : Rule :=
  ⟨"无住宅专项维修资金或者住宅专项维修资金不足的，住宅电梯进行修理、改造、更新所需费用的具体筹集和使用办法由", "市人民政府", "制定", .routine⟩
theorem rule_31a59af7b458_27 (e : Evidence) :
    completed check_31a59af7b458_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_31a59af7b458_27.scope = .yes ∧
    e.identity check_31a59af7b458_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_31a59af7b458_27.office check_31a59af7b458_27.task = .yes ∧
    e.recorded check_31a59af7b458_27.office check_31a59af7b458_27.task = .yes ∧ routeCheck check_31a59af7b458_27.route e = .yes :=
  completed_iff check_31a59af7b458_27 e
example : tests check_31a59af7b458_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
