import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第四十条（节选）　人力资源社会保障行政部门实施监督检查应当采取随机抽取检查对象、随机选派行政执法人员的方式，并将监督检查的情况及时向社会公布。
并列行为核对
-/
def check_0d5e7ec4a0ea_40 : Rule := ⟨"人力资源社会保障行政部门实施监督检查", "采取随机抽取检查对象、随机选派行政执法人员的方式", .none, "将监督检查的情况及时向社会公布"⟩
theorem rule_0d5e7ec4a0ea_40 (e : Evidence) :
    review check_0d5e7ec4a0ea_40 e = .met ↔ fulfilled check_0d5e7ec4a0ea_40 e :=
  met_iff check_0d5e7ec4a0ea_40 e
example : tests check_0d5e7ec4a0ea_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文节选
第十一条（节选）　常务委员会会议召开七日前，常务委员会办公厅应当将会议日期、地点、议程草案，通知常务委员会组成人员和有关列席人员，并将列入会议议程的法规草案、专项工作报告等会议材料发送常务委员会组成人员。
并列行为核对
-/
def check_52d9ef2a5f71_11 : Rule := ⟨"常务委员会会议召开七日前，常务委员会办公厅", "将会议日期、地点、议程草案，通知常务委员会组成人员和有关列席人员", .none, "将列入会议议程的法规草案、专项工作报告等会议材料发送常务委员会组成人员"⟩
theorem rule_52d9ef2a5f71_11 (e : Evidence) :
    review check_52d9ef2a5f71_11 e = .met ↔ fulfilled check_52d9ef2a5f71_11 e :=
  met_iff check_52d9ef2a5f71_11 e
example : tests check_52d9ef2a5f71_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第五条（节选）　举报应当说明被举报人的姓名、年龄、单位、职务和违纪、违法事实，并提供必要的证据或查证线索。
并列行为核对
-/
def check_b7a54b5d0b4a_5 : Rule := ⟨"举报", "说明被举报人的姓名、年龄、单位、职务和违纪、违法事实", .none, "提供必要的证据或查证线索"⟩
theorem rule_b7a54b5d0b4a_5 (e : Evidence) :
    review check_b7a54b5d0b4a_5 e = .met ↔ fulfilled check_b7a54b5d0b4a_5 e :=
  met_iff check_b7a54b5d0b4a_5 e
example : tests check_b7a54b5d0b4a_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第十二条（节选）　体育主管部门应当在全民健身日组织开展全民健身赛事和展演、展示、咨询、体验等主题活动，并提供免费健身指导服务。
并列行为核对
-/
def check_754ec10b081f_12 : Rule := ⟨"体育主管部门", "在全民健身日组织开展全民健身赛事和展演、展示、咨询、体验等主题活动", .none, "提供免费健身指导服务"⟩
theorem rule_754ec10b081f_12 (e : Evidence) :
    review check_754ec10b081f_12 e = .met ↔ fulfilled check_754ec10b081f_12 e :=
  met_iff check_754ec10b081f_12 e
example : tests check_754ec10b081f_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第三十三条（节选）　收费项目和标准应当经县级以上人民政府价格主管部门批准并向社会公示。
并列公开核对
-/
def check_754ec10b081f_33 : Rule := ⟨"收费项目和标准", "经县级以上人民政府价格主管部门批准", .audience "向社会", "公示"⟩
theorem rule_754ec10b081f_33 (e : Evidence) :
    review check_754ec10b081f_33 e = .met ↔ fulfilled check_754ec10b081f_33 e :=
  met_iff check_754ec10b081f_33 e
example : tests check_754ec10b081f_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十九条（节选）　承担公路建设项目设计、施工、工程监理和试验检测的单位，应当依法对工程质量负责，并按照国家有关规定建立健全质量保证体系，
并列行为核对
-/
def check_d932bb9df816_19 : Rule := ⟨"承担公路建设项目设计、施工、工程监理和试验检测的单位，", "依法对工程质量负责", .none, "按照国家有关规定建立健全质量保证体系"⟩
theorem rule_d932bb9df816_19 (e : Evidence) :
    review check_d932bb9df816_19 e = .met ↔ fulfilled check_d932bb9df816_19 e :=
  met_iff check_d932bb9df816_19 e
example : tests check_d932bb9df816_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第三十三条（节选）　进入华山风景名胜区的机动车辆，应当按照指定线路行驶，并在规定地点停放。
并列行为核对
-/
def check_c4b4f35d218b_33 : Rule := ⟨"进入华山风景名胜区的机动车辆，", "按照指定线路行驶", .none, "在规定地点停放"⟩
theorem rule_c4b4f35d218b_33 (e : Evidence) :
    review check_c4b4f35d218b_33 e = .met ↔ fulfilled check_c4b4f35d218b_33 e :=
  met_iff check_c4b4f35d218b_33 e
example : tests check_c4b4f35d218b_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第三十六条（节选）　省、设区的市司法行政部门以及相关行政管理部门应当按照《陕西省社会信用条例》规定，将司法鉴定机构、司法鉴定人的信用信息归集到省信用信息共享平台，并依法采取激励和惩戒措施。
并列依据核对
-/
def check_081fce7e2528_36 : Rule := ⟨"省、设区的市司法行政部门以及相关行政管理部门", "按照《陕西省社会信用条例》规定，将司法鉴定机构、司法鉴定人的信用信息归集到省信用信息共享平台", .legalBasis "依法", "采取激励和惩戒措施"⟩
theorem rule_081fce7e2528_36 (e : Evidence) :
    review check_081fce7e2528_36 e = .met ↔ fulfilled check_081fce7e2528_36 e :=
  met_iff check_081fce7e2528_36 e
example : tests check_081fce7e2528_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十五条（节选）　专题调研报告及有关意见、建议应当提前反馈本级人民政府研究，并在国有资产管理情况报告中作出回应。
并列行为核对
-/
def check_b507347d699a_25 : Rule := ⟨"专题调研报告及有关意见、建议", "提前反馈本级人民政府研究", .none, "在国有资产管理情况报告中作出回应"⟩
theorem rule_b507347d699a_25 (e : Evidence) :
    review check_b507347d699a_25 e = .met ↔ fulfilled check_b507347d699a_25 e :=
  met_iff check_b507347d699a_25 e
example : tests check_b507347d699a_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第二十七条（节选）　县级以上人民代表大会常务委员会预算工作机构应当在初步审议前，组织听取人大代表的意见建议，听取政府有关部门介绍报告的主要内容并提出分析意见。
并列行为核对
-/
def check_b507347d699a_27 : Rule := ⟨"县级以上人民代表大会常务委员会预算工作机构", "在初步审议前，组织听取人大代表的意见建议，听取政府有关部门介绍报告的主要内容", .none, "提出分析意见"⟩
theorem rule_b507347d699a_27 (e : Evidence) :
    review check_b507347d699a_27 e = .met ↔ fulfilled check_b507347d699a_27 e :=
  met_iff check_b507347d699a_27 e
example : tests check_b507347d699a_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第十三条（节选）　哲学社会科学工作主管部门、社科联应当围绕哲学社会科学领域重大学术理论、重大经济社会发展问题，设立研究课题并予以资助，
并列行为核对
-/
def check_e73d1826ba70_13 : Rule := ⟨"哲学社会科学工作主管部门、社科联", "围绕哲学社会科学领域重大学术理论、重大经济社会发展问题，设立研究课题", .none, "予以资助"⟩
theorem rule_e73d1826ba70_13 (e : Evidence) :
    review check_e73d1826ba70_13 e = .met ↔ fulfilled check_e73d1826ba70_13 e :=
  met_iff check_e73d1826ba70_13 e
example : tests check_e73d1826ba70_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第十七条（节选）　企业事业单位和生产经营者应当对第三方运输、利用、处置固体废物的主体资格和设施设备、技术工艺等技术能力进行核实确认并依法签订书面合同，
并列依据核对
-/
def check_6f3bf14badb0_17 : Rule := ⟨"企业事业单位和生产经营者", "对第三方运输、利用、处置固体废物的主体资格和设施设备、技术工艺等技术能力进行核实确认", .legalBasis "依法", "签订书面合同"⟩
theorem rule_6f3bf14badb0_17 (e : Evidence) :
    review check_6f3bf14badb0_17 e = .met ↔ fulfilled check_6f3bf14badb0_17 e :=
  met_iff check_6f3bf14badb0_17 e
example : tests check_6f3bf14badb0_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十三条（节选）　地下水保护与利用规划批准后应当向社会公布，并报上一级水行政主管部门备案。
并列行为核对
-/
def check_5cbe3c1717c0_13 : Rule := ⟨"地下水保护与利用规划批准后", "向社会公布", .none, "报上一级水行政主管部门备案"⟩
theorem rule_5cbe3c1717c0_13 (e : Evidence) :
    review check_5cbe3c1717c0_13 e = .met ↔ fulfilled check_5cbe3c1717c0_13 e :=
  met_iff check_5cbe3c1717c0_13 e
example : tests check_5cbe3c1717c0_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第三十九条（节选）　地方金融组织应当按照地方金融监督管理部门的要求及时采取措施，消除重大风险隐患，并报告有关情况。
并列行为核对
-/
def check_7c3dff007c0a_39 : Rule := ⟨"地方金融组织", "按照地方金融监督管理部门的要求及时采取措施，消除重大风险隐患", .none, "报告有关情况"⟩
theorem rule_7c3dff007c0a_39 (e : Evidence) :
    review check_7c3dff007c0a_39 e = .met ↔ fulfilled check_7c3dff007c0a_39 e :=
  met_iff check_7c3dff007c0a_39 e
example : tests check_7c3dff007c0a_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第二十五条（节选）　从事地质灾害危险性评估的单位应当按照国家有关规定和技术规范开展评估工作，并对评估结果负责。
并列行为核对
-/
def check_370b732889c7_25 : Rule := ⟨"从事地质灾害危险性评估的单位", "按照国家有关规定和技术规范开展评估工作", .none, "对评估结果负责"⟩
theorem rule_370b732889c7_25 (e : Evidence) :
    review check_370b732889c7_25 e = .met ↔ fulfilled check_370b732889c7_25 e :=
  met_iff check_370b732889c7_25 e
example : tests check_370b732889c7_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十七条（节选）　市、区人民政府应当合理布局商业配套设施，设立固定经营场所，供农副产品、日用小商品等经营者从事经营，并制定具体措施引导流动摊贩进入固定经营场所。
并列行为核对
-/
def check_36bb073df22f_17 : Rule := ⟨"市、区人民政府", "合理布局商业配套设施，设立固定经营场所，供农副产品、日用小商品等经营者从事经营", .none, "制定具体措施引导流动摊贩进入固定经营场所"⟩
theorem rule_36bb073df22f_17 (e : Evidence) :
    review check_36bb073df22f_17 e = .met ↔ fulfilled check_36bb073df22f_17 e :=
  met_iff check_36bb073df22f_17 e
example : tests check_36bb073df22f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十三条（节选）　城市公共空间主管部门应当结合国土空间规划和交通运输发展规划的要求，编制城市户外广告设施设置规划，并报本级人民政府审批。
并列行为核对
-/
def check_36bb073df22f_33 : Rule := ⟨"城市公共空间主管部门", "结合国土空间规划和交通运输发展规划的要求，编制城市户外广告设施设置规划", .none, "报本级人民政府审批"⟩
theorem rule_36bb073df22f_33 (e : Evidence) :
    review check_36bb073df22f_33 e = .met ↔ fulfilled check_36bb073df22f_33 e :=
  met_iff check_36bb073df22f_33 e
example : tests check_36bb073df22f_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第三十九条（节选）　市政公用设施养护、维修单位，应当严格执行技术规范，保证养护、维修质量，并接受市政公用设施主管部门的监督检查。
并列行为核对
-/
def check_791e915abcf8_39 : Rule := ⟨"市政公用设施养护、维修单位，", "严格执行技术规范，保证养护、维修质量", .none, "接受市政公用设施主管部门的监督检查"⟩
theorem rule_791e915abcf8_39 (e : Evidence) :
    review check_791e915abcf8_39 e = .met ↔ fulfilled check_791e915abcf8_39 e :=
  met_iff check_791e915abcf8_39 e
example : tests check_791e915abcf8_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第六十条（节选）　矿山、消纳场、填埋场和码头应当实施分区作业，并按照相关标准和要求采取防止扬尘的有效措施。
并列行为核对
-/
def check_580eaeaf8397_60 : Rule := ⟨"矿山、消纳场、填埋场和码头", "实施分区作业", .none, "按照相关标准和要求采取防止扬尘的有效措施"⟩
theorem rule_580eaeaf8397_60 (e : Evidence) :
    review check_580eaeaf8397_60 e = .met ↔ fulfilled check_580eaeaf8397_60 e :=
  met_iff check_580eaeaf8397_60 e
example : tests check_580eaeaf8397_60 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十一条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装可燃气体报警装置并保障其正常使用，
并列行为核对
-/
def check_a97f9804cb12_31 : Rule := ⟨"餐饮等行业的生产经营单位使用燃气的，", "安装可燃气体报警装置", .none, "保障其正常使用"⟩
theorem rule_a97f9804cb12_31 (e : Evidence) :
    review check_a97f9804cb12_31 e = .met ↔ fulfilled check_a97f9804cb12_31 e :=
  met_iff check_a97f9804cb12_31 e
example : tests check_a97f9804cb12_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第十条（节选）　宗教团体和宗教活动场所编印宗教内部资料性出版物，应当经省宗教事务行政管理部门批准，并取得省新闻出版行政管理部门核发的准印证。
并列行为核对
-/
def check_c35710361adb_10 : Rule := ⟨"宗教团体和宗教活动场所编印宗教内部资料性出版物，", "经省宗教事务行政管理部门批准", .none, "取得省新闻出版行政管理部门核发的准印证"⟩
theorem rule_c35710361adb_10 (e : Evidence) :
    review check_c35710361adb_10 e = .met ↔ fulfilled check_c35710361adb_10 e :=
  met_iff check_c35710361adb_10 e
example : tests check_c35710361adb_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十六条（节选）　宗教团体、宗教院校、宗教活动场所应当按照国家有关规定，定期委托有资质的社会中介机构进行财务审计，并将审计结果报县级以上宗教事务行政管理部门备案。
并列行为核对
-/
def check_c35710361adb_36 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", "按照国家有关规定，定期委托有资质的社会中介机构进行财务审计", .none, "将审计结果报县级以上宗教事务行政管理部门备案"⟩
theorem rule_c35710361adb_36 (e : Evidence) :
    review check_c35710361adb_36 e = .met ↔ fulfilled check_c35710361adb_36 e :=
  met_iff check_c35710361adb_36 e
example : tests check_c35710361adb_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十条（节选）　涉及剩余财产中财政直接补助形成的财产划转的，清算组应当将划转情况反映在清算方案中，并将清算方案报县级农业农村部门、财政部门备案，
并列行为核对
-/
def check_b9076149f48b_30 : Rule := ⟨"涉及剩余财产中财政直接补助形成的财产划转的，清算组", "将划转情况反映在清算方案中", .none, "将清算方案报县级农业农村部门、财政部门备案"⟩
theorem rule_b9076149f48b_30 (e : Evidence) :
    review check_b9076149f48b_30 e = .met ↔ fulfilled check_b9076149f48b_30 e :=
  met_iff check_b9076149f48b_30 e
example : tests check_b9076149f48b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第四十八条（节选）　农业农村、市场监督管理和其他相关部门应当依照国家和本省有关规定，将农民专业合作社生产经营活动中产生的失信行为予以记录，并依法向公共信用信息服务平台归集。
并列依据核对
-/
def check_b9076149f48b_48 : Rule := ⟨"农业农村、市场监督管理和其他相关部门", "依照国家和本省有关规定，将农民专业合作社生产经营活动中产生的失信行为予以记录", .legalBasis "依法", "向公共信用信息服务平台归集"⟩
theorem rule_b9076149f48b_48 (e : Evidence) :
    review check_b9076149f48b_48 e = .met ↔ fulfilled check_b9076149f48b_48 e :=
  met_iff check_b9076149f48b_48 e
example : tests check_b9076149f48b_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第十三条（节选）　省民政部门应当会同财政、税务部门，根据慈善组织注册登记和开展慈善活动、信用记录、日常监督检查结果等情况，及时更新具有出具公益性捐赠税前扣除票据资格的慈善组织名单，并向社会公告。
并列公开核对
-/
def check_ede803ddb212_13 : Rule := ⟨"省民政部门", "会同财政、税务部门，根据慈善组织注册登记和开展慈善活动、信用记录、日常监督检查结果等情况，及时更新具有出具公益性捐赠税前扣除票据资格的慈善组织名单", .audience "向社会", "公告"⟩
theorem rule_ede803ddb212_13 (e : Evidence) :
    review check_ede803ddb212_13 e = .met ↔ fulfilled check_ede803ddb212_13 e :=
  met_iff check_ede803ddb212_13 e
example : tests check_ede803ddb212_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十一条（节选）　互联网信息平台在提供公开募捐服务时，应当查验慈善组织的登记证书和公开募捐资格证书，在显著位置公布慈善组织名称、公开募捐资格证书、募捐方案、联系方式、募捐信息查询方法等，并按照国家有关规定记录和保存慈善组织在其平台上发布的有关信息，
并列行为核对
-/
def check_ede803ddb212_21 : Rule := ⟨"互联网信息平台在提供公开募捐服务时，", "查验慈善组织的登记证书和公开募捐资格证书，在显著位置公布慈善组织名称、公开募捐资格证书、募捐方案、联系方式、募捐信息查询方法等", .none, "按照国家有关规定记录和保存慈善组织在其平台上发布的有关信息"⟩
theorem rule_ede803ddb212_21 (e : Evidence) :
    review check_ede803ddb212_21 e = .met ↔ fulfilled check_ede803ddb212_21 e :=
  met_iff check_ede803ddb212_21 e
example : tests check_ede803ddb212_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第十八条（节选）　学校应当建立学生欺凌防控工作制度，加强对教职员工、学生的相关宣传、教育和培训，及时组织开展防治学生欺凌的专项调查和评估，并公布举报、求助方式。
并列行为核对
-/
def check_22c5cd8c48b6_18 : Rule := ⟨"学校", "建立学生欺凌防控工作制度，加强对教职员工、学生的相关宣传、教育和培训，及时组织开展防治学生欺凌的专项调查和评估", .none, "公布举报、求助方式"⟩
theorem rule_22c5cd8c48b6_18 (e : Evidence) :
    review check_22c5cd8c48b6_18 e = .met ↔ fulfilled check_22c5cd8c48b6_18 e :=
  met_iff check_22c5cd8c48b6_18 e
example : tests check_22c5cd8c48b6_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第四十二条（节选）　儿童福利机构负责收留、抚养由民政部门担任监护人的未成年人，其护理人员应当具备专业知识和技能，人数按照规定配比，并建立护理人员薪酬待遇标准动态增长机制。
并列行为核对
-/
def check_22c5cd8c48b6_42 : Rule := ⟨"儿童福利机构负责收留、抚养由民政部门担任监护人的未成年人，其护理人员", "具备专业知识和技能，人数按照规定配比", .none, "建立护理人员薪酬待遇标准动态增长机制"⟩
theorem rule_22c5cd8c48b6_42 (e : Evidence) :
    review check_22c5cd8c48b6_42 e = .met ↔ fulfilled check_22c5cd8c48b6_42 e :=
  met_iff check_22c5cd8c48b6_42 e
example : tests check_22c5cd8c48b6_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第四十四条（节选）　审计结果应当向理事会和监事会报告，并向社会公布。
并列公开核对
-/
def check_16098ed68b90_44 : Rule := ⟨"审计结果", "向理事会和监事会报告", .audience "向社会", "公布"⟩
theorem rule_16098ed68b90_44 (e : Evidence) :
    review check_16098ed68b90_44 e = .met ↔ fulfilled check_16098ed68b90_44 e :=
  met_iff check_16098ed68b90_44 e
example : tests check_16098ed68b90_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第四十七条（节选）　接受投诉、举报的部门应当在职责范围内及时调查处理，并将调查处理结果反馈投诉人、举报人。
并列行为核对
-/
def check_16098ed68b90_47 : Rule := ⟨"接受投诉、举报的部门", "在职责范围内及时调查处理", .none, "将调查处理结果反馈投诉人、举报人"⟩
theorem rule_16098ed68b90_47 (e : Evidence) :
    review check_16098ed68b90_47 e = .met ↔ fulfilled check_16098ed68b90_47 e :=
  met_iff check_16098ed68b90_47 e
example : tests check_16098ed68b90_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第五十一条（节选）　金融、供电、供水、供气、供热、电信等各类服务行业应当根据行业特点，优先为老年人提供服务，并给予优待照顾。
并列行为核对
-/
def check_d8db80da7842_51 : Rule := ⟨"金融、供电、供水、供气、供热、电信等各类服务行业", "根据行业特点，优先为老年人提供服务", .none, "给予优待照顾"⟩
theorem rule_d8db80da7842_51 (e : Evidence) :
    review check_d8db80da7842_51 e = .met ↔ fulfilled check_d8db80da7842_51 e :=
  met_iff check_d8db80da7842_51 e
example : tests check_d8db80da7842_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三十二条（节选）　县级以上教育、人力资源社会保障部门应当会同有关部门、行业组织建立符合职业教育特点的质量评价体系，充分发挥行业组织、企业、第三方专业机构的作用，对职业学校的办学质量进行评估，并将评估结果及时公开。
并列行为核对
-/
def check_732fcf0854bd_32 : Rule := ⟨"县级以上教育、人力资源社会保障部门", "会同有关部门、行业组织建立符合职业教育特点的质量评价体系，充分发挥行业组织、企业、第三方专业机构的作用，对职业学校的办学质量进行评估", .none, "将评估结果及时公开"⟩
theorem rule_732fcf0854bd_32 (e : Evidence) :
    review check_732fcf0854bd_32 e = .met ↔ fulfilled check_732fcf0854bd_32 e :=
  met_iff check_732fcf0854bd_32 e
example : tests check_732fcf0854bd_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第二十七条（节选）　设立人力资源中介服务机构，应当经县级以上人力资源和社会保障行政部门批准，取得人力资源中介服务许可证，并办理市场主体登记、税务登记。
并列行为核对
-/
def check_561be661a124_27 : Rule := ⟨"设立人力资源中介服务机构，", "经县级以上人力资源和社会保障行政部门批准，取得人力资源中介服务许可证", .none, "办理市场主体登记、税务登记"⟩
theorem rule_561be661a124_27 (e : Evidence) :
    review check_561be661a124_27 e = .met ↔ fulfilled check_561be661a124_27 e :=
  met_iff check_561be661a124_27 e
example : tests check_561be661a124_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十四条（节选）　律师、律师事务所应当依法纳税，并按照有关规定享受税收优惠。
并列行为核对
-/
def check_90dd1051502b_24 : Rule := ⟨"律师、律师事务所", "依法纳税", .none, "按照有关规定享受税收优惠"⟩
theorem rule_90dd1051502b_24 (e : Evidence) :
    review check_90dd1051502b_24 e = .met ↔ fulfilled check_90dd1051502b_24 e :=
  met_iff check_90dd1051502b_24 e
example : tests check_90dd1051502b_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第六十五条（节选）　旅游经营者对可能危及旅游者人身、财产安全的旅游事项，应当向旅游者事先作出真实的说明和明确的警示，并采取安全防护措施。
并列行为核对
-/
def check_115f71d614de_65 : Rule := ⟨"旅游经营者对可能危及旅游者人身、财产安全的旅游事项，", "向旅游者事先作出真实的说明和明确的警示", .none, "采取安全防护措施"⟩
theorem rule_115f71d614de_65 (e : Evidence) :
    review check_115f71d614de_65 e = .met ↔ fulfilled check_115f71d614de_65 e :=
  met_iff check_115f71d614de_65 e
example : tests check_115f71d614de_65 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第二十二条（节选）　各级机关应当充分利用机关内部场所和电视电话、网络视频等方式，举办会议和活动，并按照国家和本省有关规定，
并列行为核对
-/
def check_c400b3f14503_22 : Rule := ⟨"各级机关", "充分利用机关内部场所和电视电话、网络视频等方式，举办会议和活动", .none, "按照国家和本省有关规定"⟩
theorem rule_c400b3f14503_22 (e : Evidence) :
    review check_c400b3f14503_22 e = .met ↔ fulfilled check_c400b3f14503_22 e :=
  met_iff check_c400b3f14503_22 e
example : tests check_c400b3f14503_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十一条（节选）　果业发展规划编制应当尊重自然规律和市场规律，经过科学论证，并听取农民、科技人员、农村集体经济组织、农民专业合作社、果业协会和果品生产、贮藏、加工、营销企业等社会公众的意见。
并列行为核对
-/
def check_b0d0a0fc89a5_11 : Rule := ⟨"果业发展规划编制", "尊重自然规律和市场规律，经过科学论证", .none, "听取农民、科技人员、农村集体经济组织、农民专业合作社、果业协会和果品生产、贮藏、加工、营销企业等社会公众的意见"⟩
theorem rule_b0d0a0fc89a5_11 (e : Evidence) :
    review check_b0d0a0fc89a5_11 e = .met ↔ fulfilled check_b0d0a0fc89a5_11 e :=
  met_iff check_b0d0a0fc89a5_11 e
example : tests check_b0d0a0fc89a5_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第二十一条（节选）　森林公园内的建设项目应当符合总体规划的要求并依法办理审批手续。
并列依据核对
-/
def check_47c4715ba7f8_21 : Rule := ⟨"森林公园内的建设项目", "符合总体规划的要求", .legalBasis "依法", "办理审批手续"⟩
theorem rule_47c4715ba7f8_21 (e : Evidence) :
    review check_47c4715ba7f8_21 e = .met ↔ fulfilled check_47c4715ba7f8_21 e :=
  met_iff check_47c4715ba7f8_21 e
example : tests check_47c4715ba7f8_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第二十五条（节选）　房地产开发企业在本省行政区域内销售商品房，应当向购买人明示所售商品房的能耗指标、节能措施和保护要求、保温工程保修期、绿色建筑等级和主要技术指标等相关信息，在房屋买卖合同和质量保证书、使用说明书中载明，并对其真实性、准确性负责。
并列行为核对
-/
def check_60dc079f50f2_25 : Rule := ⟨"房地产开发企业在本省行政区域内销售商品房，", "向购买人明示所售商品房的能耗指标、节能措施和保护要求、保温工程保修期、绿色建筑等级和主要技术指标等相关信息，在房屋买卖合同和质量保证书、使用说明书中载明", .none, "对其真实性、准确性负责"⟩
theorem rule_60dc079f50f2_25 (e : Evidence) :
    review check_60dc079f50f2_25 e = .met ↔ fulfilled check_60dc079f50f2_25 e :=
  met_iff check_60dc079f50f2_25 e
example : tests check_60dc079f50f2_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二十条（节选）　广播、电视、报刊、互联网、声讯、短信、电子屏幕和其他媒体向社会传播气象预报、灾害性天气警报，应当使用当地气象主管机构所属的气象台站直接提供的适时气象信息，并标明发布时间和气象台站名称。
并列行为核对
-/
def check_b8f78d49542e_20 : Rule := ⟨"广播、电视、报刊、互联网、声讯、短信、电子屏幕和其他媒体向社会传播气象预报、灾害性天气警报，", "使用当地气象主管机构所属的气象台站直接提供的适时气象信息", .none, "标明发布时间和气象台站名称"⟩
theorem rule_b8f78d49542e_20 (e : Evidence) :
    review check_b8f78d49542e_20 e = .met ↔ fulfilled check_b8f78d49542e_20 e :=
  met_iff check_b8f78d49542e_20 e
example : tests check_b8f78d49542e_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十四条（节选）　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设以及土地开发整理、工业园区、水电梯级开发、旅游景区等方面的规划，在实施过程中可能造成水土流失的，编制单位应当提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门的意见。
并列行为核对
-/
def check_882d21ad74e2_14 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设以及土地开发整理、工业园区、水电梯级开发、旅游景区等方面的规划，在实施过程中可能造成水土流失的，编制单位", "提出水土流失预防和治理的对策和措施", .none, "在规划报请审批前征求本级人民政府水行政主管部门的意见"⟩
theorem rule_882d21ad74e2_14 (e : Evidence) :
    review check_882d21ad74e2_14 e = .met ↔ fulfilled check_882d21ad74e2_14 e :=
  met_iff check_882d21ad74e2_14 e
example : tests check_882d21ad74e2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第八条（节选）　水文站网规划应当根据江河湖库的变化情况和经济社会发展需求适时修改，并报原批准机关批准。
并列行为核对
-/
def check_8b6c80f213af_8 : Rule := ⟨"水文站网规划", "根据江河湖库的变化情况和经济社会发展需求适时修改", .none, "报原批准机关批准"⟩
theorem rule_8b6c80f213af_8 (e : Evidence) :
    review check_8b6c80f213af_8 e = .met ↔ fulfilled check_8b6c80f213af_8 e :=
  met_iff check_8b6c80f213af_8 e
example : tests check_8b6c80f213af_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二十条（节选）　从事水文水资源监测调查评价的单位，应当具备法律法规规定的条件，遵守有关技术标准和规范，并在规定的业务范围内开展工作。
并列行为核对
-/
def check_8b6c80f213af_20 : Rule := ⟨"从事水文水资源监测调查评价的单位，", "具备法律法规规定的条件，遵守有关技术标准和规范", .none, "在规定的业务范围内开展工作"⟩
theorem rule_8b6c80f213af_20 (e : Evidence) :
    review check_8b6c80f213af_20 e = .met ↔ fulfilled check_8b6c80f213af_20 e :=
  met_iff check_8b6c80f213af_20 e
example : tests check_8b6c80f213af_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十条（节选）　在通航河流上建设对通航有影响的闸坝、桥梁、码头、架空电线、水下电缆、管道等拦河、跨河、临河建筑物和其他工程设施，建设单位应当设置助航设施，并承担维护费用和管理责任。
并列行为核对
-/
def check_6a6d80b280cc_10 : Rule := ⟨"在通航河流上建设对通航有影响的闸坝、桥梁、码头、架空电线、水下电缆、管道等拦河、跨河、临河建筑物和其他工程设施，建设单位", "设置助航设施", .none, "承担维护费用和管理责任"⟩
theorem rule_6a6d80b280cc_10 (e : Evidence) :
    review check_6a6d80b280cc_10 e = .met ↔ fulfilled check_6a6d80b280cc_10 e :=
  met_iff check_6a6d80b280cc_10 e
example : tests check_6a6d80b280cc_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十八条（节选）　在港区内进行水上水下施工作业以及设置非港航业务标志的，应当经县级交通运输主管部门批准，并设置标志和显示信号，
并列行为核对
-/
def check_6a6d80b280cc_18 : Rule := ⟨"在港区内进行水上水下施工作业以及设置非港航业务标志的，", "经县级交通运输主管部门批准", .none, "设置标志和显示信号"⟩
theorem rule_6a6d80b280cc_18 (e : Evidence) :
    review check_6a6d80b280cc_18 e = .met ↔ fulfilled check_6a6d80b280cc_18 e :=
  met_iff check_6a6d80b280cc_18 e
example : tests check_6a6d80b280cc_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第二十三条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者应当按照国家规定在排污口安装、使用、维护水污染物排放自动监测设备，开展监控、自动监测，与生态环境主管部门的监控设备联网，并保证自动监测设备正常运行，
并列行为核对
-/
def check_57107dad1d56_23 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "按照国家规定在排污口安装、使用、维护水污染物排放自动监测设备，开展监控、自动监测，与生态环境主管部门的监控设备联网", .none, "保证自动监测设备正常运行"⟩
theorem rule_57107dad1d56_23 (e : Evidence) :
    review check_57107dad1d56_23 e = .met ↔ fulfilled check_57107dad1d56_23 e :=
  met_iff check_57107dad1d56_23 e
example : tests check_57107dad1d56_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第二十九条（节选）　从事测绘质量检验业务的机构应当按照法定程序、标准规范和技术设计要求开展检验工作，客观、公正做出检验结论，并对检验结果负责。
并列行为核对
-/
def check_089c427b2d2f_29 : Rule := ⟨"从事测绘质量检验业务的机构", "按照法定程序、标准规范和技术设计要求开展检验工作，客观、公正做出检验结论", .none, "对检验结果负责"⟩
theorem rule_089c427b2d2f_29 (e : Evidence) :
    review check_089c427b2d2f_29 e = .met ↔ fulfilled check_089c427b2d2f_29 e :=
  met_iff check_089c427b2d2f_29 e
example : tests check_089c427b2d2f_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第四十四条（节选）　测绘人员使用永久性测量标志，应当持有测绘作业证件，并保证测量标志的完好。
并列行为核对
-/
def check_e5abfe534a05_44 : Rule := ⟨"测绘人员使用永久性测量标志，", "持有测绘作业证件", .none, "保证测量标志的完好"⟩
theorem rule_e5abfe534a05_44 (e : Evidence) :
    review check_e5abfe534a05_44 e = .met ↔ fulfilled check_e5abfe534a05_44 e :=
  met_iff check_e5abfe534a05_44 e
example : tests check_e5abfe534a05_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第四十三条（节选）　造成衣物损坏、串染色、遗失的，经营者应当退还收取的费用，并承担赔偿责任。
并列行为核对
-/
def check_79513a30ca8f_43 : Rule := ⟨"造成衣物损坏、串染色、遗失的，经营者", "退还收取的费用", .none, "承担赔偿责任"⟩
theorem rule_79513a30ca8f_43 (e : Evidence) :
    review check_79513a30ca8f_43 e = .met ↔ fulfilled check_79513a30ca8f_43 e :=
  met_iff check_79513a30ca8f_43 e
example : tests check_79513a30ca8f_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第五十五条（节选）　各级人民政府对消费者权益保护委员会依法履行职责应当予以支持、指导和帮助，并给予必要的经费保障。
并列行为核对
-/
def check_79513a30ca8f_55 : Rule := ⟨"各级人民政府对消费者权益保护委员会依法履行职责", "予以支持、指导和帮助", .none, "给予必要的经费保障"⟩
theorem rule_79513a30ca8f_55 (e : Evidence) :
    review check_79513a30ca8f_55 e = .met ↔ fulfilled check_79513a30ca8f_55 e :=
  met_iff check_79513a30ca8f_55 e
example : tests check_79513a30ca8f_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十四条（节选）　委托书应当载明委托的具体事项、权限、期限等内容，并向社会公布。
并列公开核对
-/
def check_a983eb2c3aed_64 : Rule := ⟨"委托书", "载明委托的具体事项、权限、期限等内容", .audience "向社会", "公布"⟩
theorem rule_a983eb2c3aed_64 (e : Evidence) :
    review check_a983eb2c3aed_64 e = .met ↔ fulfilled check_a983eb2c3aed_64 e :=
  met_iff check_a983eb2c3aed_64 e
example : tests check_a983eb2c3aed_64 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第二十四条（节选）　煤炭、石油、天然气开发单位应当按照排污许可证的要求和有关标准规范，依法对所排放的污染物自行监测，公开企业环境信息，并保存原始监测记录和管理台账，
并列行为核对
-/
def check_92a292533651_24 : Rule := ⟨"煤炭、石油、天然气开发单位", "按照排污许可证的要求和有关标准规范，依法对所排放的污染物自行监测，公开企业环境信息", .none, "保存原始监测记录和管理台账"⟩
theorem rule_92a292533651_24 (e : Evidence) :
    review check_92a292533651_24 e = .met ↔ fulfilled check_92a292533651_24 e :=
  met_iff check_92a292533651_24 e
example : tests check_92a292533651_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第十四条（节选）　从事燃气工程勘察、设计、施工和监理活动的单位，应当具备相应等级的资质，在其资质许可的范围内承揽燃气工程，并执行国家和省有关技术规范和标准。
并列行为核对
-/
def check_5a07a741cbbe_14 : Rule := ⟨"从事燃气工程勘察、设计、施工和监理活动的单位，", "具备相应等级的资质，在其资质许可的范围内承揽燃气工程", .none, "执行国家和省有关技术规范和标准"⟩
theorem rule_5a07a741cbbe_14 (e : Evidence) :
    review check_5a07a741cbbe_14 e = .met ↔ fulfilled check_5a07a741cbbe_14 e :=
  met_iff check_5a07a741cbbe_14 e
example : tests check_5a07a741cbbe_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第十七条（节选）　从事燃气经营活动的企业，应当取得燃气经营许可证，并按照许可的经营范围、期限和规模从事燃气经营活动。
并列行为核对
-/
def check_5a07a741cbbe_17 : Rule := ⟨"从事燃气经营活动的企业，", "取得燃气经营许可证", .none, "按照许可的经营范围、期限和规模从事燃气经营活动"⟩
theorem rule_5a07a741cbbe_17 (e : Evidence) :
    review check_5a07a741cbbe_17 e = .met ↔ fulfilled check_5a07a741cbbe_17 e :=
  met_iff check_5a07a741cbbe_17 e
example : tests check_5a07a741cbbe_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第十四条（节选）　物业服务区域的划分应当考虑共用设施设备、建筑物规模、社区建设等因素，按照相对独立、便于服务的原则划定，并在物业服务区域内显著位置公示。
并列行为核对
-/
def check_8fbd45f5ed53_14 : Rule := ⟨"物业服务区域的划分", "考虑共用设施设备、建筑物规模、社区建设等因素，按照相对独立、便于服务的原则划定", .none, "在物业服务区域内显著位置公示"⟩
theorem rule_8fbd45f5ed53_14 (e : Evidence) :
    review check_8fbd45f5ed53_14 e = .met ↔ fulfilled check_8fbd45f5ed53_14 e :=
  met_iff check_8fbd45f5ed53_14 e
example : tests check_8fbd45f5ed53_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第六条（节选）　特种设备生产、使用单位应当建立健全并严格执行特种设备安全、节能管理制度和岗位安全、节能责任制度。
并列行为核对
-/
def check_0d63188a0bfd_6 : Rule := ⟨"特种设备生产、使用单位", "建立健全", .none, "严格执行特种设备安全、节能管理制度和岗位安全、节能责任制度"⟩
theorem rule_0d63188a0bfd_6 (e : Evidence) :
    review check_0d63188a0bfd_6 e = .met ↔ fulfilled check_0d63188a0bfd_6 e :=
  met_iff check_0d63188a0bfd_6 e
example : tests check_0d63188a0bfd_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第二十六条（节选）　在经营期限内，园区经营者转让经营的，应当事先向县级以上农业农村行政主管部门提交转让经营的书面说明，并附具参与各方协商一致的转让协议，
并列行为核对
-/
def check_959e08de7261_26 : Rule := ⟨"在经营期限内，园区经营者转让经营的，", "事先向县级以上农业农村行政主管部门提交转让经营的书面说明", .none, "附具参与各方协商一致的转让协议"⟩
theorem rule_959e08de7261_26 (e : Evidence) :
    review check_959e08de7261_26 e = .met ↔ fulfilled check_959e08de7261_26 e :=
  met_iff check_959e08de7261_26 e
example : tests check_959e08de7261_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第十一条（节选）　应当对受托方开展的监测活动进行监督，按规定建立环境管理台账并记录相关信息。
并列行为核对
-/
def check_459b02bc5b9d_11 : Rule := ⟨"", "对受托方开展的监测活动进行监督，按规定建立环境管理台账", .none, "记录相关信息"⟩
theorem rule_459b02bc5b9d_11 (e : Evidence) :
    review check_459b02bc5b9d_11 e = .met ↔ fulfilled check_459b02bc5b9d_11 e :=
  met_iff check_459b02bc5b9d_11 e
example : tests check_459b02bc5b9d_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十三条（节选）　已经取得畜禽定点屠宰许可的定点屠宰厂（场），需要改建、扩建的，应当向县级畜牧兽医主管部门提出申请，并提交相关资料。
并列行为核对
-/
def check_68a00af2e0b4_13 : Rule := ⟨"已经取得畜禽定点屠宰许可的定点屠宰厂（场），需要改建、扩建的，", "向县级畜牧兽医主管部门提出申请", .none, "提交相关资料"⟩
theorem rule_68a00af2e0b4_13 (e : Evidence) :
    review check_68a00af2e0b4_13 e = .met ↔ fulfilled check_68a00af2e0b4_13 e :=
  met_iff check_68a00af2e0b4_13 e
example : tests check_68a00af2e0b4_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第十九条（节选）　国家机关、法律法规授权组织等公共信用信息提供单位，应当按照公共信用信息目录记录、存储本单位产生和获取的公共信用信息，并按规定及时、准确、完整地将其归集至信用信息共享平台。
并列行为核对
-/
def check_4f2315f8572f_19 : Rule := ⟨"国家机关、法律法规授权组织等公共信用信息提供单位，", "按照公共信用信息目录记录、存储本单位产生和获取的公共信用信息", .none, "按规定及时、准确、完整地将其归集至信用信息共享平台"⟩
theorem rule_4f2315f8572f_19 (e : Evidence) :
    review check_4f2315f8572f_19 e = .met ↔ fulfilled check_4f2315f8572f_19 e :=
  met_iff check_4f2315f8572f_19 e
example : tests check_4f2315f8572f_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第八条（节选）　设区的市水行政主管部门应当会同市发展改革等主管部门，依据本行政区域用水总量和用水强度控制指标，制定各县（市、区）用水总量和用水强度控制指标，并报省水行政主管部门。
并列行为核对
-/
def check_d0ebfe740a93_8 : Rule := ⟨"设区的市水行政主管部门", "会同市发展改革等主管部门，依据本行政区域用水总量和用水强度控制指标，制定各县（市、区）用水总量和用水强度控制指标", .none, "报省水行政主管部门"⟩
theorem rule_d0ebfe740a93_8 (e : Evidence) :
    review check_d0ebfe740a93_8 e = .met ↔ fulfilled check_d0ebfe740a93_8 e :=
  met_iff check_d0ebfe740a93_8 e
example : tests check_d0ebfe740a93_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第二十五条（节选）　向社会提供计量校准服务的机构（包括其设立的分支机构），应当具备与校准服务相适应的计量标准器具、场所、人员、环境、设施等条件，并建立相应的工作制度和管理制度。
并列行为核对
-/
def check_8f2b8b2069c3_25 : Rule := ⟨"向社会提供计量校准服务的机构（包括其设立的分支机构），", "具备与校准服务相适应的计量标准器具、场所、人员、环境、设施等条件", .none, "建立相应的工作制度和管理制度"⟩
theorem rule_8f2b8b2069c3_25 (e : Evidence) :
    review check_8f2b8b2069c3_25 e = .met ↔ fulfilled check_8f2b8b2069c3_25 e :=
  met_iff check_8f2b8b2069c3_25 e
example : tests check_8f2b8b2069c3_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第二十三条（节选）　县级以上地震工作主管部门和地震监测台网的管理单位及其工作人员，应当加强地震监测设施的维护和管理，保证及时、准确、安全地检测、传输、存贮、报送地震监测信息，并建立完整的地震监测信息资料档案。
并列行为核对
-/
def check_0e4ea36d8450_23 : Rule := ⟨"县级以上地震工作主管部门和地震监测台网的管理单位及其工作人员，", "加强地震监测设施的维护和管理，保证及时、准确、安全地检测、传输、存贮、报送地震监测信息", .none, "建立完整的地震监测信息资料档案"⟩
theorem rule_0e4ea36d8450_23 (e : Evidence) :
    review check_0e4ea36d8450_23 e = .met ↔ fulfilled check_0e4ea36d8450_23 e :=
  met_iff check_0e4ea36d8450_23 e
example : tests check_0e4ea36d8450_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第十一条（节选）　县级以上文化主管部门和其他有关部门进行非物质文化遗产调查，应当收集属于非物质文化遗产组成部分的代表性实物，整理调查工作中取得的资料，并妥善保存，
并列行为核对
-/
def check_cd97ca87bbe7_11 : Rule := ⟨"县级以上文化主管部门和其他有关部门进行非物质文化遗产调查，", "收集属于非物质文化遗产组成部分的代表性实物，整理调查工作中取得的资料", .none, "妥善保存"⟩
theorem rule_cd97ca87bbe7_11 (e : Evidence) :
    review check_cd97ca87bbe7_11 e = .met ↔ fulfilled check_cd97ca87bbe7_11 e :=
  met_iff check_cd97ca87bbe7_11 e
example : tests check_cd97ca87bbe7_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第六十一条（节选）　街道办事处、各类开发区(新区、工业园区等)，应当根据规定编制预算决算草案，进行预算管理活动，并接受授予其预算管理权限的人民政府的同级人民代表大会及其常务委员会的审查监督。
并列行为核对
-/
def check_6fa6cdae210a_61 : Rule := ⟨"街道办事处、各类开发区(新区、工业园区等)，", "根据规定编制预算决算草案，进行预算管理活动", .none, "接受授予其预算管理权限的人民政府的同级人民代表大会及其常务委员会的审查监督"⟩
theorem rule_6fa6cdae210a_61 (e : Evidence) :
    review check_6fa6cdae210a_61 e = .met ↔ fulfilled check_6fa6cdae210a_61 e :=
  met_iff check_6fa6cdae210a_61 e
example : tests check_6fa6cdae210a_61 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
