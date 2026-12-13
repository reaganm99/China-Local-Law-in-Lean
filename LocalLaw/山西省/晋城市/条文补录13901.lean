import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第七十四条（节选）　市人民代表大会常务委员会对法规作出的立法解释，同法规具有同等的法律效力。
指定主体实际经办的核对
-/
def check_a4984693d1e8_74 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "对法规作出的立法解释，同法规具有同等的法律效力", .routine⟩
theorem rule_a4984693d1e8_74 (e : Evidence) :
    completed check_a4984693d1e8_74 e = true ↔ e.sameMatter = true ∧ e.conditions check_a4984693d1e8_74.scope = .yes ∧
    e.identity check_a4984693d1e8_74.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a4984693d1e8_74.office check_a4984693d1e8_74.task = .yes ∧
    e.recorded check_a4984693d1e8_74.office check_a4984693d1e8_74.task = .yes ∧ routeCheck check_a4984693d1e8_74.route e = .yes :=
  completed_iff check_a4984693d1e8_74 e
example : tests check_a4984693d1e8_74 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第五条（节选）　市、县（市、区）人民政府环境保护主管部门对本行政区域大气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_4a6dbf91c731_5 : Rule :=
  ⟨"市、县（市、区）人民政府环境保护主管部门", "市、县（市、区）人民政府环境保护主管部门", "对本行政区域大气污染防治工作实施统一监督管理", .routine⟩
theorem rule_4a6dbf91c731_5 (e : Evidence) :
    completed check_4a6dbf91c731_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4a6dbf91c731_5.scope = .yes ∧
    e.identity check_4a6dbf91c731_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4a6dbf91c731_5.office check_4a6dbf91c731_5.task = .yes ∧
    e.recorded check_4a6dbf91c731_5.office check_4a6dbf91c731_5.task = .yes ∧ routeCheck check_4a6dbf91c731_5.route e = .yes :=
  completed_iff check_4a6dbf91c731_5 e
example : tests check_4a6dbf91c731_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第六条（节选）　文化和旅游主管部门负责民宿发展统筹协调日常工作，宣传贯彻相关服务标准，开展等级评定，指导开展经营管理业务培训。
指定主体实际经办的核对
-/
def check_2f93ba61a67d_6 : Rule :=
  ⟨"文化和旅游主管部门", "文化和旅游主管部门", "负责民宿发展统筹协调日常工作，宣传贯彻相关服务标准，开展等级评定，指导开展经营管理业务培训", .routine⟩
theorem rule_2f93ba61a67d_6 (e : Evidence) :
    completed check_2f93ba61a67d_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_2f93ba61a67d_6.scope = .yes ∧
    e.identity check_2f93ba61a67d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2f93ba61a67d_6.office check_2f93ba61a67d_6.task = .yes ∧
    e.recorded check_2f93ba61a67d_6.office check_2f93ba61a67d_6.task = .yes ∧ routeCheck check_2f93ba61a67d_6.route e = .yes :=
  completed_iff check_2f93ba61a67d_6 e
example : tests check_2f93ba61a67d_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第十六条（节选）　市人民政府按照省人民政府及其有关部门编制的山西省沁河流域生态保护与修复相关规划，编制本市沁河流域生态保护与修复规划，并向社会公开。
指定主体实际经办的核对
-/
def check_597826c4111f_16 : Rule :=
  ⟨"市人民政府", "市人民政府", "按照省人民政府及其有关部门编制的山西省沁河流域生态保护与修复相关规划，编制本市沁河流域生态保护与修复规划，并向社会公开", .routine⟩
theorem rule_597826c4111f_16 (e : Evidence) :
    completed check_597826c4111f_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_597826c4111f_16.scope = .yes ∧
    e.identity check_597826c4111f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_597826c4111f_16.office check_597826c4111f_16.task = .yes ∧
    e.recorded check_597826c4111f_16.office check_597826c4111f_16.task = .yes ∧ routeCheck check_597826c4111f_16.route e = .yes :=
  completed_iff check_597826c4111f_16 e
example : tests check_597826c4111f_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十六条（节选）　市、县（市、区）水行政主管部门依法划定河湖和水利工程管理与保护范围。
指定主体实际经办的核对
-/
def check_597826c4111f_36 : Rule :=
  ⟨"市、县（市、区）水行政主管部门", "市、县（市、区）水行政主管部门", "依法划定河湖和水利工程管理与保护范围", .routine⟩
theorem rule_597826c4111f_36 (e : Evidence) :
    completed check_597826c4111f_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_597826c4111f_36.scope = .yes ∧
    e.identity check_597826c4111f_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_597826c4111f_36.office check_597826c4111f_36.task = .yes ∧
    e.recorded check_597826c4111f_36.office check_597826c4111f_36.task = .yes ∧ routeCheck check_597826c4111f_36.route e = .yes :=
  completed_iff check_597826c4111f_36 e
example : tests check_597826c4111f_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
