import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第十二条（节选）　承包合同订立后，合同当事人一方或双方要求鉴证的，由乡（镇）承包合同管理部门予以鉴证。
指定主体实际经办的核对
-/
def check_0df572eb6a0a_12 : Rule :=
  ⟨"承包合同订立后，合同当事人一方或双方要求鉴证的，由", "乡（镇）承包合同管理部门", "予以鉴证", .routine⟩
theorem rule_0df572eb6a0a_12 (e : Evidence) :
    completed check_0df572eb6a0a_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_0df572eb6a0a_12.scope = .yes ∧
    e.identity check_0df572eb6a0a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0df572eb6a0a_12.office check_0df572eb6a0a_12.task = .yes ∧
    e.recorded check_0df572eb6a0a_12.office check_0df572eb6a0a_12.task = .yes ∧ routeCheck check_0df572eb6a0a_12.route e = .yes :=
  completed_iff check_0df572eb6a0a_12 e
example : tests check_0df572eb6a0a_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第七条（节选）　乡镇企业依法实行独立核算，自主经营，自负盈亏，自主决定企业的各项生产、经营管理事项。
指定主体实际经办的核对
-/
def check_be3312706a53_7 : Rule :=
  ⟨"乡镇企业", "乡镇企业", "依法实行独立核算，自主经营，自负盈亏，自主决定企业的各项生产、经营管理事项", .routine⟩
theorem rule_be3312706a53_7 (e : Evidence) :
    completed check_be3312706a53_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_be3312706a53_7.scope = .yes ∧
    e.identity check_be3312706a53_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be3312706a53_7.office check_be3312706a53_7.task = .yes ∧
    e.recorded check_be3312706a53_7.office check_be3312706a53_7.task = .yes ∧ routeCheck check_be3312706a53_7.route e = .yes :=
  completed_iff check_be3312706a53_7 e
example : tests check_be3312706a53_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十条（节选）　鼓励乡镇企业开展对外经济技术合作与交流，建设出口商品生产基地，增强出口创汇能力。
指定主体实际经办的核对
-/
def check_be3312706a53_20 : Rule :=
  ⟨"鼓励乡镇企业", "鼓励乡镇企业", "开展对外经济技术合作与交流，建设出口商品生产基地，增强出口创汇能力", .routine⟩
theorem rule_be3312706a53_20 (e : Evidence) :
    completed check_be3312706a53_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_be3312706a53_20.scope = .yes ∧
    e.identity check_be3312706a53_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be3312706a53_20.office check_be3312706a53_20.task = .yes ∧
    e.recorded check_be3312706a53_20.office check_be3312706a53_20.task = .yes ∧ routeCheck check_be3312706a53_20.route e = .yes :=
  completed_iff check_be3312706a53_20 e
example : tests check_be3312706a53_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十五条（节选）　乡镇企业行政管理部门在同级人民政府统计部门指导下，负责对本系统的统计活动进行监督、检查。
指定主体实际经办的核对
-/
def check_be3312706a53_25 : Rule :=
  ⟨"乡镇企业行政管理部门", "乡镇企业行政管理部门", "在同级人民政府统计部门指导下，负责对本系统的统计活动进行监督、检查", .routine⟩
theorem rule_be3312706a53_25 (e : Evidence) :
    completed check_be3312706a53_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_be3312706a53_25.scope = .yes ∧
    e.identity check_be3312706a53_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_be3312706a53_25.office check_be3312706a53_25.task = .yes ∧
    e.recorded check_be3312706a53_25.office check_be3312706a53_25.task = .yes ∧ routeCheck check_be3312706a53_25.route e = .yes :=
  completed_iff check_be3312706a53_25 e
example : tests check_be3312706a53_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十七条（节选）　新发现的遗迹，需要划入保护区域的，由省人民政府批准公布，并对渤海上京遗址保护规划做出相应调整。
指定主体实际经办的核对
-/
def check_65200513a5f1_17 : Rule :=
  ⟨"新发现的遗迹，需要划入保护区域的，由", "省人民政府", "批准公布，并对渤海上京遗址保护规划做出相应调整", .routine⟩
theorem rule_65200513a5f1_17 (e : Evidence) :
    completed check_65200513a5f1_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_65200513a5f1_17.scope = .yes ∧
    e.identity check_65200513a5f1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_65200513a5f1_17.office check_65200513a5f1_17.task = .yes ∧
    e.recorded check_65200513a5f1_17.office check_65200513a5f1_17.task = .yes ∧ routeCheck check_65200513a5f1_17.route e = .yes :=
  completed_iff check_65200513a5f1_17 e
example : tests check_65200513a5f1_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十八条（节选）　城市人民政府对具有特殊丧葬习俗的少数民族妥善安排基地，并采取有效措施加强殡葬管理和作好服务工作。
指定主体实际经办的核对
-/
def check_ffe702c5e8ef_18 : Rule :=
  ⟨"城市人民政府", "城市人民政府", "对具有特殊丧葬习俗的少数民族妥善安排基地，并采取有效措施加强殡葬管理和作好服务工作", .routine⟩
theorem rule_ffe702c5e8ef_18 (e : Evidence) :
    completed check_ffe702c5e8ef_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_ffe702c5e8ef_18.scope = .yes ∧
    e.identity check_ffe702c5e8ef_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ffe702c5e8ef_18.office check_ffe702c5e8ef_18.task = .yes ∧
    e.recorded check_ffe702c5e8ef_18.office check_ffe702c5e8ef_18.task = .yes ∧ routeCheck check_ffe702c5e8ef_18.route e = .yes :=
  completed_iff check_ffe702c5e8ef_18 e
example : tests check_ffe702c5e8ef_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第三十三条（节选）　本条例由省民族事务委员会负责应用解释。
指定主体实际经办的核对
-/
def check_ffe702c5e8ef_33 : Rule :=
  ⟨"本条例由", "省民族事务委员会", "负责应用解释", .routine⟩
theorem rule_ffe702c5e8ef_33 (e : Evidence) :
    completed check_ffe702c5e8ef_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_ffe702c5e8ef_33.scope = .yes ∧
    e.identity check_ffe702c5e8ef_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ffe702c5e8ef_33.office check_ffe702c5e8ef_33.task = .yes ∧
    e.recorded check_ffe702c5e8ef_33.office check_ffe702c5e8ef_33.task = .yes ∧ routeCheck check_ffe702c5e8ef_33.route e = .yes :=
  completed_iff check_ffe702c5e8ef_33 e
example : tests check_ffe702c5e8ef_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十二条（节选）　县（市）、市（行署）需用调剂金，由其社会保险经办机构向同级劳动保障行政部门申请，经上级劳动保障行政部门审核、批准，并经财政部门复核，调剂使用。
指定主体实际经办的核对
-/
def check_fe251720b6fc_22 : Rule :=
  ⟨"县（市）、市（行署）需用调剂金，由", "其社会保险经办机构", "向同级劳动保障行政部门申请，经上级劳动保障行政部门审核、批准，并经财政部门复核，调剂使用", .routine⟩
theorem rule_fe251720b6fc_22 (e : Evidence) :
    completed check_fe251720b6fc_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe251720b6fc_22.scope = .yes ∧
    e.identity check_fe251720b6fc_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe251720b6fc_22.office check_fe251720b6fc_22.task = .yes ∧
    e.recorded check_fe251720b6fc_22.office check_fe251720b6fc_22.task = .yes ∧ routeCheck check_fe251720b6fc_22.route e = .yes :=
  completed_iff check_fe251720b6fc_22 e
example : tests check_fe251720b6fc_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十六条（节选）　失业人员领取失业保险金期间，由其户籍所在地街道办事处或者镇人民政府配合社会保险经办机构进行管理。
指定主体实际经办的核对
-/
def check_fe251720b6fc_36 : Rule :=
  ⟨"失业人员领取失业保险金期间，由", "其户籍所在地街道办事处或者镇人民政府配合社会保险经办机构", "进行管理", .routine⟩
theorem rule_fe251720b6fc_36 (e : Evidence) :
    completed check_fe251720b6fc_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe251720b6fc_36.scope = .yes ∧
    e.identity check_fe251720b6fc_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe251720b6fc_36.office check_fe251720b6fc_36.task = .yes ∧
    e.recorded check_fe251720b6fc_36.office check_fe251720b6fc_36.task = .yes ∧ routeCheck check_fe251720b6fc_36.route e = .yes :=
  completed_iff check_fe251720b6fc_36 e
example : tests check_fe251720b6fc_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第四十条（节选）　失业保险基金实行收支两条线管理，由财政部门、审计机关依法进行监督。
指定主体实际经办的核对
-/
def check_fe251720b6fc_40 : Rule :=
  ⟨"失业保险基金实行收支两条线管理，由", "财政部门、审计机关", "依法进行监督", .routine⟩
theorem rule_fe251720b6fc_40 (e : Evidence) :
    completed check_fe251720b6fc_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_fe251720b6fc_40.scope = .yes ∧
    e.identity check_fe251720b6fc_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fe251720b6fc_40.office check_fe251720b6fc_40.task = .yes ∧
    e.recorded check_fe251720b6fc_40.office check_fe251720b6fc_40.task = .yes ∧ routeCheck check_fe251720b6fc_40.route e = .yes :=
  completed_iff check_fe251720b6fc_40 e
example : tests check_fe251720b6fc_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十六条（节选）　中小学教师的管理、调配和计划、劳动部门安排的自然减员指标的补充，由教育行政部门负责。
指定主体实际经办的核对
-/
def check_32b7abce4e02_16 : Rule :=
  ⟨"中小学教师的管理、调配和计划、劳动部门安排的自然减员指标的补充，由", "教育行政部门", "负责", .routine⟩
theorem rule_32b7abce4e02_16 (e : Evidence) :
    completed check_32b7abce4e02_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_32b7abce4e02_16.scope = .yes ∧
    e.identity check_32b7abce4e02_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32b7abce4e02_16.office check_32b7abce4e02_16.task = .yes ∧
    e.recorded check_32b7abce4e02_16.office check_32b7abce4e02_16.task = .yes ∧ routeCheck check_32b7abce4e02_16.route e = .yes :=
  completed_iff check_32b7abce4e02_16 e
example : tests check_32b7abce4e02_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第十七条（节选）　高中等师范院校毕业生，由教育行政部门统一分配到学校任教，并应首先保证义务教育的需要。
指定主体实际经办的核对
-/
def check_32b7abce4e02_17 : Rule :=
  ⟨"高中等师范院校毕业生，由", "教育行政部门", "统一分配到学校任教，并应首先保证义务教育的需要", .routine⟩
theorem rule_32b7abce4e02_17 (e : Evidence) :
    completed check_32b7abce4e02_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_32b7abce4e02_17.scope = .yes ∧
    e.identity check_32b7abce4e02_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32b7abce4e02_17.office check_32b7abce4e02_17.task = .yes ∧
    e.recorded check_32b7abce4e02_17.office check_32b7abce4e02_17.task = .yes ∧ routeCheck check_32b7abce4e02_17.route e = .yes :=
  completed_iff check_32b7abce4e02_17 e
example : tests check_32b7abce4e02_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国义务教育法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748
原文节选
第三十三条（节选）　财政拨给农村学校的办学经费应实行以乡（镇）为单位包干使用，其不足部分和教育事业发展需要增加的经费，由乡（镇）财政予以解决。
指定主体实际经办的核对
-/
def check_32b7abce4e02_33 : Rule :=
  ⟨"财政拨给农村学校的办学经费应实行以乡（镇）为单位包干使用，其不足部分和教育事业发展需要增加的经费，由", "乡（镇）财政", "予以解决", .routine⟩
theorem rule_32b7abce4e02_33 (e : Evidence) :
    completed check_32b7abce4e02_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_32b7abce4e02_33.scope = .yes ∧
    e.identity check_32b7abce4e02_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32b7abce4e02_33.office check_32b7abce4e02_33.task = .yes ∧
    e.recorded check_32b7abce4e02_33.office check_32b7abce4e02_33.task = .yes ∧ routeCheck check_32b7abce4e02_33.route e = .yes :=
  completed_iff check_32b7abce4e02_33 e
example : tests check_32b7abce4e02_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第三十条（节选）　有关单位及其工作人员在捐赠活动中滥用职权，玩忽职守，徇私舞弊的，由所在单位或其上级部门依照有关规定予以查处。
指定主体实际经办的核对
-/
def check_7cfc5bd2fa3b_30 : Rule :=
  ⟨"有关单位及其工作人员在捐赠活动中滥用职权，玩忽职守，徇私舞弊的，由", "所在单位或其上级部门", "依照有关规定予以查处", .routine⟩
theorem rule_7cfc5bd2fa3b_30 (e : Evidence) :
    completed check_7cfc5bd2fa3b_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_7cfc5bd2fa3b_30.scope = .yes ∧
    e.identity check_7cfc5bd2fa3b_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7cfc5bd2fa3b_30.office check_7cfc5bd2fa3b_30.task = .yes ∧
    e.recorded check_7cfc5bd2fa3b_30.office check_7cfc5bd2fa3b_30.task = .yes ∧ routeCheck check_7cfc5bd2fa3b_30.route e = .yes :=
  completed_iff check_7cfc5bd2fa3b_30 e
example : tests check_7cfc5bd2fa3b_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十六条（节选）　台湾同胞投资企业在本省委托公证机关、会计师事务所、审计师事务所、律师事务所办理有关事宜，享受与本省企业同等待遇。
指定主体实际经办的核对
-/
def check_8c060a090c18_16 : Rule :=
  ⟨"台湾同胞投资企业", "台湾同胞投资企业", "在本省委托公证机关、会计师事务所、审计师事务所、律师事务所办理有关事宜，享受与本省企业同等待遇", .routine⟩
theorem rule_8c060a090c18_16 (e : Evidence) :
    completed check_8c060a090c18_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_8c060a090c18_16.scope = .yes ∧
    e.identity check_8c060a090c18_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8c060a090c18_16.office check_8c060a090c18_16.task = .yes ∧
    e.recorded check_8c060a090c18_16.office check_8c060a090c18_16.task = .yes ∧ routeCheck check_8c060a090c18_16.route e = .yes :=
  completed_iff check_8c060a090c18_16 e
example : tests check_8c060a090c18_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第四条（节选）　居民委员会根据居民居住状况，按照便于居民自治的原则，一般在一百户至七百户的范围内设立。
指定主体实际经办的核对
-/
def check_caba268d0afc_4 : Rule :=
  ⟨"居民委员会", "居民委员会", "根据居民居住状况，按照便于居民自治的原则，一般在一百户至七百户的范围内设立", .routine⟩
theorem rule_caba268d0afc_4 (e : Evidence) :
    completed check_caba268d0afc_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_caba268d0afc_4.scope = .yes ∧
    e.identity check_caba268d0afc_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_caba268d0afc_4.office check_caba268d0afc_4.task = .yes ∧
    e.recorded check_caba268d0afc_4.office check_caba268d0afc_4.task = .yes ∧ routeCheck check_caba268d0afc_4.route e = .yes :=
  completed_iff check_caba268d0afc_4 e
example : tests check_caba268d0afc_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第十二条（节选）　居民委员会选举工作，在街道办事处的指导下，成立居民委员选举委员会，由居民委员会选举委员会主持进行。
指定主体实际经办的核对
-/
def check_caba268d0afc_12 : Rule :=
  ⟨"居民委员会选举工作，在街道办事处的指导下，成立居民委员选举委员会，由", "居民委员会", "选举委员会主持进行", .routine⟩
theorem rule_caba268d0afc_12 (e : Evidence) :
    completed check_caba268d0afc_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_caba268d0afc_12.scope = .yes ∧
    e.identity check_caba268d0afc_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_caba268d0afc_12.office check_caba268d0afc_12.task = .yes ∧
    e.recorded check_caba268d0afc_12.office check_caba268d0afc_12.task = .yes ∧ routeCheck check_caba268d0afc_12.route e = .yes :=
  completed_iff check_caba268d0afc_12 e
example : tests check_caba268d0afc_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十七条（节选）　有关部门和单位要求居民委员会或居民组长协助完成职责范围以外的任务，实行有偿服务，具体办法由省人民政府规定。
指定主体实际经办的核对
-/
def check_caba268d0afc_27 : Rule :=
  ⟨"有关部门和单位要求居民委员会或居民组长协助完成职责范围以外的任务，实行有偿服务，具体办法由", "省人民政府", "规定", .routine⟩
theorem rule_caba268d0afc_27 (e : Evidence) :
    completed check_caba268d0afc_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_caba268d0afc_27.scope = .yes ∧
    e.identity check_caba268d0afc_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_caba268d0afc_27.office check_caba268d0afc_27.task = .yes ∧
    e.recorded check_caba268d0afc_27.office check_caba268d0afc_27.task = .yes ∧ routeCheck check_caba268d0afc_27.route e = .yes :=
  completed_iff check_caba268d0afc_27 e
example : tests check_caba268d0afc_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第二十八条（节选）　本办法由各级人民政府组织实施。
指定主体实际经办的核对
-/
def check_caba268d0afc_28 : Rule :=
  ⟨"本办法由", "各级人民政府", "组织实施", .routine⟩
theorem rule_caba268d0afc_28 (e : Evidence) :
    completed check_caba268d0afc_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_caba268d0afc_28.scope = .yes ∧
    e.identity check_caba268d0afc_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_caba268d0afc_28.office check_caba268d0afc_28.task = .yes ∧
    e.recorded check_caba268d0afc_28.office check_caba268d0afc_28.task = .yes ∧ routeCheck check_caba268d0afc_28.route e = .yes :=
  completed_iff check_caba268d0afc_28 e
example : tests check_caba268d0afc_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十条（节选）　幼儿园、小学和初级中学教师资格由县级教育行政部门认定。
指定主体实际经办的核对
-/
def check_34ed1c097421_10 : Rule :=
  ⟨"幼儿园、小学和初级中学教师资格由", "县级教育行政部门", "认定", .routine⟩
theorem rule_34ed1c097421_10 (e : Evidence) :
    completed check_34ed1c097421_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_34ed1c097421_10.scope = .yes ∧
    e.identity check_34ed1c097421_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34ed1c097421_10.office check_34ed1c097421_10.task = .yes ∧
    e.recorded check_34ed1c097421_10.office check_34ed1c097421_10.task = .yes ∧ routeCheck check_34ed1c097421_10.route e = .yes :=
  completed_iff check_34ed1c097421_10 e
example : tests check_34ed1c097421_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第十五条（节选）　国家举办的学校教师职务的岗位设置与结构比例，应按照国家的有关规定，由省教育行政部门根据学校的层次、类型及其所承担的任务予以确定。
指定主体实际经办的核对
-/
def check_34ed1c097421_15 : Rule :=
  ⟨"国家举办的学校教师职务的岗位设置与结构比例，应按照国家的有关规定，由", "省教育行政部门", "根据学校的层次、类型及其所承担的任务予以确定", .routine⟩
theorem rule_34ed1c097421_15 (e : Evidence) :
    completed check_34ed1c097421_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_34ed1c097421_15.scope = .yes ∧
    e.identity check_34ed1c097421_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34ed1c097421_15.office check_34ed1c097421_15.task = .yes ∧
    e.recorded check_34ed1c097421_15.office check_34ed1c097421_15.task = .yes ∧ routeCheck check_34ed1c097421_15.route e = .yes :=
  completed_iff check_34ed1c097421_15 e
example : tests check_34ed1c097421_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十条（节选）　中等以下各级各类学校教师考核办法，由省教育行政部门制定并组织实施，学校负责考核。
指定主体实际经办的核对
-/
def check_34ed1c097421_20 : Rule :=
  ⟨"中等以下各级各类学校教师考核办法，由", "省教育行政部门", "制定并组织实施，学校负责考核", .routine⟩
theorem rule_34ed1c097421_20 (e : Evidence) :
    completed check_34ed1c097421_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_34ed1c097421_20.scope = .yes ∧
    e.identity check_34ed1c097421_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34ed1c097421_20.office check_34ed1c097421_20.task = .yes ∧
    e.recorded check_34ed1c097421_20.office check_34ed1c097421_20.task = .yes ∧ routeCheck check_34ed1c097421_20.route e = .yes :=
  completed_iff check_34ed1c097421_20 e
example : tests check_34ed1c097421_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十五条（节选）　补贴标准由当地人民政府制定。
指定主体实际经办的核对
-/
def check_34ed1c097421_25 : Rule :=
  ⟨"补贴标准由", "当地人民政府", "制定", .routine⟩
theorem rule_34ed1c097421_25 (e : Evidence) :
    completed check_34ed1c097421_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_34ed1c097421_25.scope = .yes ∧
    e.identity check_34ed1c097421_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_34ed1c097421_25.office check_34ed1c097421_25.task = .yes ∧
    e.recorded check_34ed1c097421_25.office check_34ed1c097421_25.task = .yes ∧ routeCheck check_34ed1c097421_25.route e = .yes :=
  completed_iff check_34ed1c097421_25 e
example : tests check_34ed1c097421_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第七条（节选）　理事会向会员代表大会负责并报告工作。
指定主体实际经办的核对
-/
def check_bc1c7fcb64f3_7 : Rule :=
  ⟨"理事会", "理事会", "向会员代表大会负责并报告工作", .routine⟩
theorem rule_bc1c7fcb64f3_7 (e : Evidence) :
    completed check_bc1c7fcb64f3_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc1c7fcb64f3_7.scope = .yes ∧
    e.identity check_bc1c7fcb64f3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc1c7fcb64f3_7.office check_bc1c7fcb64f3_7.task = .yes ∧
    e.recorded check_bc1c7fcb64f3_7.office check_bc1c7fcb64f3_7.task = .yes ∧ routeCheck check_bc1c7fcb64f3_7.route e = .yes :=
  completed_iff check_bc1c7fcb64f3_7 e
example : tests check_bc1c7fcb64f3_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第二十三条（节选）　本条例由省人民代表大会常务委员会负责解释。
指定主体实际经办的核对
-/
def check_bc1c7fcb64f3_23 : Rule :=
  ⟨"本条例由", "省人民代表大会常务委员会", "负责解释", .routine⟩
theorem rule_bc1c7fcb64f3_23 (e : Evidence) :
    completed check_bc1c7fcb64f3_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc1c7fcb64f3_23.scope = .yes ∧
    e.identity check_bc1c7fcb64f3_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc1c7fcb64f3_23.office check_bc1c7fcb64f3_23.task = .yes ∧
    e.recorded check_bc1c7fcb64f3_23.office check_bc1c7fcb64f3_23.task = .yes ∧ routeCheck check_bc1c7fcb64f3_23.route e = .yes :=
  completed_iff check_bc1c7fcb64f3_23 e
example : tests check_bc1c7fcb64f3_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十条（节选）　审计机关对本级人民政府（行政公署）和上一级审计机关负责并报告工作，审计业务以上级审计机关领导为主。
指定主体实际经办的核对
-/
def check_b8b5bce993c6_10 : Rule :=
  ⟨"审计机关", "审计机关", "对本级人民政府（行政公署）和上一级审计机关负责并报告工作，审计业务以上级审计机关领导为主", .routine⟩
theorem rule_b8b5bce993c6_10 (e : Evidence) :
    completed check_b8b5bce993c6_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_b8b5bce993c6_10.scope = .yes ∧
    e.identity check_b8b5bce993c6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b8b5bce993c6_10.office check_b8b5bce993c6_10.task = .yes ∧
    e.recorded check_b8b5bce993c6_10.office check_b8b5bce993c6_10.task = .yes ∧ routeCheck check_b8b5bce993c6_10.route e = .yes :=
  completed_iff check_b8b5bce993c6_10 e
example : tests check_b8b5bce993c6_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十三条（节选）　审计机关对国际金融组织和外国政府及其金融机构提供的援助、贷款项目财务收支进行审计监督。
指定主体实际经办的核对
-/
def check_b8b5bce993c6_23 : Rule :=
  ⟨"审计机关", "审计机关", "对国际金融组织和外国政府及其金融机构提供的援助、贷款项目财务收支进行审计监督", .routine⟩
theorem rule_b8b5bce993c6_23 (e : Evidence) :
    completed check_b8b5bce993c6_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_b8b5bce993c6_23.scope = .yes ∧
    e.identity check_b8b5bce993c6_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b8b5bce993c6_23.office check_b8b5bce993c6_23.task = .yes ∧
    e.recorded check_b8b5bce993c6_23.office check_b8b5bce993c6_23.task = .yes ∧ routeCheck check_b8b5bce993c6_23.route e = .yes :=
  completed_iff check_b8b5bce993c6_23 e
example : tests check_b8b5bce993c6_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五十三条（节选）　打击报复、陷害审计人员和检举揭发人员的，依法由有关部门予以处理。
指定主体实际经办的核对
-/
def check_b8b5bce993c6_53 : Rule :=
  ⟨"打击报复、陷害审计人员和检举揭发人员的，依法由", "有关部门", "予以处理", .routine⟩
theorem rule_b8b5bce993c6_53 (e : Evidence) :
    completed check_b8b5bce993c6_53 e = true ↔ e.sameMatter = true ∧ e.conditions check_b8b5bce993c6_53.scope = .yes ∧
    e.identity check_b8b5bce993c6_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b8b5bce993c6_53.office check_b8b5bce993c6_53.task = .yes ∧
    e.recorded check_b8b5bce993c6_53.office check_b8b5bce993c6_53.task = .yes ∧ routeCheck check_b8b5bce993c6_53.route e = .yes :=
  completed_iff check_b8b5bce993c6_53 e
example : tests check_b8b5bce993c6_53 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第三条（节选）　各级人民政府对技术市场应贯彻放开、搞活、扶植、引导的方针，实行统一管理，放开经营。
指定主体实际经办的核对
-/
def check_67b1e7f64844_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "对技术市场应贯彻放开、搞活、扶植、引导的方针，实行统一管理，放开经营", .routine⟩
theorem rule_67b1e7f64844_3 (e : Evidence) :
    completed check_67b1e7f64844_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_67b1e7f64844_3.scope = .yes ∧
    e.identity check_67b1e7f64844_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_67b1e7f64844_3.office check_67b1e7f64844_3.task = .yes ∧
    e.recorded check_67b1e7f64844_3.office check_67b1e7f64844_3.task = .yes ∧ routeCheck check_67b1e7f64844_3.route e = .yes :=
  completed_iff check_67b1e7f64844_3 e
example : tests check_67b1e7f64844_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第六条（节选）　经专家鉴定需要征集的文物所需的经费，由当地文物管理机构报同级财政部门审核拨付。
指定主体实际经办的核对
-/
def check_68dcd8146f67_6 : Rule :=
  ⟨"经专家鉴定需要征集的文物所需的经费，由", "当地文物管理机构", "报同级财政部门审核拨付", .routine⟩
theorem rule_68dcd8146f67_6 (e : Evidence) :
    completed check_68dcd8146f67_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_68dcd8146f67_6.scope = .yes ∧
    e.identity check_68dcd8146f67_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_68dcd8146f67_6.office check_68dcd8146f67_6.task = .yes ∧
    e.recorded check_68dcd8146f67_6.office check_68dcd8146f67_6.task = .yes ∧ routeCheck check_68dcd8146f67_6.route e = .yes :=
  completed_iff check_68dcd8146f67_6 e
example : tests check_68dcd8146f67_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第九条（节选）　民族乡人民政府对本级人民代表大会和上一级国家行政机关负责并报告工作。
指定主体实际经办的核对
-/
def check_8d80eb2d91e9_9 : Rule :=
  ⟨"民族乡人民政府", "民族乡人民政府", "对本级人民代表大会和上一级国家行政机关负责并报告工作", .routine⟩
theorem rule_8d80eb2d91e9_9 (e : Evidence) :
    completed check_8d80eb2d91e9_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d80eb2d91e9_9.scope = .yes ∧
    e.identity check_8d80eb2d91e9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d80eb2d91e9_9.office check_8d80eb2d91e9_9.task = .yes ∧
    e.recorded check_8d80eb2d91e9_9.office check_8d80eb2d91e9_9.task = .yes ∧ routeCheck check_8d80eb2d91e9_9.route e = .yes :=
  completed_iff check_8d80eb2d91e9_9 e
example : tests check_8d80eb2d91e9_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十九条（节选）　国家指定的少数民族护林员，由林业部门按规定发给护林员补助费。
指定主体实际经办的核对
-/
def check_8d80eb2d91e9_19 : Rule :=
  ⟨"国家指定的少数民族护林员，由", "林业部门", "按规定发给护林员补助费", .routine⟩
theorem rule_8d80eb2d91e9_19 (e : Evidence) :
    completed check_8d80eb2d91e9_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d80eb2d91e9_19.scope = .yes ∧
    e.identity check_8d80eb2d91e9_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d80eb2d91e9_19.office check_8d80eb2d91e9_19.task = .yes ∧
    e.recorded check_8d80eb2d91e9_19.office check_8d80eb2d91e9_19.task = .yes ∧ routeCheck check_8d80eb2d91e9_19.route e = .yes :=
  completed_iff check_8d80eb2d91e9_19 e
example : tests check_8d80eb2d91e9_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第三十八条（节选）　本条例的具体应用问题，由省民族事务委员会负责解释。
指定主体实际经办的核对
-/
def check_8d80eb2d91e9_38 : Rule :=
  ⟨"本条例的具体应用问题，由", "省民族事务委员会", "负责解释", .routine⟩
theorem rule_8d80eb2d91e9_38 (e : Evidence) :
    completed check_8d80eb2d91e9_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d80eb2d91e9_38.scope = .yes ∧
    e.identity check_8d80eb2d91e9_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d80eb2d91e9_38.office check_8d80eb2d91e9_38.task = .yes ∧
    e.recorded check_8d80eb2d91e9_38.office check_8d80eb2d91e9_38.task = .yes ∧ routeCheck check_8d80eb2d91e9_38.route e = .yes :=
  completed_iff check_8d80eb2d91e9_38 e
example : tests check_8d80eb2d91e9_38 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第十一条（节选）　省、市（行署）气象主管机构负责建立气象灾害监测信息系统平台。
指定主体实际经办的核对
-/
def check_4d08e0b01843_11 : Rule :=
  ⟨"省、市（行署）气象主管机构", "省、市（行署）气象主管机构", "负责建立气象灾害监测信息系统平台", .routine⟩
theorem rule_4d08e0b01843_11 (e : Evidence) :
    completed check_4d08e0b01843_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_4d08e0b01843_11.scope = .yes ∧
    e.identity check_4d08e0b01843_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4d08e0b01843_11.office check_4d08e0b01843_11.task = .yes ∧
    e.recorded check_4d08e0b01843_11.office check_4d08e0b01843_11.task = .yes ∧ routeCheck check_4d08e0b01843_11.route e = .yes :=
  completed_iff check_4d08e0b01843_11 e
example : tests check_4d08e0b01843_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第五条（节选）　省政府语言文字工作主管部门管理监督全省语言文字工作，并负责组织实施本条例。
指定主体实际经办的核对
-/
def check_eb04d6a5d824_5 : Rule :=
  ⟨"省政府语言文字工作主管部门", "省政府语言文字工作主管部门", "管理监督全省语言文字工作，并负责组织实施本条例", .routine⟩
theorem rule_eb04d6a5d824_5 (e : Evidence) :
    completed check_eb04d6a5d824_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb04d6a5d824_5.scope = .yes ∧
    e.identity check_eb04d6a5d824_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb04d6a5d824_5.office check_eb04d6a5d824_5.task = .yes ∧
    e.recorded check_eb04d6a5d824_5.office check_eb04d6a5d824_5.task = .yes ∧ routeCheck check_eb04d6a5d824_5.route e = .yes :=
  completed_iff check_eb04d6a5d824_5 e
example : tests check_eb04d6a5d824_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第六条（节选）　省政府其他有关部门在各自的职责范围内，负责本系统的语言文字应用管理。
指定主体实际经办的核对
-/
def check_eb04d6a5d824_6 : Rule :=
  ⟨"省政府其他有关部门", "省政府其他有关部门", "在各自的职责范围内，负责本系统的语言文字应用管理", .routine⟩
theorem rule_eb04d6a5d824_6 (e : Evidence) :
    completed check_eb04d6a5d824_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb04d6a5d824_6.scope = .yes ∧
    e.identity check_eb04d6a5d824_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb04d6a5d824_6.office check_eb04d6a5d824_6.task = .yes ∧
    e.recorded check_eb04d6a5d824_6.office check_eb04d6a5d824_6.task = .yes ∧ routeCheck check_eb04d6a5d824_6.route e = .yes :=
  completed_iff check_eb04d6a5d824_6 e
example : tests check_eb04d6a5d824_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十二条（节选）　涉案物需要进行价格鉴证的，由办案机构向价格鉴证机构提出书面委托，并如实、完整地提供涉案物价格鉴证所需资料。
指定主体实际经办的核对
-/
def check_70c73e77f330_12 : Rule :=
  ⟨"涉案物需要进行价格鉴证的，由", "办案机构", "向价格鉴证机构提出书面委托，并如实、完整地提供涉案物价格鉴证所需资料", .routine⟩
theorem rule_70c73e77f330_12 (e : Evidence) :
    completed check_70c73e77f330_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_70c73e77f330_12.scope = .yes ∧
    e.identity check_70c73e77f330_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_70c73e77f330_12.office check_70c73e77f330_12.task = .yes ∧
    e.recorded check_70c73e77f330_12.office check_70c73e77f330_12.task = .yes ∧ routeCheck check_70c73e77f330_12.route e = .yes :=
  completed_iff check_70c73e77f330_12 e
example : tests check_70c73e77f330_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第十三条（节选）　高等职业学校由省人民政府管理，根据高等职业学校设置标准，利用现有教育资源组织实施。
指定主体实际经办的核对
-/
def check_98b9df1fa250_13 : Rule :=
  ⟨"高等职业学校由", "省人民政府", "管理，根据高等职业学校设置标准，利用现有教育资源组织实施", .routine⟩
theorem rule_98b9df1fa250_13 (e : Evidence) :
    completed check_98b9df1fa250_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_98b9df1fa250_13.scope = .yes ∧
    e.identity check_98b9df1fa250_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98b9df1fa250_13.office check_98b9df1fa250_13.task = .yes ∧
    e.recorded check_98b9df1fa250_13.office check_98b9df1fa250_13.task = .yes ∧ routeCheck check_98b9df1fa250_13.route e = .yes :=
  completed_iff check_98b9df1fa250_13 e
example : tests check_98b9df1fa250_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第二十二条（节选）　中等职业学校招生，由学校组织生源，登记注册，到教育行政部门备案。
指定主体实际经办的核对
-/
def check_98b9df1fa250_22 : Rule :=
  ⟨"中等职业学校招生，由", "学校", "组织生源，登记注册，到教育行政部门备案", .routine⟩
theorem rule_98b9df1fa250_22 (e : Evidence) :
    completed check_98b9df1fa250_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_98b9df1fa250_22.scope = .yes ∧
    e.identity check_98b9df1fa250_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98b9df1fa250_22.office check_98b9df1fa250_22.task = .yes ∧
    e.recorded check_98b9df1fa250_22.office check_98b9df1fa250_22.task = .yes ∧ routeCheck check_98b9df1fa250_22.route e = .yes :=
  completed_iff check_98b9df1fa250_22 e
example : tests check_98b9df1fa250_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二十七条（节选）　本条例由省人民政府负责应用解释。
指定主体实际经办的核对
-/
def check_dbb87c3a9025_27 : Rule :=
  ⟨"本条例由", "省人民政府", "负责应用解释", .routine⟩
theorem rule_dbb87c3a9025_27 (e : Evidence) :
    completed check_dbb87c3a9025_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbb87c3a9025_27.scope = .yes ∧
    e.identity check_dbb87c3a9025_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbb87c3a9025_27.office check_dbb87c3a9025_27.task = .yes ∧
    e.recorded check_dbb87c3a9025_27.office check_dbb87c3a9025_27.task = .yes ∧ routeCheck check_dbb87c3a9025_27.route e = .yes :=
  completed_iff check_dbb87c3a9025_27 e
example : tests check_dbb87c3a9025_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《黑龙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03
原文节选
第十六条（节选）　地震预报意见实行统一发布制度，全省范围内的地震长期、中期、短期预报意见和临震预报意见，由省人民政府根据国家有关规定发布。
指定主体实际经办的核对
-/
def check_8120980145dc_16 : Rule :=
  ⟨"地震预报意见实行统一发布制度，全省范围内的地震长期、中期、短期预报意见和临震预报意见，由", "省人民政府", "根据国家有关规定发布", .routine⟩
theorem rule_8120980145dc_16 (e : Evidence) :
    completed check_8120980145dc_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_8120980145dc_16.scope = .yes ∧
    e.identity check_8120980145dc_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8120980145dc_16.office check_8120980145dc_16.task = .yes ∧
    e.recorded check_8120980145dc_16.office check_8120980145dc_16.task = .yes ∧ routeCheck check_8120980145dc_16.route e = .yes :=
  completed_iff check_8120980145dc_16 e
example : tests check_8120980145dc_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
