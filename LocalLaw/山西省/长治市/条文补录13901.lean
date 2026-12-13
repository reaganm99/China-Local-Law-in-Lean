import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十一条（节选）　市人民代表大会常务委员会对法规作出的立法解释，同法规具有同等的法律效力。
指定主体实际经办的核对
-/
def check_ff67299ea24b_51 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对法规作出的立法解释，同法规具有同等的法律效力", .routine⟩
theorem rule_ff67299ea24b_51 (e : Evidence) :
    completed check_ff67299ea24b_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff67299ea24b_51.scope = .yes ∧
    e.identity check_ff67299ea24b_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff67299ea24b_51.office check_ff67299ea24b_51.task = .yes ∧
    e.recorded check_ff67299ea24b_51.office check_ff67299ea24b_51.task = .yes ∧ routeCheck check_ff67299ea24b_51.route e = .yes :=
  completed_iff check_ff67299ea24b_51 e
example : tests check_ff67299ea24b_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第五十三条（节选）　市人民代表大会及其常务委员会制定的法规的效力，高于市人民政府制定的规章。
指定主体实际经办的核对
-/
def check_ff67299ea24b_53 : Rule :=
  ⟨"市人民代表大会及其常务委员会", "市人民代表大会及其常务委员会", "制定的法规的效力，高于市人民政府制定的规章", .routine⟩
theorem rule_ff67299ea24b_53 (e : Evidence) :
    completed check_ff67299ea24b_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_ff67299ea24b_53.scope = .yes ∧
    e.identity check_ff67299ea24b_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ff67299ea24b_53.office check_ff67299ea24b_53.task = .yes ∧
    e.recorded check_ff67299ea24b_53.office check_ff67299ea24b_53.task = .yes ∧ routeCheck check_ff67299ea24b_53.route e = .yes :=
  completed_iff check_ff67299ea24b_53 e
example : tests check_ff67299ea24b_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第二十五条（节选）　市、县（区）人民政府相关部门在各自职责范围内制定相关行业扬尘污染治理规范并向社会公布，监督管理相关行业的单位和个人落实扬尘污染防治责任及措施。
指定主体实际经办的核对
-/
def check_7d1c0d672e3e_25 : Rule :=
  ⟨"市、县（区）人民政府相关部门", "市、县（区）人民政府相关部门", "在各自职责范围内制定相关行业扬尘污染治理规范并向社会公布，监督管理相关行业的单位和个人落实扬尘污染防治责任及措施", .routine⟩
theorem rule_7d1c0d672e3e_25 (e : Evidence) :
    completed check_7d1c0d672e3e_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_7d1c0d672e3e_25.scope = .yes ∧
    e.identity check_7d1c0d672e3e_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7d1c0d672e3e_25.office check_7d1c0d672e3e_25.task = .yes ∧
    e.recorded check_7d1c0d672e3e_25.office check_7d1c0d672e3e_25.task = .yes ∧ routeCheck check_7d1c0d672e3e_25.route e = .yes :=
  completed_iff check_7d1c0d672e3e_25 e
example : tests check_7d1c0d672e3e_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第十三条（节选）　市人民政府按照省人民政府及其有关部门编制的山西省漳河流域生态修复与保护相关规划，编制本市的漳河流域生态修复与保护规划，并向社会公开。
指定主体实际经办的核对
-/
def check_c4f8107887d8_13 : Rule :=
  ⟨"市人民政府", "市人民政府", "按照省人民政府及其有关部门编制的山西省漳河流域生态修复与保护相关规划，编制本市的漳河流域生态修复与保护规划，并向社会公开", .routine⟩
theorem rule_c4f8107887d8_13 (e : Evidence) :
    completed check_c4f8107887d8_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4f8107887d8_13.scope = .yes ∧
    e.identity check_c4f8107887d8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4f8107887d8_13.office check_c4f8107887d8_13.task = .yes ∧
    e.recorded check_c4f8107887d8_13.office check_c4f8107887d8_13.task = .yes ∧ routeCheck check_c4f8107887d8_13.route e = .yes :=
  completed_iff check_c4f8107887d8_13 e
example : tests check_c4f8107887d8_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十一条（节选）　市、县（区）水行政主管部门按照管理权限负责辖区内河湖管理范围和水利工程管理与保护范围划界工作，规划和自然资源（林草）主管部门按照划界成果完成确权。
指定主体实际经办的核对
-/
def check_c4f8107887d8_31 : Rule :=
  ⟨"市、县（区）水行政主管部门", "市、县（区）水行政主管部门", "按照管理权限负责辖区内河湖管理范围和水利工程管理与保护范围划界工作，规划和自然资源（林草）主管部门按照划界成果完成确权", .routine⟩
theorem rule_c4f8107887d8_31 (e : Evidence) :
    completed check_c4f8107887d8_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_c4f8107887d8_31.scope = .yes ∧
    e.identity check_c4f8107887d8_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c4f8107887d8_31.office check_c4f8107887d8_31.task = .yes ∧
    e.recorded check_c4f8107887d8_31.office check_c4f8107887d8_31.task = .yes ∧ routeCheck check_c4f8107887d8_31.route e = .yes :=
  completed_iff check_c4f8107887d8_31 e
example : tests check_c4f8107887d8_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
