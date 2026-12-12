import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《陕西省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283eb8ea7e32
原文节选
第十四条（节选）　继续教育证书的管理办法由省人力资源和社会保障行政部门制定。
制定编制主体
-/
def check_83f1a18ed8b6_14 : Rule := ⟨"继续教育证书的管理办法", "省人力资源和社会保障行政部门", .prepare, "制定", false, false⟩
theorem rule_83f1a18ed8b6_14 (e : Evidence) :
    review check_83f1a18ed8b6_14 e = .missing ↔ gap check_83f1a18ed8b6_14 e :=
  gap_iff check_83f1a18ed8b6_14 e
example : tests check_83f1a18ed8b6_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第五条（节选）　学校使用的场地和用于勤工俭学的山林、果园、农田、池塘、牧场等土地，属于全民所有的，由县级以上人民政府确认使用权；
决定审批主体
-/
def check_4ad3348aae31_5 : Rule := ⟨"学校使用的场地和用于勤工俭学的山林、果园、农田、池塘、牧场等土地，属于全民所有的，", "县级以上人民政府", .decide, "确认使用权", false, false⟩
theorem rule_4ad3348aae31_5 (e : Evidence) :
    review check_4ad3348aae31_5 e = .missing ↔ gap check_4ad3348aae31_5 e :=
  gap_iff check_4ad3348aae31_5 e
example : tests check_4ad3348aae31_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十一条（节选）　补选的具体办法，由乡镇人民代表大会决定。
决定审批主体
-/
def check_3a51a5bc3d4f_21 : Rule := ⟨"补选的具体办法，", "乡镇人民代表大会", .decide, "决定", false, false⟩
theorem rule_3a51a5bc3d4f_21 (e : Evidence) :
    review check_3a51a5bc3d4f_21 e = .missing ↔ gap check_3a51a5bc3d4f_21 e :=
  gap_iff check_3a51a5bc3d4f_21 e
example : tests check_3a51a5bc3d4f_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第三十二条（节选）　乡镇人民代表大会代表资格自行终止由代表资格审查委员会确认，
决定审批主体
-/
def check_3a51a5bc3d4f_32 : Rule := ⟨"乡镇人民代表大会代表资格自行终止", "代表资格审查委员会", .decide, "确认", false, false⟩
theorem rule_3a51a5bc3d4f_32 (e : Evidence) :
    review check_3a51a5bc3d4f_32 e = .missing ↔ gap check_3a51a5bc3d4f_32 e :=
  gap_iff check_3a51a5bc3d4f_32 e
example : tests check_3a51a5bc3d4f_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第二十七条（节选）　常务委员会决定任命和任命的国家机关工作人员，由常务委员会颁发任命书。
办理管理主体
-/
def check_c57462ae784f_27 : Rule := ⟨"常务委员会决定任命和任命的国家机关工作人员，", "常务委员会", .administer, "颁发任命书", false, false⟩
theorem rule_c57462ae784f_27 (e : Evidence) :
    review check_c57462ae784f_27 e = .missing ↔ gap check_c57462ae784f_27 e :=
  gap_iff check_c57462ae784f_27 e
example : tests check_c57462ae784f_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十七条（节选）　报请常务委员会审查批准的设区的市法规由法制委员会审议并提出审查意见的报告。
决定审批主体
-/
def check_52d9ef2a5f71_27 : Rule := ⟨"报请常务委员会审查批准的设区的市法规", "法制委员会", .decide, "审议并提出审查意见的报告", false, false⟩
theorem rule_52d9ef2a5f71_27 (e : Evidence) :
    review check_52d9ef2a5f71_27 e = .missing ↔ gap check_52d9ef2a5f71_27 e :=
  gap_iff check_52d9ef2a5f71_27 e
example : tests check_52d9ef2a5f71_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第二十九条（节选）　有关听证规则、论证咨询工作规范，由主任会议制定。
制定编制主体
-/
def check_52d9ef2a5f71_29 : Rule := ⟨"有关听证规则、论证咨询工作规范，", "主任会议", .prepare, "制定", false, false⟩
theorem rule_52d9ef2a5f71_29 (e : Evidence) :
    review check_52d9ef2a5f71_29 e = .missing ↔ gap check_52d9ef2a5f71_29 e :=
  gap_iff check_52d9ef2a5f71_29 e
example : tests check_52d9ef2a5f71_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十六条（节选）　常务委员会会议对专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告、履职情况报告等的审议意见和专题询问提出的意见，由常务委员会办事机构或有关专门委员会、常务委员会工作委员会负责整理。
办理管理主体
-/
def check_52d9ef2a5f71_36 : Rule := ⟨"常务委员会会议对专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告、履职情况报告等的审议意见和专题询问提出的意见，", "常务委员会办事机构或有关专门委员会、常务委员会工作委员会", .administer, "负责整理", false, false⟩
theorem rule_52d9ef2a5f71_36 (e : Evidence) :
    review check_52d9ef2a5f71_36 e = .missing ↔ gap check_52d9ef2a5f71_36 e :=
  gap_iff check_52d9ef2a5f71_36 e
example : tests check_52d9ef2a5f71_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十五条（节选）　常务委员会举行会议时，由常务委员会办事机构组织工作人员做好会议记录，
组织实施主体
-/
def check_52d9ef2a5f71_45 : Rule := ⟨"常务委员会举行会议时，", "常务委员会办事机构", .organize, "组织工作人员做好会议记录", false, false⟩
theorem rule_52d9ef2a5f71_45 (e : Evidence) :
    review check_52d9ef2a5f71_45 e = .missing ↔ gap check_52d9ef2a5f71_45 e :=
  gap_iff check_52d9ef2a5f71_45 e
example : tests check_52d9ef2a5f71_45 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十六条（节选）　列入常务委员会会议议程的议案经审议后，拟交付表决的，由主任会议决定交付全体会议表决。
决定审批主体
-/
def check_52d9ef2a5f71_46 : Rule := ⟨"列入常务委员会会议议程的议案经审议后，拟交付表决的，", "主任会议", .decide, "决定交付全体会议表决", false, false⟩
theorem rule_52d9ef2a5f71_46 (e : Evidence) :
    review check_52d9ef2a5f71_46 e = .missing ↔ gap check_52d9ef2a5f71_46 e :=
  gap_iff check_52d9ef2a5f71_46 e
example : tests check_52d9ef2a5f71_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第四十七条（节选）　其他事项的表决方式由主任会议决定。
决定审批主体
-/
def check_52d9ef2a5f71_47 : Rule := ⟨"其他事项的表决方式", "主任会议", .decide, "决定", false, false⟩
theorem rule_52d9ef2a5f71_47 (e : Evidence) :
    review check_52d9ef2a5f71_47 e = .missing ↔ gap check_52d9ef2a5f71_47 e :=
  gap_iff check_52d9ef2a5f71_47 e
example : tests check_52d9ef2a5f71_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十条（节选）　常务委员会通过的关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_52d9ef2a5f71_50 : Rule := ⟨"常务委员会通过的关于省人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_52d9ef2a5f71_50 (e : Evidence) :
    review check_52d9ef2a5f71_50 e = .missing ↔ gap check_52d9ef2a5f71_50 e :=
  gap_iff check_52d9ef2a5f71_50 e
example : tests check_52d9ef2a5f71_50 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十二条（节选）　新闻发布制度由主任会议制定。
制定编制主体
-/
def check_52d9ef2a5f71_52 : Rule := ⟨"新闻发布制度", "主任会议", .prepare, "制定", false, false⟩
theorem rule_52d9ef2a5f71_52 (e : Evidence) :
    review check_52d9ef2a5f71_52 e = .missing ↔ gap check_52d9ef2a5f71_52 e :=
  gap_iff check_52d9ef2a5f71_52 e
example : tests check_52d9ef2a5f71_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第十五条（节选）　省人民代表大会审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_39dd36ea59f5_15 : Rule := ⟨"省人民代表大会审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_39dd36ea59f5_15 (e : Evidence) :
    review check_39dd36ea59f5_15 e = .missing ↔ gap check_39dd36ea59f5_15 e :=
  gap_iff check_39dd36ea59f5_15 e
example : tests check_39dd36ea59f5_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十八条（节选）　省人民代表大会通过的决议、决定由省人民代表大会公布。
公告发布主体
-/
def check_39dd36ea59f5_58 : Rule := ⟨"省人民代表大会通过的决议、决定", "省人民代表大会", .publish, "公布", false, false⟩
theorem rule_39dd36ea59f5_58 (e : Evidence) :
    review check_39dd36ea59f5_58 e = .missing ↔ gap check_39dd36ea59f5_58 e :=
  gap_iff check_39dd36ea59f5_58 e
example : tests check_39dd36ea59f5_58 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第二十五条（节选）　定价听证会由价格主管部门组织。
组织实施主体
-/
def check_1a4f310e09fc_25 : Rule := ⟨"定价听证会", "价格主管部门", .organize, "组织", false, false⟩
theorem rule_1a4f310e09fc_25 (e : Evidence) :
    review check_1a4f310e09fc_25 e = .missing ↔ gap check_1a4f310e09fc_25 e :=
  gap_iff check_1a4f310e09fc_25 e
example : tests check_1a4f310e09fc_25 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十二条（节选）　实行非全日制用工的用人单位,其工资支付办法由省人民政府另行规定。
制定编制主体
-/
def check_0abbfd823baa_22 : Rule := ⟨"实行非全日制用工的用人单位,其工资支付办法", "省人民政府", .prepare, "规定", false, true⟩
theorem rule_0abbfd823baa_22 (e : Evidence) :
    review check_0abbfd823baa_22 e = .missing ↔ gap check_0abbfd823baa_22 e :=
  gap_iff check_0abbfd823baa_22 e
example : tests check_0abbfd823baa_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十九条（节选）　具体办法由省人民政府另行制定。
制定编制主体
-/
def check_0abbfd823baa_29 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_0abbfd823baa_29 (e : Evidence) :
    review check_0abbfd823baa_29 e = .missing ↔ gap check_0abbfd823baa_29 e :=
  gap_iff check_0abbfd823baa_29 e
example : tests check_0abbfd823baa_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四十条（节选）　尚未建立工会的，由当地地方工会指导职工方协商代表推举产生。
办理管理主体
-/
def check_99a20e2e8c05_40 : Rule := ⟨"尚未建立工会的，", "当地地方工会", .administer, "指导职工方协商代表推举产生", false, false⟩
theorem rule_99a20e2e8c05_40 (e : Evidence) :
    review check_99a20e2e8c05_40 e = .missing ↔ gap check_99a20e2e8c05_40 e :=
  gap_iff check_99a20e2e8c05_40 e
example : tests check_99a20e2e8c05_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第四十六条（节选）　企业方因职工方协商代表参与工资集体协商，解除与其订立的劳动合同的，由县级以上人力资源和社会保障行政主管部门责令改正，
责令改正主体
-/
def check_99a20e2e8c05_46 : Rule := ⟨"企业方因职工方协商代表参与工资集体协商，解除与其订立的劳动合同的，", "县级以上人力资源和社会保障行政主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_99a20e2e8c05_46 (e : Evidence) :
    review check_99a20e2e8c05_46 e = .missing ↔ gap check_99a20e2e8c05_46 e :=
  gap_iff check_99a20e2e8c05_46 e
example : tests check_99a20e2e8c05_46 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第五条（节选）　公共体育场馆，由各级体育行政管理部门或其所属机构实施具体管理；
组织实施主体
-/
def check_cbecf423e4da_5 : Rule := ⟨"公共体育场馆，", "各级体育行政管理部门或其所属机构", .organize, "实施具体管理", false, false⟩
theorem rule_cbecf423e4da_5 (e : Evidence) :
    review check_cbecf423e4da_5 e = .missing ↔ gap check_cbecf423e4da_5 e :=
  gap_iff check_cbecf423e4da_5 e
example : tests check_cbecf423e4da_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第十一条（节选）　调查人员的回避由受理机构决定。
决定审批主体
-/
def check_b7a54b5d0b4a_11 : Rule := ⟨"调查人员的回避", "受理机构", .decide, "决定", false, false⟩
theorem rule_b7a54b5d0b4a_11 (e : Evidence) :
    review check_b7a54b5d0b4a_11 e = .missing ↔ gap check_b7a54b5d0b4a_11 e :=
  gap_iff check_b7a54b5d0b4a_11 e
example : tests check_b7a54b5d0b4a_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第三十一条（节选）　公共体育设施由管理单位负责管理和维护。
办理管理主体
-/
def check_754ec10b081f_31 : Rule := ⟨"公共体育设施", "管理单位", .administer, "负责管理和维护", false, false⟩
theorem rule_754ec10b081f_31 (e : Evidence) :
    review check_754ec10b081f_31 e = .missing ↔ gap check_754ec10b081f_31 e :=
  gap_iff check_754ec10b081f_31 e
example : tests check_754ec10b081f_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第二十一条（节选）　公路建设用地由县级以上人民政府依法提供。
办理管理主体
-/
def check_d932bb9df816_21 : Rule := ⟨"公路建设用地", "县级以上人民政府", .administer, "提供", true, false⟩
theorem rule_d932bb9df816_21 (e : Evidence) :
    review check_d932bb9df816_21 e = .missing ↔ gap check_d932bb9df816_21 e :=
  gap_iff check_d932bb9df816_21 e
example : tests check_d932bb9df816_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十八条（节选）　村道规划、建设、管理和养护的具体职责由县级人民政府确定。
决定审批主体
-/
def check_d932bb9df816_68 : Rule := ⟨"村道规划、建设、管理和养护的具体职责", "县级人民政府", .decide, "确定", false, false⟩
theorem rule_d932bb9df816_68 (e : Evidence) :
    review check_d932bb9df816_68 e = .missing ↔ gap check_d932bb9df816_68 e :=
  gap_iff check_d932bb9df816_68 e
example : tests check_d932bb9df816_68 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第七条（节选）　华山风景名胜区规划分为总体规划和详细规划，由省林业主管部门负责组织编制。
办理管理主体
-/
def check_c4b4f35d218b_7 : Rule := ⟨"华山风景名胜区规划分为总体规划和详细规划，", "省林业主管部门", .administer, "负责组织编制", false, false⟩
theorem rule_c4b4f35d218b_7 (e : Evidence) :
    review check_c4b4f35d218b_7 e = .missing ↔ gap check_c4b4f35d218b_7 e :=
  gap_iff check_c4b4f35d218b_7 e
example : tests check_c4b4f35d218b_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第十五条（节选）　在华山风景名胜区内修建缆车、索道等重大建设工程的选址方案，由华山风景名胜区管理机构提交省林业主管部门核准。
决定审批主体
-/
def check_c4b4f35d218b_15 : Rule := ⟨"在华山风景名胜区内修建缆车、索道等重大建设工程的选址方案，", "华山风景名胜区管理机构提交省林业主管部门", .decide, "核准", false, false⟩
theorem rule_c4b4f35d218b_15 (e : Evidence) :
    review check_c4b4f35d218b_15 e = .missing ↔ gap check_c4b4f35d218b_15 e :=
  gap_iff check_c4b4f35d218b_15 e
example : tests check_c4b4f35d218b_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第三十五条（节选）　华山风景名胜区的门票由华山风景名胜区管理机构负责出售。
办理管理主体
-/
def check_c4b4f35d218b_35 : Rule := ⟨"华山风景名胜区的门票", "华山风景名胜区管理机构", .administer, "负责出售", false, false⟩
theorem rule_c4b4f35d218b_35 (e : Evidence) :
    review check_c4b4f35d218b_35 e = .missing ↔ gap check_c4b4f35d218b_35 e :=
  gap_iff check_c4b4f35d218b_35 e
example : tests check_c4b4f35d218b_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第十四条（节选）　实行一级保护的古树和名木，由省古树名木主管部门认定；
决定审批主体
-/
def check_b81869629ec6_14 : Rule := ⟨"实行一级保护的古树和名木，", "省古树名木主管部门", .decide, "认定", false, false⟩
theorem rule_b81869629ec6_14 (e : Evidence) :
    review check_b81869629ec6_14 e = .missing ↔ gap check_b81869629ec6_14 e :=
  gap_iff check_b81869629ec6_14 e
example : tests check_b81869629ec6_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第十条（节选）　地价评估办法由省人民政府另行制定。
制定编制主体
-/
def check_550fe6edd2e0_10 : Rule := ⟨"地价评估办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_550fe6edd2e0_10 (e : Evidence) :
    review check_550fe6edd2e0_10 e = .missing ↔ gap check_550fe6edd2e0_10 e :=
  gap_iff check_550fe6edd2e0_10 e
example : tests check_550fe6edd2e0_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第四十条（节选）　本办法施行中的具体应用问题，由省人民政府负责解释。
办理管理主体
-/
def check_550fe6edd2e0_40 : Rule := ⟨"本办法施行中的具体应用问题，", "省人民政府", .administer, "负责解释", false, false⟩
theorem rule_550fe6edd2e0_40 (e : Evidence) :
    review check_550fe6edd2e0_40 e = .missing ↔ gap check_550fe6edd2e0_40 e :=
  gap_iff check_550fe6edd2e0_40 e
example : tests check_550fe6edd2e0_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第二十五条（节选）　少量取水的限额，由省人民政府规定。
制定编制主体
-/
def check_5cbe3c1717c0_25 : Rule := ⟨"少量取水的限额，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_5cbe3c1717c0_25 (e : Evidence) :
    review check_5cbe3c1717c0_25 e = .missing ↔ gap check_5cbe3c1717c0_25 e :=
  gap_iff check_5cbe3c1717c0_25 e
example : tests check_5cbe3c1717c0_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四十七条（节选）　协商不成的，由共同的上一级水行政主管部门协调处理。
组织实施主体
-/
def check_5cbe3c1717c0_47 : Rule := ⟨"协商不成的，", "共同的上一级水行政主管部门", .organize, "协调处理", false, false⟩
theorem rule_5cbe3c1717c0_47 (e : Evidence) :
    review check_5cbe3c1717c0_47 e = .missing ↔ gap check_5cbe3c1717c0_47 e :=
  gap_iff check_5cbe3c1717c0_47 e
example : tests check_5cbe3c1717c0_47 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十一条（节选）　常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_83bf6fcfef56_41 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_83bf6fcfef56_41 (e : Evidence) :
    review check_83bf6fcfef56_41 e = .missing ↔ gap check_83bf6fcfef56_41 e :=
  gap_iff check_83bf6fcfef56_41 e
example : tests check_83bf6fcfef56_41 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十四条（节选）　省人民代表大会常务委员会法制工作委员会拟订省地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_83bf6fcfef56_44 : Rule := ⟨"省人民代表大会常务委员会法制工作委员会拟订省地方性法规解释草案，", "常务委员会主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_83bf6fcfef56_44 (e : Evidence) :
    review check_83bf6fcfef56_44 e = .missing ↔ gap check_83bf6fcfef56_44 e :=
  gap_iff check_83bf6fcfef56_44 e
example : tests check_83bf6fcfef56_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十八条（节选）　立法规划和立法计划，由常务委员会法制工作委员会拟订，
制定编制主体
-/
def check_83bf6fcfef56_48 : Rule := ⟨"立法规划和立法计划，", "常务委员会法制工作委员会", .prepare, "拟订", false, false⟩
theorem rule_83bf6fcfef56_48 (e : Evidence) :
    review check_83bf6fcfef56_48 e = .missing ↔ gap check_83bf6fcfef56_48 e :=
  gap_iff check_83bf6fcfef56_48 e
example : tests check_83bf6fcfef56_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第三十一条（节选）　具体办法由省地方金融监督管理部门制定。
制定编制主体
-/
def check_7c3dff007c0a_31 : Rule := ⟨"具体办法", "省地方金融监督管理部门", .prepare, "制定", false, false⟩
theorem rule_7c3dff007c0a_31 (e : Evidence) :
    review check_7c3dff007c0a_31 e = .missing ↔ gap check_7c3dff007c0a_31 e :=
  gap_iff check_7c3dff007c0a_31 e
example : tests check_7c3dff007c0a_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十六条（节选）　工程建设活动引发地质灾害防治的具体办法，由省人民政府另行制定。
制定编制主体
-/
def check_370b732889c7_26 : Rule := ⟨"工程建设活动引发地质灾害防治的具体办法，", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_370b732889c7_26 (e : Evidence) :
    review check_370b732889c7_26 e = .missing ↔ gap check_370b732889c7_26 e :=
  gap_iff check_370b732889c7_26 e
example : tests check_370b732889c7_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第三十四条（节选）　因自然因素造成的地质灾害，确需治理的，由县级以上自然资源主管部门组织实施，
组织实施主体
-/
def check_370b732889c7_34 : Rule := ⟨"因自然因素造成的地质灾害，确需治理的，", "县级以上自然资源主管部门", .organize, "组织实施", false, false⟩
theorem rule_370b732889c7_34 (e : Evidence) :
    review check_370b732889c7_34 e = .missing ↔ gap check_370b732889c7_34 e :=
  gap_iff check_370b732889c7_34 e
example : tests check_370b732889c7_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第二十四条（节选）　建设单位在施工中造成公共供水设施损坏的，由供水单位组织抢修，
组织实施主体
-/
def check_d676c5667999_24 : Rule := ⟨"建设单位在施工中造成公共供水设施损坏的，", "供水单位", .organize, "组织抢修", false, false⟩
theorem rule_d676c5667999_24 (e : Evidence) :
    review check_d676c5667999_24 e = .missing ↔ gap check_d676c5667999_24 e :=
  gap_iff check_d676c5667999_24 e
example : tests check_d676c5667999_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十条（节选）　县人民政府组织编制县人民政府所在地镇的总体规划，其他镇的总体规划由镇人民政府组织编制。
组织实施主体
-/
def check_ec7ce2025d74_10 : Rule := ⟨"县人民政府组织编制县人民政府所在地镇的总体规划，其他镇的总体规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_ec7ce2025d74_10 (e : Evidence) :
    review check_ec7ce2025d74_10 e = .missing ↔ gap check_ec7ce2025d74_10 e :=
  gap_iff check_ec7ce2025d74_10 e
example : tests check_ec7ce2025d74_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第十三条（节选）　县规划主管部门组织编制县人民政府所在地镇的控制性详细规划，其他镇的控制性详细规划由镇人民政府组织编制。
组织实施主体
-/
def check_ec7ce2025d74_13 : Rule := ⟨"县规划主管部门组织编制县人民政府所在地镇的控制性详细规划，其他镇的控制性详细规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_ec7ce2025d74_13 (e : Evidence) :
    review check_ec7ce2025d74_13 e = .missing ↔ gap check_ec7ce2025d74_13 e :=
  gap_iff check_ec7ce2025d74_13 e
example : tests check_ec7ce2025d74_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第二十二条（节选）　区域性城镇体系规划由组织编制机关的本级人民政府审批。
决定审批主体
-/
def check_ec7ce2025d74_22 : Rule := ⟨"区域性城镇体系规划", "组织编制机关的本级人民政府", .decide, "审批", false, false⟩
theorem rule_ec7ce2025d74_22 (e : Evidence) :
    review check_ec7ce2025d74_22 e = .missing ↔ gap check_ec7ce2025d74_22 e :=
  gap_iff check_ec7ce2025d74_22 e
example : tests check_ec7ce2025d74_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十三条（节选）　建设项目选址意见书由项目审批、核准、受理备案的有关部门的同级城乡规划主管部门核发。
办理管理主体
-/
def check_ec7ce2025d74_33 : Rule := ⟨"建设项目选址意见书", "项目审批、核准、受理备案的有关部门的同级城乡规划主管部门", .administer, "核发", false, false⟩
theorem rule_ec7ce2025d74_33 (e : Evidence) :
    review check_ec7ce2025d74_33 e = .missing ↔ gap check_ec7ce2025d74_33 e :=
  gap_iff check_ec7ce2025d74_33 e
example : tests check_ec7ce2025d74_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十五条（节选）　城乡规划督察员制度的具体规定由省人民政府另行制定。
制定编制主体
-/
def check_ec7ce2025d74_55 : Rule := ⟨"城乡规划督察员制度的具体规定", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_ec7ce2025d74_55 (e : Evidence) :
    review check_ec7ce2025d74_55 e = .missing ↔ gap check_ec7ce2025d74_55 e :=
  gap_iff check_ec7ce2025d74_55 e
example : tests check_ec7ce2025d74_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十八条（节选）　地下管线综合管廊的具体实施规范和使用管理制度，由城市人民政府另行制定。
制定编制主体
-/
def check_9243aba48f93_38 : Rule := ⟨"地下管线综合管廊的具体实施规范和使用管理制度，", "城市人民政府", .prepare, "制定", false, true⟩
theorem rule_9243aba48f93_38 (e : Evidence) :
    review check_9243aba48f93_38 e = .missing ↔ gap check_9243aba48f93_38 e :=
  gap_iff check_9243aba48f93_38 e
example : tests check_9243aba48f93_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第十三条（节选）　市容环境卫生责任人不明确的，由县（市、区）人民政府确定。
决定审批主体
-/
def check_2e08932e9c88_13 : Rule := ⟨"市容环境卫生责任人不明确的，", "县（市、区）人民政府", .decide, "确定", false, false⟩
theorem rule_2e08932e9c88_13 (e : Evidence) :
    review check_2e08932e9c88_13 e = .missing ↔ gap check_2e08932e9c88_13 e :=
  gap_iff check_2e08932e9c88_13 e
example : tests check_2e08932e9c88_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第四十九条（节选）　分类投放、收集的标准和方法，由市、县（区）市容环境卫生行政主管部门制定并公告。
制定编制主体
-/
def check_2e08932e9c88_49 : Rule := ⟨"分类投放、收集的标准和方法，", "市、县（区）市容环境卫生行政主管部门", .prepare, "制定并公告", false, false⟩
theorem rule_2e08932e9c88_49 (e : Evidence) :
    review check_2e08932e9c88_49 e = .missing ↔ gap check_2e08932e9c88_49 e :=
  gap_iff check_2e08932e9c88_49 e
example : tests check_2e08932e9c88_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第五十一条（节选）　居民产生的生活垃圾、废弃物和未接入污水处理系统的粪便，由市、县（区）市容环境卫生行政主管部门统一组织收集、清运。
组织实施主体
-/
def check_2e08932e9c88_51 : Rule := ⟨"居民产生的生活垃圾、废弃物和未接入污水处理系统的粪便，", "市、县（区）市容环境卫生行政主管部门", .organize, "统一组织收集、清运", false, false⟩
theorem rule_2e08932e9c88_51 (e : Evidence) :
    review check_2e08932e9c88_51 e = .missing ↔ gap check_2e08932e9c88_51 e :=
  gap_iff check_2e08932e9c88_51 e
example : tests check_2e08932e9c88_51 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第三十六条（节选）　开辟、调整客运线路、站点，设立或移动、撤销公共交通设施由市政公用设施主管部门批准。
决定审批主体
-/
def check_791e915abcf8_36 : Rule := ⟨"开辟、调整客运线路、站点，设立或移动、撤销公共交通设施", "市政公用设施主管部门", .decide, "批准", false, false⟩
theorem rule_791e915abcf8_36 (e : Evidence) :
    review check_791e915abcf8_36 e = .missing ↔ gap check_791e915abcf8_36 e :=
  gap_iff check_791e915abcf8_36 e
example : tests check_791e915abcf8_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十四条（节选）　城市管理综合执法文书由省城市管理综合执法主管部门制定。
制定编制主体
-/
def check_472d861e4bd9_24 : Rule := ⟨"城市管理综合执法文书", "省城市管理综合执法主管部门", .prepare, "制定", false, false⟩
theorem rule_472d861e4bd9_24 (e : Evidence) :
    review check_472d861e4bd9_24 e = .missing ↔ gap check_472d861e4bd9_24 e :=
  gap_iff check_472d861e4bd9_24 e
example : tests check_472d861e4bd9_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十四条（节选）　职工、个人和城镇个体劳动者因各种原因中断缴纳基本养老保险费的，其已缴纳的基本养老保险费由社会保险经办机构负责保管，
办理管理主体
-/
def check_2445d4f8a228_14 : Rule := ⟨"职工、个人和城镇个体劳动者因各种原因中断缴纳基本养老保险费的，其已缴纳的基本养老保险费", "社会保险经办机构", .administer, "负责保管", false, false⟩
theorem rule_2445d4f8a228_14 (e : Evidence) :
    review check_2445d4f8a228_14 e = .missing ↔ gap check_2445d4f8a228_14 e :=
  gap_iff check_2445d4f8a228_14 e
example : tests check_2445d4f8a228_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十一条（节选）　基本养老金的具体调整办法由省人民政府制定。
制定编制主体
-/
def check_2445d4f8a228_31 : Rule := ⟨"基本养老金的具体调整办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_2445d4f8a228_31 (e : Evidence) :
    review check_2445d4f8a228_31 e = .missing ↔ gap check_2445d4f8a228_31 e :=
  gap_iff check_2445d4f8a228_31 e
example : tests check_2445d4f8a228_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第三十条（节选）　管护责任协议书式样由省林业行政主管部门制定。
制定编制主体
-/
def check_06f6b2a2872b_30 : Rule := ⟨"管护责任协议书式样", "省林业行政主管部门", .prepare, "制定", false, false⟩
theorem rule_06f6b2a2872b_30 (e : Evidence) :
    review check_06f6b2a2872b_30 e = .missing ↔ gap check_06f6b2a2872b_30 e :=
  gap_iff check_06f6b2a2872b_30 e
example : tests check_06f6b2a2872b_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第十二条（节选）　见义勇为事迹评定的具体办法由省人民政府制定。
制定编制主体
-/
def check_4ca281ff9f8d_12 : Rule := ⟨"见义勇为事迹评定的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_4ca281ff9f8d_12 (e : Evidence) :
    review check_4ca281ff9f8d_12 e = .missing ↔ gap check_4ca281ff9f8d_12 e :=
  gap_iff check_4ca281ff9f8d_12 e
example : tests check_4ca281ff9f8d_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第三十一条（节选）　师范类专业学生定向免费培养的具体办法，由省人民政府制定。
制定编制主体
-/
def check_d267e6151080_31 : Rule := ⟨"师范类专业学生定向免费培养的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d267e6151080_31 (e : Evidence) :
    review check_d267e6151080_31 e = .missing ↔ gap check_d267e6151080_31 e :=
  gap_iff check_d267e6151080_31 e
example : tests check_d267e6151080_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第十九条（节选）　预定疏散地区的安置计划，由有关市、县人民政府制定。
制定编制主体
-/
def check_b125842349c3_19 : Rule := ⟨"预定疏散地区的安置计划，", "有关市、县人民政府", .prepare, "制定", false, false⟩
theorem rule_b125842349c3_19 (e : Evidence) :
    review check_b125842349c3_19 e = .missing ↔ gap check_b125842349c3_19 e :=
  gap_iff check_b125842349c3_19 e
example : tests check_b125842349c3_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841eb74016e
原文节选
第二十五条（节选）　具体征收标准由省物价、财政部门核定。
决定审批主体
-/
def check_b125842349c3_25 : Rule := ⟨"具体征收标准", "省物价、财政部门", .decide, "核定", false, false⟩
theorem rule_b125842349c3_25 (e : Evidence) :
    review check_b125842349c3_25 e = .missing ↔ gap check_b125842349c3_25 e :=
  gap_iff check_b125842349c3_25 e
example : tests check_b125842349c3_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十六条（节选）　人民政府、监察委员会、人民法院、人民检察院提出的撤职案，由主任会议决定提请常务委员会会议审议。
决定审批主体
-/
def check_221747cf4789_56 : Rule := ⟨"人民政府、监察委员会、人民法院、人民检察院提出的撤职案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_221747cf4789_56 (e : Evidence) :
    review check_221747cf4789_56 e = .missing ↔ gap check_221747cf4789_56 e :=
  gap_iff check_221747cf4789_56 e
example : tests check_221747cf4789_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第十四条（节选）　参加普通话水平测试的人员，达到规定等级标准的，由省级语言文字工作部门颁发普通话水平测试等级证书。
办理管理主体
-/
def check_c41f018e438d_14 : Rule := ⟨"参加普通话水平测试的人员，达到规定等级标准的，", "省级语言文字工作部门", .administer, "颁发普通话水平测试等级证书", false, false⟩
theorem rule_c41f018e438d_14 (e : Evidence) :
    review check_c41f018e438d_14 e = .missing ↔ gap check_c41f018e438d_14 e :=
  gap_iff check_c41f018e438d_14 e
example : tests check_c41f018e438d_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第八条（节选）　城镇开发边界内的详细规划，由设区的市、县（市）自然资源行政主管部门组织编制，
组织实施主体
-/
def check_1882bff3fd14_8 : Rule := ⟨"城镇开发边界内的详细规划，", "设区的市、县（市）自然资源行政主管部门", .organize, "组织编制", false, false⟩
theorem rule_1882bff3fd14_8 (e : Evidence) :
    review check_1882bff3fd14_8 e = .missing ↔ gap check_1882bff3fd14_8 e :=
  gap_iff check_1882bff3fd14_8 e
example : tests check_1882bff3fd14_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二十三条（节选）　五十公顷以上，不满二百公顷的，由设区的市人民政府批准；
决定审批主体
-/
def check_1882bff3fd14_23 : Rule := ⟨"五十公顷以上，不满二百公顷的，", "设区的市人民政府", .decide, "批准", false, false⟩
theorem rule_1882bff3fd14_23 (e : Evidence) :
    review check_1882bff3fd14_23 e = .missing ↔ gap check_1882bff3fd14_23 e :=
  gap_iff check_1882bff3fd14_23 e
example : tests check_1882bff3fd14_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第四十九条（节选）　乡镇企业不同行业和经营规模的用地标准、乡（镇）村公共设施和公益事业用地标准，由省人民政府制定。
制定编制主体
-/
def check_1882bff3fd14_49 : Rule := ⟨"乡镇企业不同行业和经营规模的用地标准、乡（镇）村公共设施和公益事业用地标准，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_1882bff3fd14_49 (e : Evidence) :
    review check_1882bff3fd14_49 e = .missing ↔ gap check_1882bff3fd14_49 e :=
  gap_iff check_1882bff3fd14_49 e
example : tests check_1882bff3fd14_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第二十六条（节选）　本办法由本省各级人民政府组织实施。
组织实施主体
-/
def check_2d59d7ef1b29_26 : Rule := ⟨"本办法", "本省各级人民政府", .organize, "组织实施", false, false⟩
theorem rule_2d59d7ef1b29_26 (e : Evidence) :
    review check_2d59d7ef1b29_26 e = .missing ↔ gap check_2d59d7ef1b29_26 e :=
  gap_iff check_2d59d7ef1b29_26 e
example : tests check_2d59d7ef1b29_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_00cac4a9806e_14 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_00cac4a9806e_14 (e : Evidence) :
    review check_00cac4a9806e_14 e = .missing ↔ gap check_00cac4a9806e_14 e :=
  gap_iff check_00cac4a9806e_14 e
example : tests check_00cac4a9806e_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第五十二条（节选）　慈善组织信用记录、慈善组织评估的具体办法，由省民政部门制定。
制定编制主体
-/
def check_ede803ddb212_52 : Rule := ⟨"慈善组织信用记录、慈善组织评估的具体办法，", "省民政部门", .prepare, "制定", false, false⟩
theorem rule_ede803ddb212_52 (e : Evidence) :
    review check_ede803ddb212_52 e = .missing ↔ gap check_ede803ddb212_52 e :=
  gap_iff check_ede803ddb212_52 e
example : tests check_ede803ddb212_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第六十四条（节选）　县级以上人民政府有关行政监督部门在监督招标投标活动过程中发生管辖争议的，由本级人民政府发展改革行政部门协调解决；
组织实施主体
-/
def check_cea0dbc5abea_64 : Rule := ⟨"县级以上人民政府有关行政监督部门在监督招标投标活动过程中发生管辖争议的，", "本级人民政府发展改革行政部门", .organize, "协调解决", false, false⟩
theorem rule_cea0dbc5abea_64 (e : Evidence) :
    review check_cea0dbc5abea_64 e = .missing ↔ gap check_cea0dbc5abea_64 e :=
  gap_iff check_cea0dbc5abea_64 e
example : tests check_cea0dbc5abea_64 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第六十九条（节选）　招标人在招标投标活动期间非因不可抗力取消招标的，由行政监督部门责令改正，
责令改正主体
-/
def check_cea0dbc5abea_69 : Rule := ⟨"招标人在招标投标活动期间非因不可抗力取消招标的，", "行政监督部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_cea0dbc5abea_69 (e : Evidence) :
    review check_cea0dbc5abea_69 e = .missing ↔ gap check_cea0dbc5abea_69 e :=
  gap_iff check_cea0dbc5abea_69 e
example : tests check_cea0dbc5abea_69 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第十八条（节选）　普通中小学和职业中学教师的培训，由各级教育行政部门负责。
办理管理主体
-/
def check_e0bc554e1d1d_18 : Rule := ⟨"普通中小学和职业中学教师的培训，", "各级教育行政部门", .administer, "负责", false, false⟩
theorem rule_e0bc554e1d1d_18 (e : Evidence) :
    review check_e0bc554e1d1d_18 e = .missing ↔ gap check_e0bc554e1d1d_18 e :=
  gap_iff check_e0bc554e1d1d_18 e
example : tests check_e0bc554e1d1d_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第三十九条（节选）　村民委员会不依照法律、法规的规定履行法定义务的，由乡镇人民政府责令改正。
责令改正主体
-/
def check_30bb1f1dd100_39 : Rule := ⟨"村民委员会不依照法律、法规的规定履行法定义务的，", "乡镇人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_30bb1f1dd100_39 (e : Evidence) :
    review check_30bb1f1dd100_39 e = .missing ↔ gap check_30bb1f1dd100_39 e :=
  gap_iff check_30bb1f1dd100_39 e
example : tests check_30bb1f1dd100_39 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第三十九条（节选）　护理补贴标准由省人民政府制定。
制定编制主体
-/
def check_bed25dc007e5_39 : Rule := ⟨"护理补贴标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_bed25dc007e5_39 (e : Evidence) :
    review check_bed25dc007e5_39 e = .missing ↔ gap check_bed25dc007e5_39 e :=
  gap_iff check_bed25dc007e5_39 e
example : tests check_bed25dc007e5_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第四十一条（节选）　协商不成的，由共同的上一级人民政府裁决。
决定审批主体
-/
def check_c8ac1cd755d4_41 : Rule := ⟨"协商不成的，", "共同的上一级人民政府", .decide, "裁决", false, false⟩
theorem rule_c8ac1cd755d4_41 (e : Evidence) :
    review check_c8ac1cd755d4_41 e = .missing ↔ gap check_c8ac1cd755d4_41 e :=
  gap_iff check_c8ac1cd755d4_41 e
example : tests check_c8ac1cd755d4_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第二十二条（节选）　省、设区的市所属水库最低水位线，由省水行政主管部门确定；
决定审批主体
-/
def check_94e5dbdee1f6_22 : Rule := ⟨"省、设区的市所属水库最低水位线，", "省水行政主管部门", .decide, "确定", false, false⟩
theorem rule_94e5dbdee1f6_22 (e : Evidence) :
    review check_94e5dbdee1f6_22 e = .missing ↔ gap check_94e5dbdee1f6_22 e :=
  gap_iff check_94e5dbdee1f6_22 e
example : tests check_94e5dbdee1f6_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a133e4312894
原文节选
第二十七条（节选）　特定情况下的粮食库存量具体标准由省人民政府制定。
制定编制主体
-/
def check_835ba899f1a9_27 : Rule := ⟨"特定情况下的粮食库存量具体标准", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_835ba899f1a9_27 (e : Evidence) :
    review check_835ba899f1a9_27 e = .missing ↔ gap check_835ba899f1a9_27 e :=
  gap_iff check_835ba899f1a9_27 e
example : tests check_835ba899f1a9_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第二十三条（节选）　本办法实施中的具体应用问题，由陕西省人民政府统计机构负责解释。
办理管理主体
-/
def check_6130e969ab9d_23 : Rule := ⟨"本办法实施中的具体应用问题，", "陕西省人民政府统计机构", .administer, "负责解释", false, false⟩
theorem rule_6130e969ab9d_23 (e : Evidence) :
    review check_6130e969ab9d_23 e = .missing ↔ gap check_6130e969ab9d_23 e :=
  gap_iff check_6130e969ab9d_23 e
example : tests check_6130e969ab9d_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第二十八条（节选）　高龄津贴最低标准由省人民政府规定，
制定编制主体
-/
def check_d8db80da7842_28 : Rule := ⟨"高龄津贴最低标准", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_d8db80da7842_28 (e : Evidence) :
    review check_d8db80da7842_28 e = .missing ↔ gap check_d8db80da7842_28 e :=
  gap_iff check_d8db80da7842_28 e
example : tests check_d8db80da7842_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第七条（节选）　省重点保护野生动物名录，由省林业、农业农村主管部门组织科学论证评估，
组织实施主体
-/
def check_0c9f6a7a60d7_7 : Rule := ⟨"省重点保护野生动物名录，", "省林业、农业农村主管部门", .organize, "组织科学论证评估", false, false⟩
theorem rule_0c9f6a7a60d7_7 (e : Evidence) :
    review check_0c9f6a7a60d7_7 e = .missing ↔ gap check_0c9f6a7a60d7_7 e :=
  gap_iff check_0c9f6a7a60d7_7 e
example : tests check_0c9f6a7a60d7_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十三条（节选）　其他河流的防御洪水方案，由设区的市、县（市、区）人民政府组织编制，
组织实施主体
-/
def check_0fe6b905fee2_23 : Rule := ⟨"其他河流的防御洪水方案，", "设区的市、县（市、区）人民政府", .organize, "组织编制", false, false⟩
theorem rule_0fe6b905fee2_23 (e : Evidence) :
    review check_0fe6b905fee2_23 e = .missing ↔ gap check_0fe6b905fee2_23 e :=
  gap_iff check_0fe6b905fee2_23 e
example : tests check_0fe6b905fee2_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十四条（节选）　在建的水库、水电站、闸坝工程的汛期安全度汛方案，由工程建设单位负责制定。
办理管理主体
-/
def check_0fe6b905fee2_24 : Rule := ⟨"在建的水库、水电站、闸坝工程的汛期安全度汛方案，", "工程建设单位", .administer, "负责制定", false, false⟩
theorem rule_0fe6b905fee2_24 (e : Evidence) :
    review check_0fe6b905fee2_24 e = .missing ↔ gap check_0fe6b905fee2_24 e :=
  gap_iff check_0fe6b905fee2_24 e
example : tests check_0fe6b905fee2_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第五条（节选）　宣誓仪式由本级人民代表大会常务委员会组织。
组织实施主体
-/
def check_53526cf54b87_5 : Rule := ⟨"宣誓仪式", "本级人民代表大会常务委员会", .organize, "组织", false, false⟩
theorem rule_53526cf54b87_5 (e : Evidence) :
    review check_53526cf54b87_5 e = .missing ↔ gap check_53526cf54b87_5 e :=
  gap_iff check_53526cf54b87_5 e
example : tests check_53526cf54b87_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第六条（节选）　宣誓仪式由本级人民代表大会常务委员会组织。
组织实施主体
-/
def check_53526cf54b87_6 : Rule := ⟨"宣誓仪式", "本级人民代表大会常务委员会", .organize, "组织", false, false⟩
theorem rule_53526cf54b87_6 (e : Evidence) :
    review check_53526cf54b87_6 e = .missing ↔ gap check_53526cf54b87_6 e :=
  gap_iff check_53526cf54b87_6 e
example : tests check_53526cf54b87_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_53526cf54b87_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_53526cf54b87_8 (e : Evidence) :
    review check_53526cf54b87_8 e = .missing ↔ gap check_53526cf54b87_8 e :=
  gap_iff check_53526cf54b87_8 e
example : tests check_53526cf54b87_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第六条（节选）　具体组成办法和工作规则由省人民政府制定。
制定编制主体
-/
def check_08393770acca_6 : Rule := ⟨"具体组成办法和工作规则", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_08393770acca_6 (e : Evidence) :
    review check_08393770acca_6 e = .missing ↔ gap check_08393770acca_6 e :=
  gap_iff check_08393770acca_6 e
example : tests check_08393770acca_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十三条（节选）　重点保护建筑保护类别的具体标准由省住房城乡建设主管部门另行制定。
制定编制主体
-/
def check_08393770acca_13 : Rule := ⟨"重点保护建筑保护类别的具体标准", "省住房城乡建设主管部门", .prepare, "制定", false, true⟩
theorem rule_08393770acca_13 (e : Evidence) :
    review check_08393770acca_13 e = .missing ↔ gap check_08393770acca_13 e :=
  gap_iff check_08393770acca_13 e
example : tests check_08393770acca_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十一条（节选）　《工程质量保证书》的内容由省住房城乡建设行政主管部门制定。
制定编制主体
-/
def check_942a65b11222_21 : Rule := ⟨"《工程质量保证书》的内容", "省住房城乡建设行政主管部门", .prepare, "制定", false, false⟩
theorem rule_942a65b11222_21 (e : Evidence) :
    review check_942a65b11222_21 e = .missing ↔ gap check_942a65b11222_21 e :=
  gap_iff check_942a65b11222_21 e
example : tests check_942a65b11222_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十一条（节选）　本省的重点监管企业，由省人民政府确定。
决定审批主体
-/
def check_3d8e0b707c23_21 : Rule := ⟨"本省的重点监管企业，", "省人民政府", .decide, "确定", false, false⟩
theorem rule_3d8e0b707c23_21 (e : Evidence) :
    review check_3d8e0b707c23_21 e = .missing ↔ gap check_3d8e0b707c23_21 e :=
  gap_iff check_3d8e0b707c23_21 e
example : tests check_3d8e0b707c23_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第三十五条（节选）　辐射事故处置产生的费用，由事故责任单位承担；
办理管理主体
-/
def check_66410aa3f088_35 : Rule := ⟨"辐射事故处置产生的费用，", "事故责任单位", .administer, "承担", false, false⟩
theorem rule_66410aa3f088_35 (e : Evidence) :
    review check_66410aa3f088_35 e = .missing ↔ gap check_66410aa3f088_35 e :=
  gap_iff check_66410aa3f088_35 e
example : tests check_66410aa3f088_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第十二条（节选）　对跨两个以上设区的市行政区域其旅游资源适宜进行整体利用的，由省人民政府组织编制统一的旅游发展规划。
组织实施主体
-/
def check_115f71d614de_12 : Rule := ⟨"对跨两个以上设区的市行政区域其旅游资源适宜进行整体利用的，", "省人民政府", .organize, "组织编制统一的旅游发展规划", false, false⟩
theorem rule_115f71d614de_12 (e : Evidence) :
    review check_115f71d614de_12 e = .missing ↔ gap check_115f71d614de_12 e :=
  gap_iff check_115f71d614de_12 e
example : tests check_115f71d614de_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十七条（节选）　主要果树品种的范围，由省果业行政主管部门确定并公布。
决定审批主体
-/
def check_b0d0a0fc89a5_17 : Rule := ⟨"主要果树品种的范围，", "省果业行政主管部门", .decide, "确定并公布", false, false⟩
theorem rule_b0d0a0fc89a5_17 (e : Evidence) :
    review check_b0d0a0fc89a5_17 e = .missing ↔ gap check_b0d0a0fc89a5_17 e :=
  gap_iff check_b0d0a0fc89a5_17 e
example : tests check_b0d0a0fc89a5_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第二十二条（节选）　果品生产基地评定标准，由省果业行政主管部门制定。
制定编制主体
-/
def check_b0d0a0fc89a5_22 : Rule := ⟨"果品生产基地评定标准，", "省果业行政主管部门", .prepare, "制定", false, false⟩
theorem rule_b0d0a0fc89a5_22 (e : Evidence) :
    review check_b0d0a0fc89a5_22 e = .missing ↔ gap check_b0d0a0fc89a5_22 e :=
  gap_iff check_b0d0a0fc89a5_22 e
example : tests check_b0d0a0fc89a5_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三十九条（节选）　有关主管部门在地方标准制定、实施过程中出现争议的，由本级标准化行政主管部门组织协商；
组织实施主体
-/
def check_68fd06760ad0_39 : Rule := ⟨"有关主管部门在地方标准制定、实施过程中出现争议的，", "本级标准化行政主管部门", .organize, "组织协商", false, false⟩
theorem rule_68fd06760ad0_39 (e : Evidence) :
    review check_68fd06760ad0_39 e = .missing ↔ gap check_68fd06760ad0_39 e :=
  gap_iff check_68fd06760ad0_39 e
example : tests check_68fd06760ad0_39 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第九条（节选）　综合档案馆的建立，由档案行政管理部门提出意见，
制定编制主体
-/
def check_39788490fa08_9 : Rule := ⟨"综合档案馆的建立，", "档案行政管理部门", .prepare, "提出意见", false, false⟩
theorem rule_39788490fa08_9 (e : Evidence) :
    review check_39788490fa08_9 e = .missing ↔ gap check_39788490fa08_9 e :=
  gap_iff check_39788490fa08_9 e
example : tests check_39788490fa08_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第十五条（节选）　集体所有的森林、林木和林地，由农村集体经济组织负责保护管理。
办理管理主体
-/
def check_d5a3e04a9e1a_15 : Rule := ⟨"集体所有的森林、林木和林地，", "农村集体经济组织", .administer, "负责保护管理", false, false⟩
theorem rule_d5a3e04a9e1a_15 (e : Evidence) :
    review check_d5a3e04a9e1a_15 e = .missing ↔ gap check_d5a3e04a9e1a_15 e :=
  gap_iff check_d5a3e04a9e1a_15 e
example : tests check_d5a3e04a9e1a_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第二十九条（节选）　地方级公益林划定和管理办法由省人民政府制定。
制定编制主体
-/
def check_d5a3e04a9e1a_29 : Rule := ⟨"地方级公益林划定和管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d5a3e04a9e1a_29 (e : Evidence) :
    review check_d5a3e04a9e1a_29 e = .missing ↔ gap check_d5a3e04a9e1a_29 e :=
  gap_iff check_d5a3e04a9e1a_29 e
example : tests check_d5a3e04a9e1a_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十四条（节选）　具体实施办法由省住房城乡建设主管部门制定。
制定编制主体
-/
def check_60dc079f50f2_14 : Rule := ⟨"具体实施办法", "省住房城乡建设主管部门", .prepare, "制定", false, false⟩
theorem rule_60dc079f50f2_14 (e : Evidence) :
    review check_60dc079f50f2_14 e = .missing ↔ gap check_60dc079f50f2_14 e :=
  gap_iff check_60dc079f50f2_14 e
example : tests check_60dc079f50f2_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十二条（节选）　具体目录及管理办法，由省人民政府制定。
制定编制主体
-/
def check_d97334135891_22 : Rule := ⟨"具体目录及管理办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d97334135891_22 (e : Evidence) :
    review check_d97334135891_22 e = .missing ↔ gap check_d97334135891_22 e :=
  gap_iff check_d97334135891_22 e
example : tests check_d97334135891_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十六条（节选）　采伐水工程管理范围内的林木，由水工程管理单位决定，
决定审批主体
-/
def check_7b5cea3799a4_16 : Rule := ⟨"采伐水工程管理范围内的林木，", "水工程管理单位", .decide, "决定", false, false⟩
theorem rule_7b5cea3799a4_16 (e : Evidence) :
    review check_7b5cea3799a4_16 e = .missing ↔ gap check_7b5cea3799a4_16 e :=
  gap_iff check_7b5cea3799a4_16 e
example : tests check_7b5cea3799a4_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十条（节选）　国家重要水文测站的设立、迁移、调整、撤销，由省水行政主管部门报国务院水行政主管部门批准；
决定审批主体
-/
def check_8b6c80f213af_10 : Rule := ⟨"国家重要水文测站的设立、迁移、调整、撤销，", "省水行政主管部门报国务院水行政主管部门", .decide, "批准", false, false⟩
theorem rule_8b6c80f213af_10 (e : Evidence) :
    review check_8b6c80f213af_10 e = .missing ↔ gap check_8b6c80f213af_10 e :=
  gap_iff check_8b6c80f213af_10 e
example : tests check_8b6c80f213af_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第三条（节选）　河道的具体管理范围，由县级以上人民政府负责划定并公告，
办理管理主体
-/
def check_5ad3c0fecc48_3 : Rule := ⟨"河道的具体管理范围，", "县级以上人民政府", .administer, "负责划定并公告", false, false⟩
theorem rule_5ad3c0fecc48_3 (e : Evidence) :
    review check_5ad3c0fecc48_3 e = .missing ↔ gap check_5ad3c0fecc48_3 e :=
  gap_iff check_5ad3c0fecc48_3 e
example : tests check_5ad3c0fecc48_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第七条（节选）　河湖岸线保护与利用规划由县级以上水行政主管部门根据河湖管理权限组织编制，
制定编制主体
-/
def check_5ad3c0fecc48_7 : Rule := ⟨"河湖岸线保护与利用规划", "县级以上水行政主管部门根据河湖管理权限组织", .prepare, "编制", false, false⟩
theorem rule_5ad3c0fecc48_7 (e : Evidence) :
    review check_5ad3c0fecc48_7 e = .missing ↔ gap check_5ad3c0fecc48_7 e :=
  gap_iff check_5ad3c0fecc48_7 e
example : tests check_5ad3c0fecc48_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十二条（节选）　政府和单位的专职消防队投入执勤前，由设区的市消防救援部门组织验收。
组织实施主体
-/
def check_a983eb2c3aed_62 : Rule := ⟨"政府和单位的专职消防队投入执勤前，", "设区的市消防救援部门", .organize, "组织验收", false, false⟩
theorem rule_a983eb2c3aed_62 (e : Evidence) :
    review check_a983eb2c3aed_62 e = .missing ↔ gap check_a983eb2c3aed_62 e :=
  gap_iff check_a983eb2c3aed_62 e
example : tests check_a983eb2c3aed_62 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十七条（节选）　省渭河生态区保护利用规划由省渭河生态区保护机构组织渭河沿岸设区的市渭河生态区保护机构编制，
组织实施主体
-/
def check_872bf1468634_17 : Rule := ⟨"省渭河生态区保护利用规划", "省渭河生态区保护机构", .organize, "组织渭河沿岸设区的市渭河生态区保护机构编制", false, false⟩
theorem rule_872bf1468634_17 (e : Evidence) :
    review check_872bf1468634_17 e = .missing ↔ gap check_872bf1468634_17 e :=
  gap_iff check_872bf1468634_17 e
example : tests check_872bf1468634_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第二十条（节选）　省渭河流域综合规划的实施情况，由省水行政主管部门负责监督检查，
办理管理主体
-/
def check_872bf1468634_20 : Rule := ⟨"省渭河流域综合规划的实施情况，", "省水行政主管部门", .administer, "负责监督检查", false, false⟩
theorem rule_872bf1468634_20 (e : Evidence) :
    review check_872bf1468634_20 e = .missing ↔ gap check_872bf1468634_20 e :=
  gap_iff check_872bf1468634_20 e
example : tests check_872bf1468634_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十四条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_872bf1468634_34 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_872bf1468634_34 (e : Evidence) :
    review check_872bf1468634_34 e = .missing ↔ gap check_872bf1468634_34 e :=
  gap_iff check_872bf1468634_34 e
example : tests check_872bf1468634_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第五十五条（节选）　渭河干流年度采砂实施方案由省渭河流域保护治理机构编制，
制定编制主体
-/
def check_872bf1468634_55 : Rule := ⟨"渭河干流年度采砂实施方案", "省渭河流域保护治理机构", .prepare, "编制", false, false⟩
theorem rule_872bf1468634_55 (e : Evidence) :
    review check_872bf1468634_55 e = .missing ↔ gap check_872bf1468634_55 e :=
  gap_iff check_872bf1468634_55 e
example : tests check_872bf1468634_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第五十七条（节选）　物业管理委员会组建、运行、解散、职责以及监督管理等具体办法由省住房和城乡建设主管部门制定。
制定编制主体
-/
def check_8fbd45f5ed53_57 : Rule := ⟨"物业管理委员会组建、运行、解散、职责以及监督管理等具体办法", "省住房和城乡建设主管部门", .prepare, "制定", false, false⟩
theorem rule_8fbd45f5ed53_57 (e : Evidence) :
    review check_8fbd45f5ed53_57 e = .missing ↔ gap check_8fbd45f5ed53_57 e :=
  gap_iff check_8fbd45f5ed53_57 e
example : tests check_8fbd45f5ed53_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第二十七条（节选）　终止经营的现代农业园区，由命名的县级以上人民政府发布公告，
公告发布主体
-/
def check_959e08de7261_27 : Rule := ⟨"终止经营的现代农业园区，", "命名的县级以上人民政府", .publish, "发布公告", false, false⟩
theorem rule_959e08de7261_27 (e : Evidence) :
    review check_959e08de7261_27 e = .missing ↔ gap check_959e08de7261_27 e :=
  gap_iff check_959e08de7261_27 e
example : tests check_959e08de7261_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二十三条（节选）　实行自行管理的住宅小区，成立业主委员会的，由业主委员会负责；
办理管理主体
-/
def check_8c4495325ef9_23 : Rule := ⟨"实行自行管理的住宅小区，成立业主委员会的，", "业主委员会", .administer, "负责", false, false⟩
theorem rule_8c4495325ef9_23 (e : Evidence) :
    review check_8c4495325ef9_23 e = .missing ↔ gap check_8c4495325ef9_23 e :=
  gap_iff check_8c4495325ef9_23 e
example : tests check_8c4495325ef9_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二十六条（节选）　城市生活垃圾由环境卫生主管部门负责组织收集、运输。
办理管理主体
-/
def check_8c4495325ef9_26 : Rule := ⟨"城市生活垃圾", "环境卫生主管部门", .administer, "负责组织收集、运输", false, false⟩
theorem rule_8c4495325ef9_26 (e : Evidence) :
    review check_8c4495325ef9_26 e = .missing ↔ gap check_8c4495325ef9_26 e :=
  gap_iff check_8c4495325ef9_26 e
example : tests check_8c4495325ef9_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二十七条（节选）　农村生活垃圾由村民委员会负责组织收集，
办理管理主体
-/
def check_8c4495325ef9_27 : Rule := ⟨"农村生活垃圾", "村民委员会", .administer, "负责组织收集", false, false⟩
theorem rule_8c4495325ef9_27 (e : Evidence) :
    review check_8c4495325ef9_27 e = .missing ↔ gap check_8c4495325ef9_27 e :=
  gap_iff check_8c4495325ef9_27 e
example : tests check_8c4495325ef9_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第四十二条（节选）　年检工作由发证机关组织进行。
组织实施主体
-/
def check_eca64a133a9b_42 : Rule := ⟨"年检工作", "发证机关", .organize, "组织进行", false, false⟩
theorem rule_eca64a133a9b_42 (e : Evidence) :
    review check_eca64a133a9b_42 e = .missing ↔ gap check_eca64a133a9b_42 e :=
  gap_iff check_eca64a133a9b_42 e
example : tests check_eca64a133a9b_42 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四十三条（节选）　信用修复的具体规定由省社会信用体系建设主管部门制定。
制定编制主体
-/
def check_4f2315f8572f_43 : Rule := ⟨"信用修复的具体规定", "省社会信用体系建设主管部门", .prepare, "制定", false, false⟩
theorem rule_4f2315f8572f_43 (e : Evidence) :
    review check_4f2315f8572f_43 e = .missing ↔ gap check_4f2315f8572f_43 e :=
  gap_iff check_4f2315f8572f_43 e
example : tests check_4f2315f8572f_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第二十一条（节选）　危害秦始皇陵文物安全、损害秦始皇陵真实性、破坏秦始皇陵历史风貌和对周边自然环境有严重影响的建筑物、构筑物，由省人民政府组织调查处理，
组织实施主体
-/
def check_b8971c3d0208_21 : Rule := ⟨"危害秦始皇陵文物安全、损害秦始皇陵真实性、破坏秦始皇陵历史风貌和对周边自然环境有严重影响的建筑物、构筑物，", "省人民政府", .organize, "组织调查处理", false, false⟩
theorem rule_b8971c3d0208_21 (e : Evidence) :
    review check_b8971c3d0208_21 e = .missing ↔ gap check_b8971c3d0208_21 e :=
  gap_iff check_b8971c3d0208_21 e
example : tests check_b8971c3d0208_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十七条（节选）　涉及国民经济和社会发展的重要收费由省人民政府批准。
决定审批主体
-/
def check_3a6329e2eed0_17 : Rule := ⟨"涉及国民经济和社会发展的重要收费", "省人民政府", .decide, "批准", false, false⟩
theorem rule_3a6329e2eed0_17 (e : Evidence) :
    review check_3a6329e2eed0_17 e = .missing ↔ gap check_3a6329e2eed0_17 e :=
  gap_iff check_3a6329e2eed0_17 e
example : tests check_3a6329e2eed0_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第二十一条（节选）　地方性法规、省人民政府规章未明确具体收费对象、收费范围和收费标准的，由省财政部门、价格主管部门负责确定，
办理管理主体
-/
def check_3a6329e2eed0_21 : Rule := ⟨"地方性法规、省人民政府规章未明确具体收费对象、收费范围和收费标准的，", "省财政部门、价格主管部门", .administer, "负责确定", false, false⟩
theorem rule_3a6329e2eed0_21 (e : Evidence) :
    review check_3a6329e2eed0_21 e = .missing ↔ gap check_3a6329e2eed0_21 e :=
  gap_iff check_3a6329e2eed0_21 e
example : tests check_3a6329e2eed0_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十条（节选）　地震小区划工作由城市人民政府组织开展，
组织实施主体
-/
def check_0e4ea36d8450_40 : Rule := ⟨"地震小区划工作", "城市人民政府", .organize, "组织开展", false, false⟩
theorem rule_0e4ea36d8450_40 (e : Evidence) :
    review check_0e4ea36d8450_40 e = .missing ↔ gap check_0e4ea36d8450_40 e :=
  gap_iff check_0e4ea36d8450_40 e
example : tests check_0e4ea36d8450_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第八条（节选）　设立省级风景名胜区，由县级人民政府提出申请，
制定编制主体
-/
def check_d47ff023e80b_8 : Rule := ⟨"设立省级风景名胜区，", "县级人民政府", .prepare, "提出申请", false, false⟩
theorem rule_d47ff023e80b_8 (e : Evidence) :
    review check_d47ff023e80b_8 e = .missing ↔ gap check_d47ff023e80b_8 e :=
  gap_iff check_d47ff023e80b_8 e
example : tests check_d47ff023e80b_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十三条（节选）　详细规划由省林业主管部门报国务院林业草原主管部门审批。
决定审批主体
-/
def check_d47ff023e80b_13 : Rule := ⟨"详细规划", "省林业主管部门报国务院林业草原主管部门", .decide, "审批", false, false⟩
theorem rule_d47ff023e80b_13 (e : Evidence) :
    review check_d47ff023e80b_13 e = .missing ↔ gap check_d47ff023e80b_13 e :=
  gap_iff check_d47ff023e80b_13 e
example : tests check_d47ff023e80b_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第二十三条（节选）　风景名胜区的门票由风景名胜区管理机构负责出售。
办理管理主体
-/
def check_d47ff023e80b_23 : Rule := ⟨"风景名胜区的门票", "风景名胜区管理机构", .administer, "负责出售", false, false⟩
theorem rule_d47ff023e80b_23 (e : Evidence) :
    review check_d47ff023e80b_23 e = .missing ↔ gap check_d47ff023e80b_23 e :=
  gap_iff check_d47ff023e80b_23 e
example : tests check_d47ff023e80b_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第十七条（节选）　饮用水水源保护区范围的划定，由有关设区的市、县（市、区）人民政府提出方案，
制定编制主体
-/
def check_0d6822fc71dd_17 : Rule := ⟨"饮用水水源保护区范围的划定，", "有关设区的市、县（市、区）人民政府", .prepare, "提出方案", false, false⟩
theorem rule_0d6822fc71dd_17 (e : Evidence) :
    review check_0d6822fc71dd_17 e = .missing ↔ gap check_0d6822fc71dd_17 e :=
  gap_iff check_0d6822fc71dd_17 e
example : tests check_0d6822fc71dd_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第二十条（节选）　分散式饮用水水源保护范围的划定和调整，由县（市、区）人民政府负责并向社会公布。
办理管理主体
-/
def check_0d6822fc71dd_20 : Rule := ⟨"分散式饮用水水源保护范围的划定和调整，", "县（市、区）人民政府", .administer, "负责并向社会公布", false, false⟩
theorem rule_0d6822fc71dd_20 (e : Evidence) :
    review check_0d6822fc71dd_20 e = .missing ↔ gap check_0d6822fc71dd_20 e :=
  gap_iff check_0d6822fc71dd_20 e
example : tests check_0d6822fc71dd_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十七条（节选）　高新技术企业由省科学技术、财政、税务部门组成的高新技术企业认定管理机构认定。
决定审批主体
-/
def check_28b65dc24aef_17 : Rule := ⟨"高新技术企业", "省科学技术、财政、税务部门组成的高新技术企业", .decide, "认定管理机构认定", false, false⟩
theorem rule_28b65dc24aef_17 (e : Evidence) :
    review check_28b65dc24aef_17 e = .missing ↔ gap check_28b65dc24aef_17 e :=
  gap_iff check_28b65dc24aef_17 e
example : tests check_28b65dc24aef_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
