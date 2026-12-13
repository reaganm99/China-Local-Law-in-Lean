import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第四条（节选）　市、县（市）区人民政府其他有关部门在各自的职责范围内对中小企业进行指导和服务，落实有关政策措施。
指定主体实际经办的核对
-/
def check_0463d0d9bf6c_4 : Rule :=
  ⟨"市、县（市）区人民政府其他有关部门", "市、县（市）区人民政府其他有关部门", "在各自的职责范围内对中小企业进行指导和服务，落实有关政策措施", .routine⟩
theorem rule_0463d0d9bf6c_4 (e : Evidence) :
    completed check_0463d0d9bf6c_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_0463d0d9bf6c_4.scope = .yes ∧
    e.identity check_0463d0d9bf6c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0463d0d9bf6c_4.office check_0463d0d9bf6c_4.task = .yes ∧
    e.recorded check_0463d0d9bf6c_4.office check_0463d0d9bf6c_4.task = .yes ∧ routeCheck check_0463d0d9bf6c_4.route e = .yes :=
  completed_iff check_0463d0d9bf6c_4 e
example : tests check_0463d0d9bf6c_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第六条（节选）　市、县（市）区总工会、劳动行政部门、司法行政部门、信访部门、企业代表组织等单位建立劳动争议调解联动工作机制。
指定主体实际经办的核对
-/
def check_64ea01b7d744_6 : Rule :=
  ⟨"市、县（市）区总工会、劳动行政部门、司法行政部门、信访部门、企业代表组织等单位", "市、县（市）区总工会、劳动行政部门、司法行政部门、信访部门、企业代表组织等单位", "建立劳动争议调解联动工作机制", .routine⟩
theorem rule_64ea01b7d744_6 (e : Evidence) :
    completed check_64ea01b7d744_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_64ea01b7d744_6.scope = .yes ∧
    e.identity check_64ea01b7d744_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_64ea01b7d744_6.office check_64ea01b7d744_6.task = .yes ∧
    e.recorded check_64ea01b7d744_6.office check_64ea01b7d744_6.task = .yes ∧ routeCheck check_64ea01b7d744_6.route e = .yes :=
  completed_iff check_64ea01b7d744_6 e
example : tests check_64ea01b7d744_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第二条（节选）　本条例适用本市行政区域内的，依法由有关机关、单位处理的热线诉求办理活动以及热线管理相关工作。
指定主体实际经办的核对
-/
def check_91d11344c4e4_2 : Rule :=
  ⟨"本条例适用本市行政区域内的，依法由", "有关机关、单位", "处理的热线诉求办理活动以及热线管理相关工作", .routine⟩
theorem rule_91d11344c4e4_2 (e : Evidence) :
    completed check_91d11344c4e4_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_91d11344c4e4_2.scope = .yes ∧
    e.identity check_91d11344c4e4_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_91d11344c4e4_2.office check_91d11344c4e4_2.task = .yes ∧
    e.recorded check_91d11344c4e4_2.office check_91d11344c4e4_2.task = .yes ∧ routeCheck check_91d11344c4e4_2.route e = .yes :=
  completed_iff check_91d11344c4e4_2 e
example : tests check_91d11344c4e4_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第五十条（节选）　市人民政府对县（市）区人民政府的科学技术进步工作情况实行目标责任制考核。
指定主体实际经办的核对
-/
def check_fa3276c16b72_50 : Rule :=
  ⟨"市人民政府", "市人民政府", "对县（市）区人民政府的科学技术进步工作情况实行目标责任制考核", .routine⟩
theorem rule_fa3276c16b72_50 (e : Evidence) :
    completed check_fa3276c16b72_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_fa3276c16b72_50.scope = .yes ∧
    e.identity check_fa3276c16b72_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fa3276c16b72_50.office check_fa3276c16b72_50.task = .yes ∧
    e.recorded check_fa3276c16b72_50.office check_fa3276c16b72_50.task = .yes ∧ routeCheck check_fa3276c16b72_50.route e = .yes :=
  completed_iff check_fa3276c16b72_50 e
example : tests check_fa3276c16b72_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十条（节选）　用能单位对在节能工作中取得显著成绩的集体和个人，可从节能效益中提取一定比例的资金给予奖励。
指定主体实际经办的核对
-/
def check_8849bf7d82dd_20 : Rule :=
  ⟨"用能单位", "用能单位", "对在节能工作中取得显著成绩的集体和个人，可从节能效益中提取一定比例的资金给予奖励", .routine⟩
theorem rule_8849bf7d82dd_20 (e : Evidence) :
    completed check_8849bf7d82dd_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_8849bf7d82dd_20.scope = .yes ∧
    e.identity check_8849bf7d82dd_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8849bf7d82dd_20.office check_8849bf7d82dd_20.task = .yes ∧
    e.recorded check_8849bf7d82dd_20.office check_8849bf7d82dd_20.task = .yes ∧ routeCheck check_8849bf7d82dd_20.route e = .yes :=
  completed_iff check_8849bf7d82dd_20 e
example : tests check_8849bf7d82dd_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第十八条（节选）　企业依法纳税，严格遵守国家有关财务、会计制度，按规定向高新区财政、税务和企业管理机构报送会计报表，并接受监督。
指定主体实际经办的核对
-/
def check_6d29969ce931_18 : Rule :=
  ⟨"企业", "企业", "依法纳税，严格遵守国家有关财务、会计制度，按规定向高新区财政、税务和企业管理机构报送会计报表，并接受监督", .routine⟩
theorem rule_6d29969ce931_18 (e : Evidence) :
    completed check_6d29969ce931_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_6d29969ce931_18.scope = .yes ∧
    e.identity check_6d29969ce931_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6d29969ce931_18.office check_6d29969ce931_18.task = .yes ∧
    e.recorded check_6d29969ce931_18.office check_6d29969ce931_18.task = .yes ∧ routeCheck check_6d29969ce931_18.route e = .yes :=
  completed_iff check_6d29969ce931_18 e
example : tests check_6d29969ce931_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
