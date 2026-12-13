import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第五条（节选）　省和市、县、自治县民政部门根据本级人民政府经济社会发展规划和相关规划，会同有关部门按照本行政区域人口、公共服务资源、养老服务需求状况等因素编制养老机构发展规划，合理布局养老机构。
指定主体实际经办的核对
-/
def check_0d894aa28dd8_5 : Rule :=
  ⟨"省和市、县、自治县民政部门", "省和市、县、自治县民政部门", "根据本级人民政府经济社会发展规划和相关规划，会同有关部门按照本行政区域人口、公共服务资源、养老服务需求状况等因素编制养老机构发展规划，合理布局养老机构", .routine⟩
theorem rule_0d894aa28dd8_5 (e : Evidence) :
    completed check_0d894aa28dd8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d894aa28dd8_5.scope = .yes ∧
    e.identity check_0d894aa28dd8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d894aa28dd8_5.office check_0d894aa28dd8_5.task = .yes ∧
    e.recorded check_0d894aa28dd8_5.office check_0d894aa28dd8_5.task = .yes ∧ routeCheck check_0d894aa28dd8_5.route e = .yes :=
  completed_iff check_0d894aa28dd8_5 e
example : tests check_0d894aa28dd8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第二十九条（节选）　养老机构依法享受税费优惠。
指定主体实际经办的核对
-/
def check_0d894aa28dd8_29 : Rule :=
  ⟨"养老机构", "养老机构", "依法享受税费优惠", .routine⟩
theorem rule_0d894aa28dd8_29 (e : Evidence) :
    completed check_0d894aa28dd8_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d894aa28dd8_29.scope = .yes ∧
    e.identity check_0d894aa28dd8_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d894aa28dd8_29.office check_0d894aa28dd8_29.task = .yes ∧
    e.recorded check_0d894aa28dd8_29.office check_0d894aa28dd8_29.task = .yes ∧ routeCheck check_0d894aa28dd8_29.route e = .yes :=
  completed_iff check_0d894aa28dd8_29 e
example : tests check_0d894aa28dd8_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十三条（节选）　不设区的市、市辖区、县、自治县人民代表大会代表的名额由本级人民代表大会常务委员会根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
指定主体实际经办的核对
-/
def check_0c99e12c1a6d_13 : Rule :=
  ⟨"不设区的市、市辖区、县、自治县人民代表大会代表的名额由", "本级人民代表大会常务委员会", "根据各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配", .routine⟩
theorem rule_0c99e12c1a6d_13 (e : Evidence) :
    completed check_0c99e12c1a6d_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_0c99e12c1a6d_13.scope = .yes ∧
    e.identity check_0c99e12c1a6d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0c99e12c1a6d_13.office check_0c99e12c1a6d_13.task = .yes ∧
    e.recorded check_0c99e12c1a6d_13.office check_0c99e12c1a6d_13.task = .yes ∧ routeCheck check_0c99e12c1a6d_13.route e = .yes :=
  completed_iff check_0c99e12c1a6d_13 e
example : tests check_0c99e12c1a6d_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十四条（节选）　土地权属争议处理生效的调解书和各级人民政府依法作出的决定书是土地登记的依据。
指定主体实际经办的核对
-/
def check_21ef2179a007_44 : Rule :=
  ⟨"土地权属争议处理生效的调解书和各级人民政府", "土地权属争议处理生效的调解书和各级人民政府", "依法作出的决定书是土地登记的依据", .routine⟩
theorem rule_21ef2179a007_44 (e : Evidence) :
    completed check_21ef2179a007_44 e = true ↔ e.sameMatter = true ∧ e.conditions check_21ef2179a007_44.scope = .yes ∧
    e.identity check_21ef2179a007_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_21ef2179a007_44.office check_21ef2179a007_44.task = .yes ∧
    e.recorded check_21ef2179a007_44.office check_21ef2179a007_44.task = .yes ∧ routeCheck check_21ef2179a007_44.route e = .yes :=
  completed_iff check_21ef2179a007_44 e
example : tests check_21ef2179a007_44 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十六条（节选）　年起付标准为全省上年度在岗从业人员年平均工资的百分之二至百分之五，具体标准由省人民政府制定。
指定主体实际经办的核对
-/
def check_42f4603e0bfc_26 : Rule :=
  ⟨"年起付标准为全省上年度在岗从业人员年平均工资的百分之二至百分之五，具体标准由", "省人民政府", "制定", .routine⟩
theorem rule_42f4603e0bfc_26 (e : Evidence) :
    completed check_42f4603e0bfc_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_42f4603e0bfc_26.scope = .yes ∧
    e.identity check_42f4603e0bfc_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_42f4603e0bfc_26.office check_42f4603e0bfc_26.task = .yes ∧
    e.recorded check_42f4603e0bfc_26.office check_42f4603e0bfc_26.task = .yes ∧ routeCheck check_42f4603e0bfc_26.route e = .yes :=
  completed_iff check_42f4603e0bfc_26 e
example : tests check_42f4603e0bfc_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第十二条（节选）　失业保险基金发生收不抵支时，由财政予以补贴。
指定主体实际经办的核对
-/
def check_5be887f8ce9a_12 : Rule :=
  ⟨"失业保险基金发生收不抵支时，由", "财政", "予以补贴", .routine⟩
theorem rule_5be887f8ce9a_12 (e : Evidence) :
    completed check_5be887f8ce9a_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_5be887f8ce9a_12.scope = .yes ∧
    e.identity check_5be887f8ce9a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5be887f8ce9a_12.office check_5be887f8ce9a_12.task = .yes ∧
    e.recorded check_5be887f8ce9a_12.office check_5be887f8ce9a_12.task = .yes ∧ routeCheck check_5be887f8ce9a_12.route e = .yes :=
  completed_iff check_5be887f8ce9a_12 e
example : tests check_5be887f8ce9a_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第十七条（节选）　失业保险金由失业保险经办机构按月核发。
指定主体实际经办的核对
-/
def check_5be887f8ce9a_17 : Rule :=
  ⟨"失业保险金由", "失业保险经办机构", "按月核发", .routine⟩
theorem rule_5be887f8ce9a_17 (e : Evidence) :
    completed check_5be887f8ce9a_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_5be887f8ce9a_17.scope = .yes ∧
    e.identity check_5be887f8ce9a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5be887f8ce9a_17.office check_5be887f8ce9a_17.task = .yes ∧
    e.recorded check_5be887f8ce9a_17.office check_5be887f8ce9a_17.task = .yes ∧ routeCheck check_5be887f8ce9a_17.route e = .yes :=
  completed_iff check_5be887f8ce9a_17 e
example : tests check_5be887f8ce9a_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十五条（节选）　人民调解组织依法调解民间纠纷。
指定主体实际经办的核对
-/
def check_efdd6ec6e3bf_25 : Rule :=
  ⟨"人民调解组织", "人民调解组织", "依法调解民间纠纷", .routine⟩
theorem rule_efdd6ec6e3bf_25 (e : Evidence) :
    completed check_efdd6ec6e3bf_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_efdd6ec6e3bf_25.scope = .yes ∧
    e.identity check_efdd6ec6e3bf_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_efdd6ec6e3bf_25.office check_efdd6ec6e3bf_25.task = .yes ∧
    e.recorded check_efdd6ec6e3bf_25.office check_efdd6ec6e3bf_25.task = .yes ∧ routeCheck check_efdd6ec6e3bf_25.route e = .yes :=
  completed_iff check_efdd6ec6e3bf_25 e
example : tests check_efdd6ec6e3bf_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第五条（节选）　社会团体或者其他组织设立的行业性、专业性人民调解委员会在人民政府司法行政部门指导下，调解特定行业、专业领域的矛盾纠纷。
指定主体实际经办的核对
-/
def check_78e0ec4873ab_5 : Rule :=
  ⟨"社会团体或者其他组织设立的行业性、专业性人民调解委员会", "社会团体或者其他组织设立的行业性、专业性人民调解委员会", "在人民政府司法行政部门指导下，调解特定行业、专业领域的矛盾纠纷", .routine⟩
theorem rule_78e0ec4873ab_5 (e : Evidence) :
    completed check_78e0ec4873ab_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_78e0ec4873ab_5.scope = .yes ∧
    e.identity check_78e0ec4873ab_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78e0ec4873ab_5.office check_78e0ec4873ab_5.task = .yes ∧
    e.recorded check_78e0ec4873ab_5.office check_78e0ec4873ab_5.task = .yes ∧ routeCheck check_78e0ec4873ab_5.route e = .yes :=
  completed_iff check_78e0ec4873ab_5 e
example : tests check_78e0ec4873ab_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第七条（节选）　企业事业单位设立的人民调解委员会委员由职工大会、职工代表大会或者工会组织推选产生。
指定主体实际经办的核对
-/
def check_78e0ec4873ab_7 : Rule :=
  ⟨"企业事业单位设立的人民调解委员会委员由", "职工大会、职工代表大会或者工会", "组织推选产生", .routine⟩
theorem rule_78e0ec4873ab_7 (e : Evidence) :
    completed check_78e0ec4873ab_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_78e0ec4873ab_7.scope = .yes ∧
    e.identity check_78e0ec4873ab_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_78e0ec4873ab_7.office check_78e0ec4873ab_7.task = .yes ∧
    e.recorded check_78e0ec4873ab_7.office check_78e0ec4873ab_7.task = .yes ∧ routeCheck check_78e0ec4873ab_7.route e = .yes :=
  completed_iff check_78e0ec4873ab_7 e
example : tests check_78e0ec4873ab_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十六条（节选）　人大常委会对本行政区域内依法行使管理职能的垂直管理部门执行法律、法规的情况进行执法检查，保证法律、法规在本行政区域的遵守和执行。
指定主体实际经办的核对
-/
def check_2bb9efee1002_26 : Rule :=
  ⟨"人大常委会", "人大常委会", "对本行政区域内依法行使管理职能的垂直管理部门执行法律、法规的情况进行执法检查，保证法律、法规在本行政区域的遵守和执行", .routine⟩
theorem rule_2bb9efee1002_26 (e : Evidence) :
    completed check_2bb9efee1002_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_2bb9efee1002_26.scope = .yes ∧
    e.identity check_2bb9efee1002_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2bb9efee1002_26.office check_2bb9efee1002_26.task = .yes ∧
    e.recorded check_2bb9efee1002_26.office check_2bb9efee1002_26.task = .yes ∧ routeCheck check_2bb9efee1002_26.route e = .yes :=
  completed_iff check_2bb9efee1002_26 e
example : tests check_2bb9efee1002_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ec962acc114e
原文节选
第十条（节选）　省和市、县、自治县财政设立并安排少数民族发展资金和民族工作经费。
指定主体实际经办的核对
-/
def check_682abff5c0bc_10 : Rule :=
  ⟨"省和市、县、自治县财政", "省和市、县、自治县财政", "设立并安排少数民族发展资金和民族工作经费", .routine⟩
theorem rule_682abff5c0bc_10 (e : Evidence) :
    completed check_682abff5c0bc_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_682abff5c0bc_10.scope = .yes ∧
    e.identity check_682abff5c0bc_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_682abff5c0bc_10.office check_682abff5c0bc_10.task = .yes ∧
    e.recorded check_682abff5c0bc_10.office check_682abff5c0bc_10.task = .yes ∧ routeCheck check_682abff5c0bc_10.route e = .yes :=
  completed_iff check_682abff5c0bc_10 e
example : tests check_682abff5c0bc_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第十条（节选）　渔政渔港监督管理机构根据需要配备检查船艇、车辆、通讯监测设备。
指定主体实际经办的核对
-/
def check_0e1f08581592_10 : Rule :=
  ⟨"渔政渔港监督管理机构", "渔政渔港监督管理机构", "根据需要配备检查船艇、车辆、通讯监测设备", .routine⟩
theorem rule_0e1f08581592_10 (e : Evidence) :
    completed check_0e1f08581592_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_0e1f08581592_10.scope = .yes ∧
    e.identity check_0e1f08581592_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0e1f08581592_10.office check_0e1f08581592_10.task = .yes ∧
    e.recorded check_0e1f08581592_10.office check_0e1f08581592_10.task = .yes ∧ routeCheck check_0e1f08581592_10.route e = .yes :=
  completed_iff check_0e1f08581592_10 e
example : tests check_0e1f08581592_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第八条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议或提请任命的机关组织。
指定主体实际经办的核对
-/
def check_facf029d0343_8 : Rule :=
  ⟨"宣誓仪式由", "省人民代表大会常务委员会主任会议或提请任命的机关", "组织", .routine⟩
theorem rule_facf029d0343_8 (e : Evidence) :
    completed check_facf029d0343_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_facf029d0343_8.scope = .yes ∧
    e.identity check_facf029d0343_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_facf029d0343_8.office check_facf029d0343_8.task = .yes ∧
    e.recorded check_facf029d0343_8.office check_facf029d0343_8.task = .yes ∧ routeCheck check_facf029d0343_8.route e = .yes :=
  completed_iff check_facf029d0343_8 e
example : tests check_facf029d0343_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第九条（节选）　宣誓仪式由设区的市人民代表大会常务委员会主任会议或提请任命的机关组织。
指定主体实际经办的核对
-/
def check_facf029d0343_9 : Rule :=
  ⟨"宣誓仪式由", "设区的市人民代表大会常务委员会主任会议或提请任命的机关", "组织", .routine⟩
theorem rule_facf029d0343_9 (e : Evidence) :
    completed check_facf029d0343_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_facf029d0343_9.scope = .yes ∧
    e.identity check_facf029d0343_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_facf029d0343_9.office check_facf029d0343_9.task = .yes ∧
    e.recorded check_facf029d0343_9.office check_facf029d0343_9.task = .yes ∧ routeCheck check_facf029d0343_9.route e = .yes :=
  completed_iff check_facf029d0343_9 e
example : tests check_facf029d0343_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十一条（节选）　审计机关对本级人民政府和上一级审计机关负责并报告工作，审计业务以上一级审计机关领导为主。
指定主体实际经办的核对
-/
def check_c1ad6430e66b_11 : Rule :=
  ⟨"审计机关", "审计机关", "对本级人民政府和上一级审计机关负责并报告工作，审计业务以上一级审计机关领导为主", .routine⟩
theorem rule_c1ad6430e66b_11 (e : Evidence) :
    completed check_c1ad6430e66b_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1ad6430e66b_11.scope = .yes ∧
    e.identity check_c1ad6430e66b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1ad6430e66b_11.office check_c1ad6430e66b_11.task = .yes ∧
    e.recorded check_c1ad6430e66b_11.office check_c1ad6430e66b_11.task = .yes ∧ routeCheck check_c1ad6430e66b_11.route e = .yes :=
  completed_iff check_c1ad6430e66b_11 e
example : tests check_c1ad6430e66b_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十六条（节选）　审计机关对地方国有及国有资本占控股地位或者主导地位的企业和金融机构的资产、负债、损益以及经营绩效，进行审计监督。
指定主体实际经办的核对
-/
def check_c1ad6430e66b_36 : Rule :=
  ⟨"审计机关", "审计机关", "对地方国有及国有资本占控股地位或者主导地位的企业和金融机构的资产、负债、损益以及经营绩效，进行审计监督", .routine⟩
theorem rule_c1ad6430e66b_36 (e : Evidence) :
    completed check_c1ad6430e66b_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1ad6430e66b_36.scope = .yes ∧
    e.identity check_c1ad6430e66b_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1ad6430e66b_36.office check_c1ad6430e66b_36.task = .yes ∧
    e.recorded check_c1ad6430e66b_36.office check_c1ad6430e66b_36.task = .yes ∧ routeCheck check_c1ad6430e66b_36.route e = .yes :=
  completed_iff check_c1ad6430e66b_36 e
example : tests check_c1ad6430e66b_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十七条（节选）　审计机关对农业、扶贫等专项资金财务收支的真实、合法、效益以及相关法律、法规和政策执行情况，进行审计监督。
指定主体实际经办的核对
-/
def check_c1ad6430e66b_47 : Rule :=
  ⟨"审计机关", "审计机关", "对农业、扶贫等专项资金财务收支的真实、合法、效益以及相关法律、法规和政策执行情况，进行审计监督", .routine⟩
theorem rule_c1ad6430e66b_47 (e : Evidence) :
    completed check_c1ad6430e66b_47 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1ad6430e66b_47.scope = .yes ∧
    e.identity check_c1ad6430e66b_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1ad6430e66b_47.office check_c1ad6430e66b_47.task = .yes ∧
    e.recorded check_c1ad6430e66b_47.office check_c1ad6430e66b_47.task = .yes ∧ routeCheck check_c1ad6430e66b_47.route e = .yes :=
  completed_iff check_c1ad6430e66b_47 e
example : tests check_c1ad6430e66b_47 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十八条（节选）　审计机关对自然、旅游资源开发利用以及国有土地使用权、海域使用权、采矿权的出让等经济活动，进行审计监督。
指定主体实际经办的核对
-/
def check_c1ad6430e66b_48 : Rule :=
  ⟨"审计机关", "审计机关", "对自然、旅游资源开发利用以及国有土地使用权、海域使用权、采矿权的出让等经济活动，进行审计监督", .routine⟩
theorem rule_c1ad6430e66b_48 (e : Evidence) :
    completed check_c1ad6430e66b_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1ad6430e66b_48.scope = .yes ∧
    e.identity check_c1ad6430e66b_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1ad6430e66b_48.office check_c1ad6430e66b_48.task = .yes ∧
    e.recorded check_c1ad6430e66b_48.office check_c1ad6430e66b_48.task = .yes ∧ routeCheck check_c1ad6430e66b_48.route e = .yes :=
  completed_iff check_c1ad6430e66b_48 e
example : tests check_c1ad6430e66b_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第四十九条（节选）　审计机关对环境保护、生态建设和污染防治等经济活动，进行审计监督。
指定主体实际经办的核对
-/
def check_c1ad6430e66b_49 : Rule :=
  ⟨"审计机关", "审计机关", "对环境保护、生态建设和污染防治等经济活动，进行审计监督", .routine⟩
theorem rule_c1ad6430e66b_49 (e : Evidence) :
    completed check_c1ad6430e66b_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1ad6430e66b_49.scope = .yes ∧
    e.identity check_c1ad6430e66b_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1ad6430e66b_49.office check_c1ad6430e66b_49.task = .yes ∧
    e.recorded check_c1ad6430e66b_49.office check_c1ad6430e66b_49.task = .yes ∧ routeCheck check_c1ad6430e66b_49.route e = .yes :=
  completed_iff check_c1ad6430e66b_49 e
example : tests check_c1ad6430e66b_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第五十条（节选）　审计机关对与本条例第四十八条、第四十九条经济活动相关的资源环境管理法律、法规和政策措施、战略规划执行情况，进行审计监督。
指定主体实际经办的核对
-/
def check_c1ad6430e66b_50 : Rule :=
  ⟨"审计机关", "审计机关", "对与本条例第四十八条、第四十九条经济活动相关的资源环境管理法律、法规和政策措施、战略规划执行情况，进行审计监督", .routine⟩
theorem rule_c1ad6430e66b_50 (e : Evidence) :
    completed check_c1ad6430e66b_50 e = true ↔ e.sameMatter = true ∧ e.conditions check_c1ad6430e66b_50.scope = .yes ∧
    e.identity check_c1ad6430e66b_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c1ad6430e66b_50.office check_c1ad6430e66b_50.task = .yes ∧
    e.recorded check_c1ad6430e66b_50.office check_c1ad6430e66b_50.task = .yes ∧ routeCheck check_c1ad6430e66b_50.route e = .yes :=
  completed_iff check_c1ad6430e66b_50 e
example : tests check_c1ad6430e66b_50 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第十七条（节选）　海南省少数民族非物质文化遗产代表性项目的代表性传承人经申请或者推荐，由市、县、自治县人民政府文化主管部门会同同级民族工作部门组织审核，经市、县、自治县人民政府文化主管部门报省人民政府文化主管部门会同省人民政府民族工作部门批准命名。
指定主体共同办理的核对
-/
def check_a301548b3d4d_17 : Rule :=
  ⟨"海南省少数民族非物质文化遗产代表性项目的代表性传承人经申请或者推荐，由", "市、县、自治县人民政府文化主管部门", "会同同级民族工作部门组织审核，经市、县、自治县人民政府文化主管部门报省人民政府文化主管部门会同省人民政府民族工作部门批准命名", .coordination⟩
theorem rule_a301548b3d4d_17 (e : Evidence) :
    completed check_a301548b3d4d_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_a301548b3d4d_17.scope = .yes ∧
    e.identity check_a301548b3d4d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a301548b3d4d_17.office check_a301548b3d4d_17.task = .yes ∧
    e.recorded check_a301548b3d4d_17.office check_a301548b3d4d_17.task = .yes ∧ routeCheck check_a301548b3d4d_17.route e = .yes :=
  completed_iff check_a301548b3d4d_17 e
example : tests check_a301548b3d4d_17 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第五条（节选）　各级志愿服务工作委员会在同级共青团组织设立办公室，负责志愿服务工作委员会日常工作。
指定主体实际经办的核对
-/
def check_6f1dcee04ca7_5 : Rule :=
  ⟨"各级志愿服务工作委员会", "各级志愿服务工作委员会", "在同级共青团组织设立办公室，负责志愿服务工作委员会日常工作", .routine⟩
theorem rule_6f1dcee04ca7_5 (e : Evidence) :
    completed check_6f1dcee04ca7_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6f1dcee04ca7_5.scope = .yes ∧
    e.identity check_6f1dcee04ca7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6f1dcee04ca7_5.office check_6f1dcee04ca7_5.task = .yes ∧
    e.recorded check_6f1dcee04ca7_5.office check_6f1dcee04ca7_5.task = .yes ∧ routeCheck check_6f1dcee04ca7_5.route e = .yes :=
  completed_iff check_6f1dcee04ca7_5 e
example : tests check_6f1dcee04ca7_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二十一条（节选）　省人民政府按照科学规划、合理布局、安全便民、管理可行的原则确定并公布指定通道。
指定主体实际经办的核对
-/
def check_3a76c6a7c110_21 : Rule :=
  ⟨"省人民政府", "省人民政府", "按照科学规划、合理布局、安全便民、管理可行的原则确定并公布指定通道", .routine⟩
theorem rule_3a76c6a7c110_21 (e : Evidence) :
    completed check_3a76c6a7c110_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_3a76c6a7c110_21.scope = .yes ∧
    e.identity check_3a76c6a7c110_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3a76c6a7c110_21.office check_3a76c6a7c110_21.task = .yes ∧
    e.recorded check_3a76c6a7c110_21.office check_3a76c6a7c110_21.task = .yes ∧ routeCheck check_3a76c6a7c110_21.route e = .yes :=
  completed_iff check_3a76c6a7c110_21 e
example : tests check_3a76c6a7c110_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第六条（节选）　省和市、县（区）、自治县人民政府环境保护主管部门或者其他负有水环境保护监督管理职责的部门负责人对本行政区域内水环境损害负直接领导责任。
指定主体实际经办的核对
-/
def check_92329498e39f_6 : Rule :=
  ⟨"省和市、县（区）、自治县人民政府环境保护主管部门或者其他负有水环境保护监督管理职责的部门负责人", "省和市、县（区）、自治县人民政府环境保护主管部门或者其他负有水环境保护监督管理职责的部门负责人", "对本行政区域内水环境损害负直接领导责任", .routine⟩
theorem rule_92329498e39f_6 (e : Evidence) :
    completed check_92329498e39f_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_92329498e39f_6.scope = .yes ∧
    e.identity check_92329498e39f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_92329498e39f_6.office check_92329498e39f_6.task = .yes ∧
    e.recorded check_92329498e39f_6.office check_92329498e39f_6.task = .yes ∧ routeCheck check_92329498e39f_6.route e = .yes :=
  completed_iff check_92329498e39f_6 e
example : tests check_92329498e39f_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第六条（节选）　省人民政府设立省海上搜救机构，为省人民政府的议事协调机构，负责组织、指挥、协调全省海上搜救工作。
指定主体实际经办的核对
-/
def check_40a5c8f5e54a_6 : Rule :=
  ⟨"省人民政府", "省人民政府", "设立省海上搜救机构，为省人民政府的议事协调机构，负责组织、指挥、协调全省海上搜救工作", .routine⟩
theorem rule_40a5c8f5e54a_6 (e : Evidence) :
    completed check_40a5c8f5e54a_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_40a5c8f5e54a_6.scope = .yes ∧
    e.identity check_40a5c8f5e54a_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_40a5c8f5e54a_6.office check_40a5c8f5e54a_6.task = .yes ∧
    e.recorded check_40a5c8f5e54a_6.office check_40a5c8f5e54a_6.task = .yes ∧ routeCheck check_40a5c8f5e54a_6.route e = .yes :=
  completed_iff check_40a5c8f5e54a_6 e
example : tests check_40a5c8f5e54a_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第三十六条（节选）　省人民政府住房和城乡建设主管部门编制农村自建住宅建设绿色技术导则或者设计图集等，免费提供给农户建房参考使用。
指定主体实际经办的核对
-/
def check_6f95e019e52d_36 : Rule :=
  ⟨"省人民政府住房和城乡建设主管部门", "省人民政府住房和城乡建设主管部门", "编制农村自建住宅建设绿色技术导则或者设计图集等，免费提供给农户建房参考使用", .routine⟩
theorem rule_6f95e019e52d_36 (e : Evidence) :
    completed check_6f95e019e52d_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_6f95e019e52d_36.scope = .yes ∧
    e.identity check_6f95e019e52d_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6f95e019e52d_36.office check_6f95e019e52d_36.task = .yes ∧
    e.recorded check_6f95e019e52d_36.office check_6f95e019e52d_36.task = .yes ∧ routeCheck check_6f95e019e52d_36.route e = .yes :=
  completed_iff check_6f95e019e52d_36 e
example : tests check_6f95e019e52d_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第二十三条（节选）　计量行政部门对制造、修理、销售、使用计量器具及计量行为，实行以抽查为主要方式的监督检查制度。
指定主体实际经办的核对
-/
def check_80853f44d315_23 : Rule :=
  ⟨"计量行政部门", "计量行政部门", "对制造、修理、销售、使用计量器具及计量行为，实行以抽查为主要方式的监督检查制度", .routine⟩
theorem rule_80853f44d315_23 (e : Evidence) :
    completed check_80853f44d315_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_80853f44d315_23.scope = .yes ∧
    e.identity check_80853f44d315_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_80853f44d315_23.office check_80853f44d315_23.task = .yes ∧
    e.recorded check_80853f44d315_23.office check_80853f44d315_23.task = .yes ∧ routeCheck check_80853f44d315_23.route e = .yes :=
  completed_iff check_80853f44d315_23 e
example : tests check_80853f44d315_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
