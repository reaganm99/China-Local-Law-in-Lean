import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第五条（节选）　自治州、县（市）农业农村行政主管部门负责乡村清洁工作的统筹协调、督促指导和监督检查等工作。
指定主体实际经办的核对
-/
def check_9c91266d1792_5 : Rule :=
  ⟨"自治州、县（市）农业农村行政主管部门", "自治州、县（市）农业农村行政主管部门", "负责乡村清洁工作的统筹协调、督促指导和监督检查等工作", .routine⟩
theorem rule_9c91266d1792_5 (e : Evidence) :
    completed check_9c91266d1792_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c91266d1792_5.scope = .yes ∧
    e.identity check_9c91266d1792_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c91266d1792_5.office check_9c91266d1792_5.task = .yes ∧
    e.recorded check_9c91266d1792_5.office check_9c91266d1792_5.task = .yes ∧ routeCheck check_9c91266d1792_5.route e = .yes :=
  completed_iff check_9c91266d1792_5 e
example : tests check_9c91266d1792_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第六条（节选）　乡（镇）人民政府在职责范围内开展古树名木的保护管理工作。
指定主体实际经办的核对
-/
def check_20a2868f4a04_6 : Rule :=
  ⟨"乡（镇）人民政府", "乡（镇）人民政府", "在职责范围内开展古树名木的保护管理工作", .routine⟩
theorem rule_20a2868f4a04_6 (e : Evidence) :
    completed check_20a2868f4a04_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a2868f4a04_6.scope = .yes ∧
    e.identity check_20a2868f4a04_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a2868f4a04_6.office check_20a2868f4a04_6.task = .yes ∧
    e.recorded check_20a2868f4a04_6.office check_20a2868f4a04_6.task = .yes ∧ routeCheck check_20a2868f4a04_6.route e = .yes :=
  completed_iff check_20a2868f4a04_6 e
example : tests check_20a2868f4a04_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第七条（节选）　自治州人民政府对古树名木保护管理有重大贡献的单位和个人按有关规定给予表彰。
指定主体实际经办的核对
-/
def check_20a2868f4a04_7 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "对古树名木保护管理有重大贡献的单位和个人按有关规定给予表彰", .routine⟩
theorem rule_20a2868f4a04_7 (e : Evidence) :
    completed check_20a2868f4a04_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a2868f4a04_7.scope = .yes ∧
    e.identity check_20a2868f4a04_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a2868f4a04_7.office check_20a2868f4a04_7.task = .yes ∧
    e.recorded check_20a2868f4a04_7.office check_20a2868f4a04_7.task = .yes ∧ routeCheck check_20a2868f4a04_7.route e = .yes :=
  completed_iff check_20a2868f4a04_7 e
example : tests check_20a2868f4a04_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第九条（节选）　古树名木鉴定由所在地古树名木行政主管部门按照国家相关规定和技术规范组织专家鉴定。
指定主体实际经办的核对
-/
def check_20a2868f4a04_9 : Rule :=
  ⟨"古树名木鉴定由", "所在地古树名木行政主管部门", "按照国家相关规定和技术规范组织专家鉴定", .routine⟩
theorem rule_20a2868f4a04_9 (e : Evidence) :
    completed check_20a2868f4a04_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a2868f4a04_9.scope = .yes ∧
    e.identity check_20a2868f4a04_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a2868f4a04_9.office check_20a2868f4a04_9.task = .yes ∧
    e.recorded check_20a2868f4a04_9.office check_20a2868f4a04_9.task = .yes ∧ routeCheck check_20a2868f4a04_9.route e = .yes :=
  completed_iff check_20a2868f4a04_9 e
example : tests check_20a2868f4a04_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十二条（节选）　自治州人民政府根据古树名木保护价值或者保护等级给予适当的养护补助。
指定主体实际经办的核对
-/
def check_20a2868f4a04_12 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "根据古树名木保护价值或者保护等级给予适当的养护补助", .routine⟩
theorem rule_20a2868f4a04_12 (e : Evidence) :
    completed check_20a2868f4a04_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a2868f4a04_12.scope = .yes ∧
    e.identity check_20a2868f4a04_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a2868f4a04_12.office check_20a2868f4a04_12.task = .yes ∧
    e.recorded check_20a2868f4a04_12.office check_20a2868f4a04_12.task = .yes ∧ routeCheck check_20a2868f4a04_12.route e = .yes :=
  completed_iff check_20a2868f4a04_12 e
example : tests check_20a2868f4a04_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第二十六条（节选）　自治州人民政府制定古树名木损失评估办法并公布。
指定主体实际经办的核对
-/
def check_20a2868f4a04_26 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "制定古树名木损失评估办法并公布", .routine⟩
theorem rule_20a2868f4a04_26 (e : Evidence) :
    completed check_20a2868f4a04_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_20a2868f4a04_26.scope = .yes ∧
    e.identity check_20a2868f4a04_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_20a2868f4a04_26.office check_20a2868f4a04_26.task = .yes ∧
    e.recorded check_20a2868f4a04_26.office check_20a2868f4a04_26.task = .yes ∧ routeCheck check_20a2868f4a04_26.route e = .yes :=
  completed_iff check_20a2868f4a04_26 e
example : tests check_20a2868f4a04_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十三条（节选）　自治州、县（市）文化主管部门对本级非物质文化遗产项目保护名录中的项目认定代表性传承人。
指定主体实际经办的核对
-/
def check_5ec0b2def8e8_13 : Rule :=
  ⟨"自治州、县（市）文化主管部门", "自治州、县（市）文化主管部门", "对本级非物质文化遗产项目保护名录中的项目认定代表性传承人", .routine⟩
theorem rule_5ec0b2def8e8_13 (e : Evidence) :
    completed check_5ec0b2def8e8_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_5ec0b2def8e8_13.scope = .yes ∧
    e.identity check_5ec0b2def8e8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5ec0b2def8e8_13.office check_5ec0b2def8e8_13.task = .yes ∧
    e.recorded check_5ec0b2def8e8_13.office check_5ec0b2def8e8_13.task = .yes ∧ routeCheck check_5ec0b2def8e8_13.route e = .yes :=
  completed_iff check_5ec0b2def8e8_13 e
example : tests check_5ec0b2def8e8_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十四条（节选）　自治州、县（市）文化主管部门对拟列入本级或者拟推荐为上一级非物质文化遗产代表性项目及其保护责任单位、代表性传承人进行评审后公示，公示期为20日。
指定主体实际经办的核对
-/
def check_5ec0b2def8e8_14 : Rule :=
  ⟨"自治州、县（市）文化主管部门", "自治州、县（市）文化主管部门", "对拟列入本级或者拟推荐为上一级非物质文化遗产代表性项目及其保护责任单位、代表性传承人进行评审后公示，公示期为20日", .routine⟩
theorem rule_5ec0b2def8e8_14 (e : Evidence) :
    completed check_5ec0b2def8e8_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_5ec0b2def8e8_14.scope = .yes ∧
    e.identity check_5ec0b2def8e8_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5ec0b2def8e8_14.office check_5ec0b2def8e8_14.task = .yes ∧
    e.recorded check_5ec0b2def8e8_14.office check_5ec0b2def8e8_14.task = .yes ∧ routeCheck check_5ec0b2def8e8_14.route e = .yes :=
  completed_iff check_5ec0b2def8e8_14 e
example : tests check_5ec0b2def8e8_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十条（节选）　鼓励、支持公民、法人和其他组织建立街区型、庭院式非物质文化遗产保护传承基地、传习馆（所）以及非遗馆等，开展传承传播活动。
指定主体实际经办的核对
-/
def check_5ec0b2def8e8_20 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织", "鼓励、支持公民、法人和其他组织", "建立街区型、庭院式非物质文化遗产保护传承基地、传习馆（所）以及非遗馆等，开展传承传播活动", .routine⟩
theorem rule_5ec0b2def8e8_20 (e : Evidence) :
    completed check_5ec0b2def8e8_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_5ec0b2def8e8_20.scope = .yes ∧
    e.identity check_5ec0b2def8e8_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5ec0b2def8e8_20.office check_5ec0b2def8e8_20.task = .yes ∧
    e.recorded check_5ec0b2def8e8_20.office check_5ec0b2def8e8_20.task = .yes ∧ routeCheck check_5ec0b2def8e8_20.route e = .yes :=
  completed_iff check_5ec0b2def8e8_20 e
example : tests check_5ec0b2def8e8_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十七条（节选）　民族文化生态保护区按照程序逐级申报，报有审批权限的人民政府批准公布，由所在地县（市）人民政府进行管理和整体性保护。
指定主体实际经办的核对
-/
def check_5ec0b2def8e8_27 : Rule :=
  ⟨"民族文化生态保护区按照程序逐级申报，报有审批权限的人民政府批准公布，由", "所在地县（市）人民政府", "进行管理和整体性保护", .routine⟩
theorem rule_5ec0b2def8e8_27 (e : Evidence) :
    completed check_5ec0b2def8e8_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_5ec0b2def8e8_27.scope = .yes ∧
    e.identity check_5ec0b2def8e8_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5ec0b2def8e8_27.office check_5ec0b2def8e8_27.task = .yes ∧
    e.recorded check_5ec0b2def8e8_27.office check_5ec0b2def8e8_27.task = .yes ∧ routeCheck check_5ec0b2def8e8_27.route e = .yes :=
  completed_iff check_5ec0b2def8e8_27 e
example : tests check_5ec0b2def8e8_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二条（节选）　其具体范围由香格里拉市人民政府在城市总体规划中划定。
指定主体实际经办的核对
-/
def check_1d9ccb0f1607_2 : Rule :=
  ⟨"其具体范围由", "香格里拉市人民政府", "在城市总体规划中划定", .routine⟩
theorem rule_1d9ccb0f1607_2 (e : Evidence) :
    completed check_1d9ccb0f1607_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_1d9ccb0f1607_2.scope = .yes ∧
    e.identity check_1d9ccb0f1607_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1d9ccb0f1607_2.office check_1d9ccb0f1607_2.task = .yes ∧
    e.recorded check_1d9ccb0f1607_2.office check_1d9ccb0f1607_2.task = .yes ∧ routeCheck check_1d9ccb0f1607_2.route e = .yes :=
  completed_iff check_1d9ccb0f1607_2 e
example : tests check_1d9ccb0f1607_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
