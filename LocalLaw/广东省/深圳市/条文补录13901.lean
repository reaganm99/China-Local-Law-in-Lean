import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第四十三条（节选）　市、区、街道总工会机关工作人员，按照国家规定参照公务员管理的，其有关费用按照有关规定由财政负担。
指定主体实际经办的核对
-/
def check_9e380eab44db_43 : Rule :=
  ⟨"市、区、街道总工会机关工作人员，按照国家规定参照公务员管理的，其有关费用按照有关规定由", "财政", "负担", .routine⟩
theorem rule_9e380eab44db_43 (e : Evidence) :
    completed check_9e380eab44db_43 e = true ↔ e.sameMatter = true ∧ e.conditions check_9e380eab44db_43.scope = .yes ∧
    e.identity check_9e380eab44db_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9e380eab44db_43.office check_9e380eab44db_43.task = .yes ∧
    e.recorded check_9e380eab44db_43.office check_9e380eab44db_43.task = .yes ∧ routeCheck check_9e380eab44db_43.route e = .yes :=
  completed_iff check_9e380eab44db_43 e
example : tests check_9e380eab44db_43 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第五十六条（节选）　本办法规定设立工会工作委员会、实行工会干部工作考核制度和岗位津贴制度、设立职工权益保障资金等具体办法，由市总工会在本办法施行之日起十二个月内另行制定。
指定主体实际经办的核对
-/
def check_9e380eab44db_56 : Rule :=
  ⟨"本办法规定设立工会工作委员会、实行工会干部工作考核制度和岗位津贴制度、设立职工权益保障资金等具体办法，由", "市总工会", "在本办法施行之日起十二个月内另行制定", .routine⟩
theorem rule_9e380eab44db_56 (e : Evidence) :
    completed check_9e380eab44db_56 e = true ↔ e.sameMatter = true ∧ e.conditions check_9e380eab44db_56.scope = .yes ∧
    e.identity check_9e380eab44db_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9e380eab44db_56.office check_9e380eab44db_56.task = .yes ∧
    e.recorded check_9e380eab44db_56.office check_9e380eab44db_56.task = .yes ∧ routeCheck check_9e380eab44db_56.route e = .yes :=
  completed_iff check_9e380eab44db_56 e
example : tests check_9e380eab44db_56 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第三条（节选）　市、区人大常委会组织执法检查组开展执法检查工作。
指定主体实际经办的核对
-/
def check_8fc50242d53c_3 : Rule :=
  ⟨"市、区人大常委会", "市、区人大常委会", "组织执法检查组开展执法检查工作", .routine⟩
theorem rule_8fc50242d53c_3 (e : Evidence) :
    completed check_8fc50242d53c_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fc50242d53c_3.scope = .yes ∧
    e.identity check_8fc50242d53c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fc50242d53c_3.office check_8fc50242d53c_3.task = .yes ∧
    e.recorded check_8fc50242d53c_3.office check_8fc50242d53c_3.task = .yes ∧ routeCheck check_8fc50242d53c_3.route e = .yes :=
  completed_iff check_8fc50242d53c_3 e
example : tests check_8fc50242d53c_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《深圳市市、区人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741f50ce436c7c
原文节选
第七条（节选）　执法检查计划草案由市、区人大常委会办公厅（室）组织专门委员会或者工作机构编制。
指定主体实际经办的核对
-/
def check_8fc50242d53c_7 : Rule :=
  ⟨"执法检查计划草案由", "市、区人大常委会办公厅（室）组织专门委员会或者工作机构", "编制", .routine⟩
theorem rule_8fc50242d53c_7 (e : Evidence) :
    completed check_8fc50242d53c_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8fc50242d53c_7.scope = .yes ∧
    e.identity check_8fc50242d53c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8fc50242d53c_7.office check_8fc50242d53c_7.task = .yes ∧
    e.recorded check_8fc50242d53c_7.office check_8fc50242d53c_7.task = .yes ∧ routeCheck check_8fc50242d53c_7.route e = .yes :=
  completed_iff check_8fc50242d53c_7 e
example : tests check_8fc50242d53c_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第十九条（节选）　政府根据残疾人的身体健康状况和就业愿望，组织其进行职业训练。
指定主体实际经办的核对
-/
def check_7dfff63d680e_19 : Rule :=
  ⟨"政府", "政府", "根据残疾人的身体健康状况和就业愿望，组织其进行职业训练", .routine⟩
theorem rule_7dfff63d680e_19 (e : Evidence) :
    completed check_7dfff63d680e_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_7dfff63d680e_19.scope = .yes ∧
    e.identity check_7dfff63d680e_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7dfff63d680e_19.office check_7dfff63d680e_19.task = .yes ∧
    e.recorded check_7dfff63d680e_19.office check_7dfff63d680e_19.task = .yes ∧ routeCheck check_7dfff63d680e_19.route e = .yes :=
  completed_iff check_7dfff63d680e_19 e
example : tests check_7dfff63d680e_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第六条（节选）　有关部门在其职责范围内配合水务主管部门做好相应的节约用水工作，并在制定行业发展规划时充分考虑先进、科学的节约用水方案和措施。
指定主体实际经办的核对
-/
def check_cbe905faf8ac_6 : Rule :=
  ⟨"有关部门", "有关部门", "在其职责范围内配合水务主管部门做好相应的节约用水工作，并在制定行业发展规划时充分考虑先进、科学的节约用水方案和措施", .routine⟩
theorem rule_cbe905faf8ac_6 (e : Evidence) :
    completed check_cbe905faf8ac_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_cbe905faf8ac_6.scope = .yes ∧
    e.identity check_cbe905faf8ac_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cbe905faf8ac_6.office check_cbe905faf8ac_6.task = .yes ∧
    e.recorded check_cbe905faf8ac_6.office check_cbe905faf8ac_6.task = .yes ∧ routeCheck check_cbe905faf8ac_6.route e = .yes :=
  completed_iff check_cbe905faf8ac_6 e
example : tests check_cbe905faf8ac_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
