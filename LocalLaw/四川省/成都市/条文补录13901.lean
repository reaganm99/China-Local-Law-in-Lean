import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《成都市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a759437f90898
原文节选
第七条（节选）　鼓励本市会展业行业组织制定行业服务规范，建立会展业评估体系，加强信用建设，开展会展业人才培训，协助引进品牌会展企业和会展项目，调解会展活动纠纷，引导行业规范运营，推动行业公平竞争、有序发展。
指定主体实际经办的核对
-/
def check_4043a63a668d_7 : Rule :=
  ⟨"鼓励本市会展业行业组织", "鼓励本市会展业行业组织", "制定行业服务规范，建立会展业评估体系，加强信用建设，开展会展业人才培训，协助引进品牌会展企业和会展项目，调解会展活动纠纷，引导行业规范运营，推动行业公平竞争、有序发展", .routine⟩
theorem rule_4043a63a668d_7 (e : Evidence) :
    completed check_4043a63a668d_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_4043a63a668d_7.scope = .yes ∧
    e.identity check_4043a63a668d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4043a63a668d_7.office check_4043a63a668d_7.task = .yes ∧
    e.recorded check_4043a63a668d_7.office check_4043a63a668d_7.task = .yes ∧ routeCheck check_4043a63a668d_7.route e = .yes :=
  completed_iff check_4043a63a668d_7 e
example : tests check_4043a63a668d_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十四条（节选）　规划主管部门根据相关法律法规和城市设计，划定重点地区建筑高度控制线，确定建筑后退距离，严格控制建筑密度、体量、色彩等要素，塑造和保护重点地区城市天际线和观望龙门山、龙泉山的视域廊道。
指定主体实际经办的核对
-/
def check_9bd4cf5abcf3_24 : Rule :=
  ⟨"规划主管部门", "规划主管部门", "根据相关法律法规和城市设计，划定重点地区建筑高度控制线，确定建筑后退距离，严格控制建筑密度、体量、色彩等要素，塑造和保护重点地区城市天际线和观望龙门山、龙泉山的视域廊道", .routine⟩
theorem rule_9bd4cf5abcf3_24 (e : Evidence) :
    completed check_9bd4cf5abcf3_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_9bd4cf5abcf3_24.scope = .yes ∧
    e.identity check_9bd4cf5abcf3_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9bd4cf5abcf3_24.office check_9bd4cf5abcf3_24.task = .yes ∧
    e.recorded check_9bd4cf5abcf3_24.office check_9bd4cf5abcf3_24.task = .yes ∧ routeCheck check_9bd4cf5abcf3_24.route e = .yes :=
  completed_iff check_9bd4cf5abcf3_24 e
example : tests check_9bd4cf5abcf3_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第五条（节选）　生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_e5d34c41c2db_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_e5d34c41c2db_5 (e : Evidence) :
    completed check_e5d34c41c2db_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_e5d34c41c2db_5.scope = .yes ∧
    e.identity check_e5d34c41c2db_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e5d34c41c2db_5.office check_e5d34c41c2db_5.task = .yes ∧
    e.recorded check_e5d34c41c2db_5.office check_e5d34c41c2db_5.task = .yes ∧ routeCheck check_e5d34c41c2db_5.route e = .yes :=
  completed_iff check_e5d34c41c2db_5 e
example : tests check_e5d34c41c2db_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二十八条（节选）　机关、事业单位在招聘、招生中，同等条件下优先录用、录取优秀志愿者。
指定主体实际经办的核对
-/
def check_f8cb3d6c8e7b_28 : Rule :=
  ⟨"机关、事业单位", "机关、事业单位", "在招聘、招生中，同等条件下优先录用、录取优秀志愿者", .routine⟩
theorem rule_f8cb3d6c8e7b_28 (e : Evidence) :
    completed check_f8cb3d6c8e7b_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_f8cb3d6c8e7b_28.scope = .yes ∧
    e.identity check_f8cb3d6c8e7b_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f8cb3d6c8e7b_28.office check_f8cb3d6c8e7b_28.task = .yes ∧
    e.recorded check_f8cb3d6c8e7b_28.office check_f8cb3d6c8e7b_28.task = .yes ∧ routeCheck check_f8cb3d6c8e7b_28.route e = .yes :=
  completed_iff check_f8cb3d6c8e7b_28 e
example : tests check_f8cb3d6c8e7b_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第五条（节选）　区（市）县住建主管部门按照职责分工负责辖区内房屋使用安全的监督管理工作。
指定主体实际经办的核对
-/
def check_fdf4e9e1e583_5 : Rule :=
  ⟨"区（市）县住建主管部门", "区（市）县住建主管部门", "按照职责分工负责辖区内房屋使用安全的监督管理工作", .routine⟩
theorem rule_fdf4e9e1e583_5 (e : Evidence) :
    completed check_fdf4e9e1e583_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_fdf4e9e1e583_5.scope = .yes ∧
    e.identity check_fdf4e9e1e583_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fdf4e9e1e583_5.office check_fdf4e9e1e583_5.task = .yes ∧
    e.recorded check_fdf4e9e1e583_5.office check_fdf4e9e1e583_5.task = .yes ∧ routeCheck check_fdf4e9e1e583_5.route e = .yes :=
  completed_iff check_fdf4e9e1e583_5 e
example : tests check_fdf4e9e1e583_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第三十五条（节选）　鼓励企业事业单位和其他生产经营者根据环境安全的需要，投保环境污染责任保险。
指定主体实际经办的核对
-/
def check_709a0cf85ff7_35 : Rule :=
  ⟨"鼓励企业事业单位和其他生产经营者", "鼓励企业事业单位和其他生产经营者", "根据环境安全的需要，投保环境污染责任保险", .routine⟩
theorem rule_709a0cf85ff7_35 (e : Evidence) :
    completed check_709a0cf85ff7_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_709a0cf85ff7_35.scope = .yes ∧
    e.identity check_709a0cf85ff7_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_709a0cf85ff7_35.office check_709a0cf85ff7_35.task = .yes ∧
    e.recorded check_709a0cf85ff7_35.office check_709a0cf85ff7_35.task = .yes ∧ routeCheck check_709a0cf85ff7_35.route e = .yes :=
  completed_iff check_709a0cf85ff7_35 e
example : tests check_709a0cf85ff7_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第二十二条（节选）　司法行政主管部门对各单位法制宣传教育计划落实情况实行年度考核。
指定主体实际经办的核对
-/
def check_f7b7ac4345d5_22 : Rule :=
  ⟨"司法行政主管部门", "司法行政主管部门", "对各单位法制宣传教育计划落实情况实行年度考核", .routine⟩
theorem rule_f7b7ac4345d5_22 (e : Evidence) :
    completed check_f7b7ac4345d5_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_f7b7ac4345d5_22.scope = .yes ∧
    e.identity check_f7b7ac4345d5_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f7b7ac4345d5_22.office check_f7b7ac4345d5_22.task = .yes ∧
    e.recorded check_f7b7ac4345d5_22.office check_f7b7ac4345d5_22.task = .yes ∧ routeCheck check_f7b7ac4345d5_22.route e = .yes :=
  completed_iff check_f7b7ac4345d5_22 e
example : tests check_f7b7ac4345d5_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第七条（节选）　定点销售的具体办法由区（市）县人民政府依照有关规定制定。
指定主体实际经办的核对
-/
def check_700df2560ef4_7 : Rule :=
  ⟨"定点销售的具体办法由", "区（市）县人民政府", "依照有关规定制定", .routine⟩
theorem rule_700df2560ef4_7 (e : Evidence) :
    completed check_700df2560ef4_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_700df2560ef4_7.scope = .yes ∧
    e.identity check_700df2560ef4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_700df2560ef4_7.office check_700df2560ef4_7.task = .yes ∧
    e.recorded check_700df2560ef4_7.office check_700df2560ef4_7.task = .yes ∧ routeCheck check_700df2560ef4_7.route e = .yes :=
  completed_iff check_700df2560ef4_7 e
example : tests check_700df2560ef4_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167aa9e63991fe4
原文节选
第八条（节选）　本规定由市和区（市）县人民政府组织实施。
指定主体实际经办的核对
-/
def check_700df2560ef4_8 : Rule :=
  ⟨"本规定由", "市和区（市）县人民政府", "组织实施", .routine⟩
theorem rule_700df2560ef4_8 (e : Evidence) :
    completed check_700df2560ef4_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_700df2560ef4_8.scope = .yes ∧
    e.identity check_700df2560ef4_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_700df2560ef4_8.office check_700df2560ef4_8.task = .yes ∧
    e.recorded check_700df2560ef4_8.office check_700df2560ef4_8.task = .yes ∧ routeCheck check_700df2560ef4_8.route e = .yes :=
  completed_iff check_700df2560ef4_8 e
example : tests check_700df2560ef4_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第四条（节选）　市和区（市）县人民政府统一领导、协调本行政区域内的食用农产品质量安全工作，将食用农产品质量安全管理工作纳入本级国民经济和社会发展规划，安排专项资金，并采取措施，建立健全食用农产品质量安全服务体系，提高食用农产品质量安全水平。
指定主体实际经办的核对
-/
def check_1c42001855f0_4 : Rule :=
  ⟨"市和区（市）县人民政府", "市和区（市）县人民政府", "统一领导、协调本行政区域内的食用农产品质量安全工作，将食用农产品质量安全管理工作纳入本级国民经济和社会发展规划，安排专项资金，并采取措施，建立健全食用农产品质量安全服务体系，提高食用农产品质量安全水平", .routine⟩
theorem rule_1c42001855f0_4 (e : Evidence) :
    completed check_1c42001855f0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_1c42001855f0_4.scope = .yes ∧
    e.identity check_1c42001855f0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1c42001855f0_4.office check_1c42001855f0_4.task = .yes ∧
    e.recorded check_1c42001855f0_4.office check_1c42001855f0_4.task = .yes ∧ routeCheck check_1c42001855f0_4.route e = .yes :=
  completed_iff check_1c42001855f0_4 e
example : tests check_1c42001855f0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
