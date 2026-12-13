import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第四条（节选）　州、县（市）住房和城乡建设行政主管部门负责本辖区城乡环境卫生管理工作。
指定主体实际经办的核对
-/
def check_6b0da92686d8_4 : Rule :=
  ⟨"州、县（市）住房和城乡建设行政主管部门", "州、县（市）住房和城乡建设行政主管部门", "负责本辖区城乡环境卫生管理工作", .routine⟩
theorem rule_6b0da92686d8_4 (e : Evidence) :
    completed check_6b0da92686d8_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b0da92686d8_4.scope = .yes ∧
    e.identity check_6b0da92686d8_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b0da92686d8_4.office check_6b0da92686d8_4.task = .yes ∧
    e.recorded check_6b0da92686d8_4.office check_6b0da92686d8_4.task = .yes ∧ routeCheck check_6b0da92686d8_4.route e = .yes :=
  completed_iff check_6b0da92686d8_4 e
example : tests check_6b0da92686d8_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第五条（节选）　具体分类与处理办法由各县（市）人民政府制定。
指定主体实际经办的核对
-/
def check_6b0da92686d8_5 : Rule :=
  ⟨"具体分类与处理办法由", "各县（市）人民政府", "制定", .routine⟩
theorem rule_6b0da92686d8_5 (e : Evidence) :
    completed check_6b0da92686d8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b0da92686d8_5.scope = .yes ∧
    e.identity check_6b0da92686d8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b0da92686d8_5.office check_6b0da92686d8_5.task = .yes ∧
    e.recorded check_6b0da92686d8_5.office check_6b0da92686d8_5.task = .yes ∧ routeCheck check_6b0da92686d8_5.route e = .yes :=
  completed_iff check_6b0da92686d8_5 e
example : tests check_6b0da92686d8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《怒江傈僳族自治州城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d
原文节选
第六条（节选）　城市责任区由县（市）人民政府住房和城乡建设行政主管部门负责划定，明确责任单位、责任人。
指定主体实际经办的核对
-/
def check_6b0da92686d8_6 : Rule :=
  ⟨"城市责任区由", "县（市）人民政府住房和城乡建设行政主管部门", "负责划定，明确责任单位、责任人", .routine⟩
theorem rule_6b0da92686d8_6 (e : Evidence) :
    completed check_6b0da92686d8_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_6b0da92686d8_6.scope = .yes ∧
    e.identity check_6b0da92686d8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6b0da92686d8_6.office check_6b0da92686d8_6.task = .yes ∧
    e.recorded check_6b0da92686d8_6.office check_6b0da92686d8_6.task = .yes ∧ routeCheck check_6b0da92686d8_6.route e = .yes :=
  completed_iff check_6b0da92686d8_6 e
example : tests check_6b0da92686d8_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第三条（节选）　怒江美丽公路路域环境的具体范围由州人民政府组织划定，并向社会公布。
指定主体实际经办的核对
-/
def check_c75d590da3b6_3 : Rule :=
  ⟨"怒江美丽公路路域环境的具体范围由", "州人民政府", "组织划定，并向社会公布", .routine⟩
theorem rule_c75d590da3b6_3 (e : Evidence) :
    completed check_c75d590da3b6_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_c75d590da3b6_3.scope = .yes ∧
    e.identity check_c75d590da3b6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c75d590da3b6_3.office check_c75d590da3b6_3.task = .yes ∧
    e.recorded check_c75d590da3b6_3.office check_c75d590da3b6_3.task = .yes ∧ routeCheck check_c75d590da3b6_3.route e = .yes :=
  completed_iff check_c75d590da3b6_3 e
example : tests check_c75d590da3b6_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
原文节选
第五条（节选）　乡镇人民政府、街道办事处按照规定，做好怒江美丽公路路域环境管理相关工作。
指定主体实际经办的核对
-/
def check_c75d590da3b6_5 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "乡镇人民政府、街道办事处", "按照规定，做好怒江美丽公路路域环境管理相关工作", .routine⟩
theorem rule_c75d590da3b6_5 (e : Evidence) :
    completed check_c75d590da3b6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c75d590da3b6_5.scope = .yes ∧
    e.identity check_c75d590da3b6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c75d590da3b6_5.office check_c75d590da3b6_5.task = .yes ∧
    e.recorded check_c75d590da3b6_5.office check_c75d590da3b6_5.task = .yes ∧ routeCheck check_c75d590da3b6_5.route e = .yes :=
  completed_iff check_c75d590da3b6_5 e
example : tests check_c75d590da3b6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
