import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第十六条（节选）　私营企业与职工签订的集体合同应当向当地人力资源和社会保障行政管理部门备案。
登记备案要求
-/
def check_2b3f3302ce0d_16 : Rule := ⟨"私营企业与职工签订的集体合同", none, "向当地人力资源和社会保障行政管理部门", none, .register, "备案", ""⟩
theorem rule_2b3f3302ce0d_16 (e : Evidence) :
    review check_2b3f3302ce0d_16 e = .missing ↔ gap check_2b3f3302ce0d_16 e :=
  gap_iff check_2b3f3302ce0d_16 e
example : tests check_2b3f3302ce0d_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第二十六条（节选）　经评定的技术职称，应当发给职称证书。
文件送达要求
-/
def check_2b3f3302ce0d_26 : Rule := ⟨"经评定的技术职称，", none, "", none, .deliver, "发给", "职称证书"⟩
theorem rule_2b3f3302ce0d_26 (e : Evidence) :
    review check_2b3f3302ce0d_26 e = .missing ↔ gap check_2b3f3302ce0d_26 e :=
  gap_iff check_2b3f3302ce0d_26 e
example : tests check_2b3f3302ce0d_26 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第十五条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_3a51a5bc3d4f_15 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_3a51a5bc3d4f_15 (e : Evidence) :
    review check_3a51a5bc3d4f_15 e = .missing ↔ gap check_3a51a5bc3d4f_15 e :=
  gap_iff check_3a51a5bc3d4f_15 e
example : tests check_3a51a5bc3d4f_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第三十二条（节选）　调查委员会应当向常务委员会提出调查报告。
报告报送要求
-/
def check_52d9ef2a5f71_32 : Rule := ⟨"调查委员会", none, "向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_52d9ef2a5f71_32 (e : Evidence) :
    review check_52d9ef2a5f71_32 e = .missing ↔ gap check_52d9ef2a5f71_32 e :=
  gap_iff check_52d9ef2a5f71_32 e
example : tests check_52d9ef2a5f71_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第五十四条（节选）　常务委员会接受全国人民代表大会代表辞去代表职务请求和罢免全国人民代表大会代表职务的决议，应当依法报送全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_52d9ef2a5f71_54 : Rule := ⟨"常务委员会接受全国人民代表大会代表辞去代表职务请求和罢免全国人民代表大会代表职务的决议，", some "依法", "报送全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_52d9ef2a5f71_54 (e : Evidence) :
    review check_52d9ef2a5f71_54 e = .missing ↔ gap check_52d9ef2a5f71_54 e :=
  gap_iff check_52d9ef2a5f71_54 e
example : tests check_52d9ef2a5f71_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第九条（节选）　村民委员会、居民委员会、企业事业单位的人民调解委员会，应当向所在地的乡镇人民政府、街道办事处司法所备案；
登记备案要求
-/
def check_5f75d21c9deb_9 : Rule := ⟨"村民委员会、居民委员会、企业事业单位的人民调解委员会，", none, "向所在地的乡镇人民政府、街道办事处司法所", none, .register, "备案", ""⟩
theorem rule_5f75d21c9deb_9 (e : Evidence) :
    review check_5f75d21c9deb_9 e = .missing ↔ gap check_5f75d21c9deb_9 e :=
  gap_iff check_5f75d21c9deb_9 e
example : tests check_5f75d21c9deb_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三十条（节选）　企业工会应当将人力资源和社会保障行政主管部门审查通过的工资专项集体合同报送同级地方工会备案。
登记备案要求
-/
def check_99a20e2e8c05_30 : Rule := ⟨"企业工会", none, "将人力资源和社会保障行政主管部门审查通过的工资专项集体合同报送同级地方工会", none, .register, "备案", ""⟩
theorem rule_99a20e2e8c05_30 (e : Evidence) :
    review check_99a20e2e8c05_30 e = .missing ↔ gap check_99a20e2e8c05_30 e :=
  gap_iff check_99a20e2e8c05_30 e
example : tests check_99a20e2e8c05_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第二十一条（节选）　居民委员会、村民委员会应当对辖区内老年人的健康状况、家庭情况和服务需求等进行调查登记，
登记备案要求
-/
def check_a2b3d4085241_21 : Rule := ⟨"居民委员会、村民委员会", none, "对辖区内老年人的健康状况、家庭情况和服务需求等进行调查", none, .register, "登记", ""⟩
theorem rule_a2b3d4085241_21 (e : Evidence) :
    review check_a2b3d4085241_21 e = .missing ↔ gap check_a2b3d4085241_21 e :=
  gap_iff check_a2b3d4085241_21 e
example : tests check_a2b3d4085241_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第三十九条（节选）　司法鉴定机构应当向司法行政部门提交年度执业情况报告。
报告报送要求
-/
def check_081fce7e2528_39 : Rule := ⟨"司法鉴定机构", none, "向司法行政部门", none, .report, "提交", "年度执业情况报告"⟩
theorem rule_081fce7e2528_39 (e : Evidence) :
    review check_081fce7e2528_39 e = .missing ↔ gap check_081fce7e2528_39 e :=
  gap_iff check_081fce7e2528_39 e
example : tests check_081fce7e2528_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三十六条（节选）　县级以上人民政府制定的关于国有资产管理的规范性文件以及以权责发生制为基础编制的政府综合财务报告，应当按照规定向本级人民代表大会常务委员会备案。
登记备案要求
-/
def check_b507347d699a_36 : Rule := ⟨"县级以上人民政府制定的关于国有资产管理的规范性文件以及以权责发生制为基础编制的政府综合财务报告，", none, "按照规定向本级人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_b507347d699a_36 (e : Evidence) :
    review check_b507347d699a_36 e = .missing ↔ gap check_b507347d699a_36 e :=
  gap_iff check_b507347d699a_36 e
example : tests check_b507347d699a_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文节选
第七条（节选）　街道人大工作委员会的规范性文件应当自发布之日起三十日内报送派出其的人大常委会备案。
登记备案要求
-/
def check_94ecc577ad9b_7 : Rule := ⟨"街道人大工作委员会的规范性文件", none, "自发布之日起三十日内报送派出其的人大常委会", none, .register, "备案", ""⟩
theorem rule_94ecc577ad9b_7 (e : Evidence) :
    review check_94ecc577ad9b_7 e = .missing ↔ gap check_94ecc577ad9b_7 e :=
  gap_iff check_94ecc577ad9b_7 e
example : tests check_94ecc577ad9b_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第五十五条（节选）　县级以上生态环境和其他有关主管部门应当公布投诉、举报方式，
公示公开要求
-/
def check_6f3bf14badb0_55 : Rule := ⟨"县级以上生态环境和其他有关主管部门", none, "", none, .publish, "公布", "投诉、举报方式"⟩
theorem rule_6f3bf14badb0_55 (e : Evidence) :
    review check_6f3bf14badb0_55 e = .missing ↔ gap check_6f3bf14badb0_55 e :=
  gap_iff check_6f3bf14badb0_55 e
example : tests check_6f3bf14badb0_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十九条（节选）　设区的市、县（市）城乡规划主管部门应当将审定的修建性详细规划、建设工程设计方案的总平面图在建设项目所在地予以公布。
公示公开要求
-/
def check_ec7ce2025d74_39 : Rule := ⟨"设区的市、县（市）城乡规划主管部门", none, "将审定的修建性详细规划、建设工程设计方案的总平面图在建设项目所在地", some "予以", .publish, "公布", ""⟩
theorem rule_ec7ce2025d74_39 (e : Evidence) :
    review check_ec7ce2025d74_39 e = .missing ↔ gap check_ec7ce2025d74_39 e :=
  gap_iff check_ec7ce2025d74_39 e
example : tests check_ec7ce2025d74_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第十九条（节选）　房地产开发企业预售商品房，应当公开展示商品房预售许可证、售房说明书、设计图纸、建设标准及房屋销售价格。
公示公开要求
-/
def check_08a127f5685d_19 : Rule := ⟨"房地产开发企业预售商品房，", none, "", none, .publish, "公开", "展示商品房预售许可证、售房说明书、设计图纸、建设标准及房屋销售价格"⟩
theorem rule_08a127f5685d_19 (e : Evidence) :
    review check_08a127f5685d_19 e = .missing ↔ gap check_08a127f5685d_19 e :=
  gap_iff check_08a127f5685d_19 e
example : tests check_08a127f5685d_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三十三条（节选）　签订、变更房屋租赁合同的，租赁双方应当向房屋所在地的市、县房产管理部门登记备案。
登记备案要求
-/
def check_08a127f5685d_33 : Rule := ⟨"签订、变更房屋租赁合同的，租赁双方", none, "向房屋所在地的市、县房产管理部门", none, .register, "登记", "备案"⟩
theorem rule_08a127f5685d_33 (e : Evidence) :
    review check_08a127f5685d_33 e = .missing ↔ gap check_08a127f5685d_33 e :=
  gap_iff check_08a127f5685d_33 e
example : tests check_08a127f5685d_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第二十七条（节选）　单位和个人申请移植树木，应当提交移植树木的种类、数量、规格、位置、权属人意见等书面材料，
报告报送要求
-/
def check_71781dd3b785_27 : Rule := ⟨"单位和个人申请移植树木，", none, "", none, .report, "提交", "移植树木的种类、数量、规格、位置、权属人意见等书面材料"⟩
theorem rule_71781dd3b785_27 (e : Evidence) :
    review check_71781dd3b785_27 e = .missing ↔ gap check_71781dd3b785_27 e :=
  gap_iff check_71781dd3b785_27 e
example : tests check_71781dd3b785_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第四十三条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_06f6b2a2872b_43 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_06f6b2a2872b_43 (e : Evidence) :
    review check_06f6b2a2872b_43 e = .missing ↔ gap check_06f6b2a2872b_43 e :=
  gap_iff check_06f6b2a2872b_43 e
example : tests check_06f6b2a2872b_43 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第二十三条（节选）　常务委员会应当向人民代表大会报告国民经济和社会发展计划、预算和规划纲要调整情况。
报告报送要求
-/
def check_221747cf4789_23 : Rule := ⟨"常务委员会", none, "向人民代表大会", none, .report, "报告", "国民经济和社会发展计划、预算和规划纲要调整情况"⟩
theorem rule_221747cf4789_23 (e : Evidence) :
    review check_221747cf4789_23 e = .missing ↔ gap check_221747cf4789_23 e :=
  gap_iff check_221747cf4789_23 e
example : tests check_221747cf4789_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第三十八条（节选）　设区的市、县级人民代表大会及其常务委员会和乡（镇）人民代表大会通过的决议、决定、规定等规范性文件，应当在公布之日起三十日内报上一级人民代表大会常务委员会备案。
登记备案要求
-/
def check_221747cf4789_38 : Rule := ⟨"设区的市、县级人民代表大会及其常务委员会和乡（镇）人民代表大会通过的决议、决定、规定等规范性文件，", none, "在公布之日起三十日内报上一级人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_221747cf4789_38 (e : Evidence) :
    review check_221747cf4789_38 e = .missing ↔ gap check_221747cf4789_38 e :=
  gap_iff check_221747cf4789_38 e
example : tests check_221747cf4789_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第七十三条（节选）　依照本办法进行行政处罚，罚款数额三万元以上的，实施行政处罚的行政部门应当告知当事人有要求举行听证的权利。
通知告知要求
-/
def check_cea0dbc5abea_73 : Rule := ⟨"依照本办法进行行政处罚，罚款数额三万元以上的，实施行政处罚的行政部门", none, "", none, .notify, "告知", "当事人有要求举行听证的权利"⟩
theorem rule_cea0dbc5abea_73 (e : Evidence) :
    review check_cea0dbc5abea_73 e = .missing ↔ gap check_cea0dbc5abea_73 e :=
  gap_iff check_cea0dbc5abea_73 e
example : tests check_cea0dbc5abea_73 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第三十五条（节选）　设立经营性养老机构，应当在市场监督管理部门办理登记。
登记备案要求
-/
def check_d8db80da7842_35 : Rule := ⟨"设立经营性养老机构，", none, "在市场监督管理部门办理", none, .register, "登记", ""⟩
theorem rule_d8db80da7842_35 (e : Evidence) :
    review check_d8db80da7842_35 e = .missing ↔ gap check_d8db80da7842_35 e :=
  gap_iff check_d8db80da7842_35 e
example : tests check_d8db80da7842_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十二条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_0c9f6a7a60d7_32 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_0c9f6a7a60d7_32 (e : Evidence) :
    review check_0c9f6a7a60d7_32 e = .missing ↔ gap check_0c9f6a7a60d7_32 e :=
  gap_iff check_0c9f6a7a60d7_32 e
example : tests check_0c9f6a7a60d7_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十七条（节选）　对重点保护建筑建设控制地带内的新建、改建、扩建工程，设区的市、县（市）负责建筑保护的部门应当在审批前进行公示，
公示公开要求
-/
def check_08393770acca_17 : Rule := ⟨"对重点保护建筑建设控制地带内的新建、改建、扩建工程，设区的市、县（市）负责建筑保护的部门", none, "在审批前", some "进行", .publish, "公示", ""⟩
theorem rule_08393770acca_17 (e : Evidence) :
    review check_08393770acca_17 e = .missing ↔ gap check_08393770acca_17 e :=
  gap_iff check_08393770acca_17 e
example : tests check_08393770acca_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十一条（节选）　捐赠、资助以及基金会的资金、物资的管理使用情况应当向社会公开。
公示公开要求
-/
def check_9a8640773da2_31 : Rule := ⟨"捐赠、资助以及基金会的资金、物资的管理使用情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_9a8640773da2_31 (e : Evidence) :
    review check_9a8640773da2_31 e = .missing ↔ gap check_9a8640773da2_31 e :=
  gap_iff check_9a8640773da2_31 e
example : tests check_9a8640773da2_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十六条（节选）　景区应当公布依法核定的最大承载量，
公示公开要求
-/
def check_115f71d614de_46 : Rule := ⟨"景区", none, "", none, .publish, "公布", "依法核定的最大承载量"⟩
theorem rule_115f71d614de_46 (e : Evidence) :
    review check_115f71d614de_46 e = .missing ↔ gap check_115f71d614de_46 e :=
  gap_iff check_115f71d614de_46 e
example : tests check_115f71d614de_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第五条（节选）　省无线电主管部门的派出机构应当向所在地设区的市人民政府报告无线电管理工作情况。
报告报送要求
-/
def check_7b73e7fdc556_5 : Rule := ⟨"省无线电主管部门的派出机构", none, "向所在地设区的市人民政府", none, .report, "报告", "无线电管理工作情况"⟩
theorem rule_7b73e7fdc556_5 (e : Evidence) :
    review check_7b73e7fdc556_5 e = .missing ↔ gap check_7b73e7fdc556_5 e :=
  gap_iff check_7b73e7fdc556_5 e
example : tests check_7b73e7fdc556_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十五条（节选）　申请设置、使用业余无线电台的，应当提交申请材料及相关说明，
报告报送要求
-/
def check_7b73e7fdc556_15 : Rule := ⟨"申请设置、使用业余无线电台的，", none, "", none, .report, "提交", "申请材料及相关说明"⟩
theorem rule_7b73e7fdc556_15 (e : Evidence) :
    review check_7b73e7fdc556_15 e = .missing ↔ gap check_7b73e7fdc556_15 e :=
  gap_iff check_7b73e7fdc556_15 e
example : tests check_7b73e7fdc556_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第三十一条（节选）　〔备案规定〕村民选举委员会应当将选举结果报乡镇人民政府和县级人民政府民政部门备案。
登记备案要求
-/
def check_9aa1d2537adf_31 : Rule := ⟨"〔备案规定〕村民选举委员会", none, "将选举结果报乡镇人民政府和县级人民政府民政部门", none, .register, "备案", ""⟩
theorem rule_9aa1d2537adf_31 (e : Evidence) :
    review check_9aa1d2537adf_31 e = .missing ↔ gap check_9aa1d2537adf_31 e :=
  gap_iff check_9aa1d2537adf_31 e
example : tests check_9aa1d2537adf_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十七条（节选）　对单位做出三万元以上罚款，对个人做出三千元以上罚款的，应当告知当事人有举行听证的权利。
通知告知要求
-/
def check_39788490fa08_37 : Rule := ⟨"对单位做出三万元以上罚款，对个人做出三千元以上罚款的，", none, "", none, .notify, "告知", "当事人有举行听证的权利"⟩
theorem rule_39788490fa08_37 (e : Evidence) :
    review check_39788490fa08_37 e = .missing ↔ gap check_39788490fa08_37 e :=
  gap_iff check_39788490fa08_37 e
example : tests check_39788490fa08_37 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第十四条（节选）　民办学校的招生简章和广告，应当报审批机关备案。
登记备案要求
-/
def check_87562f6119c7_14 : Rule := ⟨"民办学校的招生简章和广告，", none, "报审批机关", none, .register, "备案", ""⟩
theorem rule_87562f6119c7_14 (e : Evidence) :
    review check_87562f6119c7_14 e = .missing ↔ gap check_87562f6119c7_14 e :=
  gap_iff check_87562f6119c7_14 e
example : tests check_87562f6119c7_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第五十二条（节选）　对个人处以五万元以上罚款，对单位处以二十万元以上罚款，实施处罚的机关应当告知当事人有要求举行听证的权利。
通知告知要求
-/
def check_882d21ad74e2_52 : Rule := ⟨"对个人处以五万元以上罚款，对单位处以二十万元以上罚款，实施处罚的机关", none, "", none, .notify, "告知", "当事人有要求举行听证的权利"⟩
theorem rule_882d21ad74e2_52 (e : Evidence) :
    review check_882d21ad74e2_52 e = .missing ↔ gap check_882d21ad74e2_52 e :=
  gap_iff check_882d21ad74e2_52 e
example : tests check_882d21ad74e2_52 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第三十条（节选）　水文机构应当公布举报联系方式，
公示公开要求
-/
def check_8b6c80f213af_30 : Rule := ⟨"水文机构", none, "", none, .publish, "公布", "举报联系方式"⟩
theorem rule_8b6c80f213af_30 (e : Evidence) :
    review check_8b6c80f213af_30 e = .missing ↔ gap check_8b6c80f213af_30 e :=
  gap_iff check_8b6c80f213af_30 e
example : tests check_8b6c80f213af_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百零一条（节选）　约谈和整改情况应当向社会公开。
公示公开要求
-/
def check_872bf1468634_101 : Rule := ⟨"约谈和整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_872bf1468634_101 (e : Evidence) :
    review check_872bf1468634_101 e = .missing ↔ gap check_872bf1468634_101 e :=
  gap_iff check_872bf1468634_101 e
example : tests check_872bf1468634_101 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第五十条（节选）　燃气管理部门做出的五万元以上罚款和吊销许可证的决定，应当告知当事人有要求听证的权利。
通知告知要求
-/
def check_5a07a741cbbe_50 : Rule := ⟨"燃气管理部门做出的五万元以上罚款和吊销许可证的决定，", none, "", none, .notify, "告知", "当事人有要求听证的权利"⟩
theorem rule_5a07a741cbbe_50 (e : Evidence) :
    review check_5a07a741cbbe_50 e = .missing ↔ gap check_5a07a741cbbe_50 e :=
  gap_iff check_5a07a741cbbe_50 e
example : tests check_5a07a741cbbe_50 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第五十九条（节选）　物业管理委员会成员名单应当在物业服务区域内显著位置公示。
公示公开要求
-/
def check_8fbd45f5ed53_59 : Rule := ⟨"物业管理委员会成员名单", none, "在物业服务区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_8fbd45f5ed53_59 (e : Evidence) :
    review check_8fbd45f5ed53_59 e = .missing ↔ gap check_8fbd45f5ed53_59 e :=
  gap_iff check_8fbd45f5ed53_59 e
example : tests check_8fbd45f5ed53_59 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十二条（节选）　机动车辆停放服务费、机动车辆场地占用费的收取标准应当在物业服务区域内公示。
公示公开要求
-/
def check_8fbd45f5ed53_82 : Rule := ⟨"机动车辆停放服务费、机动车辆场地占用费的收取标准", none, "在物业服务区域内", none, .publish, "公示", ""⟩
theorem rule_8fbd45f5ed53_82 (e : Evidence) :
    review check_8fbd45f5ed53_82 e = .missing ↔ gap check_8fbd45f5ed53_82 e :=
  gap_iff check_8fbd45f5ed53_82 e
example : tests check_8fbd45f5ed53_82 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三十三条（节选）　监督抽查结果应当向社会公布。
公示公开要求
-/
def check_0d63188a0bfd_33 : Rule := ⟨"监督抽查结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0d63188a0bfd_33 (e : Evidence) :
    review check_0d63188a0bfd_33 e = .missing ↔ gap check_0d63188a0bfd_33 e :=
  gap_iff check_0d63188a0bfd_33 e
example : tests check_0d63188a0bfd_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第二十四条（节选）　依照本规定，对个人作出二万元以上、对单位作出二十万元以上罚款的，应当告知当事人有要求举行听证的权利。
通知告知要求
-/
def check_459b02bc5b9d_24 : Rule := ⟨"依照本规定，对个人作出二万元以上、对单位作出二十万元以上罚款的，", none, "", none, .notify, "告知", "当事人有要求举行听证的权利"⟩
theorem rule_459b02bc5b9d_24 (e : Evidence) :
    review check_459b02bc5b9d_24 e = .missing ↔ gap check_459b02bc5b9d_24 e :=
  gap_iff check_459b02bc5b9d_24 e
example : tests check_459b02bc5b9d_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第四十三条（节选）　无矿山的选矿企业，应当向所在地的自然资源行政主管部门登记备案，
登记备案要求
-/
def check_eca64a133a9b_43 : Rule := ⟨"无矿山的选矿企业，", none, "向所在地的自然资源行政主管部门", none, .register, "登记", "备案"⟩
theorem rule_eca64a133a9b_43 (e : Evidence) :
    review check_eca64a133a9b_43 e = .missing ↔ gap check_eca64a133a9b_43 e :=
  gap_iff check_eca64a133a9b_43 e
example : tests check_eca64a133a9b_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二十八条（节选）　销售国家和本省确定的重点管理计量器具的单位和个人，应当向营业地的设区的市、县（市、区）人民政府计量行政管理部门备案。
登记备案要求
-/
def check_8f2b8b2069c3_28 : Rule := ⟨"销售国家和本省确定的重点管理计量器具的单位和个人，", none, "向营业地的设区的市、县（市、区）人民政府计量行政管理部门", none, .register, "备案", ""⟩
theorem rule_8f2b8b2069c3_28 (e : Evidence) :
    review check_8f2b8b2069c3_28 e = .missing ↔ gap check_8f2b8b2069c3_28 e :=
  gap_iff check_8f2b8b2069c3_28 e
example : tests check_8f2b8b2069c3_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第十二条（节选）　财政部门、地方税务部门和其他预算执行部门召开的与预算执行和其他财政收支有关的会议，应当通知本级审计部门派员参加。
通知告知要求
-/
def check_e77297139ef6_12 : Rule := ⟨"财政部门、地方税务部门和其他预算执行部门召开的与预算执行和其他财政收支有关的会议，", none, "", none, .notify, "通知", "本级审计部门派员参加"⟩
theorem rule_e77297139ef6_12 (e : Evidence) :
    review check_e77297139ef6_12 e = .missing ↔ gap check_e77297139ef6_12 e :=
  gap_iff check_e77297139ef6_12 e
example : tests check_e77297139ef6_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第四十二条（节选）　县级以上文化主管部门依照《中华人民共和国非物质文化遗产法》第四十一条规定，对境外个人作出三万元以上罚款、对境外组织作出三十万元以上罚款的，应当告知当事人有要求举行听证的权利。
通知告知要求
-/
def check_cd97ca87bbe7_42 : Rule := ⟨"县级以上文化主管部门依照《中华人民共和国非物质文化遗产法》第四十一条规定，对境外个人作出三万元以上罚款、对境外组织作出三十万元以上罚款的，", none, "", none, .notify, "告知", "当事人有要求举行听证的权利"⟩
theorem rule_cd97ca87bbe7_42 (e : Evidence) :
    review check_cd97ca87bbe7_42 e = .missing ↔ gap check_cd97ca87bbe7_42 e :=
  gap_iff check_cd97ca87bbe7_42 e
example : tests check_cd97ca87bbe7_42 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
