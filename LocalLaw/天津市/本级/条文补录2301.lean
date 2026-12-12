import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第二十二条（节选）　市和区、县人民政府义务植树主管部门收取的绿化费应当用于绿化造林，专款专用，并每年向缴费单位通报使用情况。
并列时效核对
-/
def check_89eb8488d368_22 : Rule := ⟨"市和区、县人民政府义务植树主管部门收取的绿化费", "用于绿化造林，专款专用", .timing "每年", "向缴费单位通报使用情况"⟩
theorem rule_89eb8488d368_22 (e : Evidence) :
    review check_89eb8488d368_22 e = .met ↔ fulfilled check_89eb8488d368_22 e :=
  met_iff check_89eb8488d368_22 e
example : tests check_89eb8488d368_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第十四条（节选）　捐献人体器官应当由本人以书面形式表示捐献意愿，并向人体器官捐献登记机构办理登记手续。
并列行为核对
-/
def check_d49b3a6daff5_14 : Rule := ⟨"捐献人体器官", "由本人以书面形式表示捐献意愿", .none, "向人体器官捐献登记机构办理登记手续"⟩
theorem rule_d49b3a6daff5_14 (e : Evidence) :
    review check_d49b3a6daff5_14 e = .met ↔ fulfilled check_d49b3a6daff5_14 e :=
  met_iff check_d49b3a6daff5_14 e
example : tests check_d49b3a6daff5_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十四条（节选）　人体器官捐献协调员、医务人员依法开展人体器官捐献工作，其合法权益受法律保护，相关单位和个人应当予以支持和协助，并提供便利条件。
并列行为核对
-/
def check_d49b3a6daff5_24 : Rule := ⟨"人体器官捐献协调员、医务人员依法开展人体器官捐献工作，其合法权益受法律保护，相关单位和个人", "予以支持和协助", .none, "提供便利条件"⟩
theorem rule_d49b3a6daff5_24 (e : Evidence) :
    review check_d49b3a6daff5_24 e = .met ↔ fulfilled check_d49b3a6daff5_24 e :=
  met_iff check_d49b3a6daff5_24 e
example : tests check_d49b3a6daff5_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第九条（节选）　卫生健康主管部门和教育、科技、文化和旅游、民政等部门，应当把人口与计划生育宣传教育工作作为一项重要任务纳入工作计划并组织实施。
并列行为核对
-/
def check_a0fc0b3c2f55_9 : Rule := ⟨"卫生健康主管部门和教育、科技、文化和旅游、民政等部门，", "把人口与计划生育宣传教育工作作为一项重要任务纳入工作计划", .none, "组织实施"⟩
theorem rule_a0fc0b3c2f55_9 (e : Evidence) :
    review check_a0fc0b3c2f55_9 e = .met ↔ fulfilled check_a0fc0b3c2f55_9 e :=
  met_iff check_a0fc0b3c2f55_9 e
example : tests check_a0fc0b3c2f55_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第二十九条（节选）　在国家提倡一对夫妻生育一个子女期间，按照规定应当享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助，并在老年人福利、养老服务等方面给予必要的优先和照顾。
并列行为核对
-/
def check_a0fc0b3c2f55_29 : Rule := ⟨"在国家提倡一对夫妻生育一个子女期间，按照规定", "享受计划生育家庭老年人奖励扶助的，继续享受相关奖励扶助", .none, "在老年人福利、养老服务等方面给予必要的优先和照顾"⟩
theorem rule_a0fc0b3c2f55_29 (e : Evidence) :
    review check_a0fc0b3c2f55_29 e = .met ↔ fulfilled check_a0fc0b3c2f55_29 e :=
  met_iff check_a0fc0b3c2f55_29 e
example : tests check_a0fc0b3c2f55_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十六条（节选）　使用高射炮、火箭发射装置等进行人工影响天气作业，区气象主管机构应当事先向飞行管制部门申请，并严格按照批准的空域和时限实施作业，
并列行为核对
-/
def check_f6cb13ad1e55_16 : Rule := ⟨"使用高射炮、火箭发射装置等进行人工影响天气作业，区气象主管机构", "事先向飞行管制部门申请", .none, "严格按照批准的空域和时限实施作业"⟩
theorem rule_f6cb13ad1e55_16 (e : Evidence) :
    review check_f6cb13ad1e55_16 e = .met ↔ fulfilled check_f6cb13ad1e55_16 e :=
  met_iff check_f6cb13ad1e55_16 e
example : tests check_f6cb13ad1e55_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十九条（节选）　市和区人民政府应当深化与高等学校的合作，制定并落实求职、落户、购房、创新创业等支持政策，
并列行为核对
-/
def check_78f151ec4977_29 : Rule := ⟨"市和区人民政府", "深化与高等学校的合作，制定", .none, "落实求职、落户、购房、创新创业等支持政策"⟩
theorem rule_78f151ec4977_29 (e : Evidence) :
    review check_78f151ec4977_29 e = .met ↔ fulfilled check_78f151ec4977_29 e :=
  met_iff check_78f151ec4977_29 e
example : tests check_78f151ec4977_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第十一条（节选）　市人大法制委员会在审议法规草案时，应当认真研究各方面提出的意见，作为修改法规草案的重要参考，并将采纳情况向市人大常委会作出说明。
并列行为核对
-/
def check_732543c7aafd_11 : Rule := ⟨"市人大法制委员会在审议法规草案时，", "认真研究各方面提出的意见，作为修改法规草案的重要参考", .none, "将采纳情况向市人大常委会作出说明"⟩
theorem rule_732543c7aafd_11 (e : Evidence) :
    review check_732543c7aafd_11 e = .met ↔ fulfilled check_732543c7aafd_11 e :=
  met_iff check_732543c7aafd_11 e
example : tests check_732543c7aafd_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第四十一条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
并列行为核对
-/
def check_0c36f6d1d318_41 : Rule := ⟨"制定机关", "按照处理意见办理", .none, "反馈相关情况"⟩
theorem rule_0c36f6d1d318_41 (e : Evidence) :
    review check_0c36f6d1d318_41 e = .met ↔ fulfilled check_0c36f6d1d318_41 e :=
  met_iff check_0c36f6d1d318_41 e
example : tests check_0c36f6d1d318_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十四条（节选）　财政、发展改革、市场监督管理等部门应当按照规定清理规范涉企行政事业性收费，及时向社会公布涉企行政事业性收费目录清单，并实行动态管理。
并列行为核对
-/
def check_f1fa9058ea0b_24 : Rule := ⟨"财政、发展改革、市场监督管理等部门", "按照规定清理规范涉企行政事业性收费，及时向社会公布涉企行政事业性收费目录清单", .none, "实行动态管理"⟩
theorem rule_f1fa9058ea0b_24 (e : Evidence) :
    review check_f1fa9058ea0b_24 e = .met ↔ fulfilled check_f1fa9058ea0b_24 e :=
  met_iff check_f1fa9058ea0b_24 e
example : tests check_f1fa9058ea0b_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第三十三条（节选）　市和区电力管理部门应当推动电力需求侧管理工作，建立健全电力需求侧管理运行机制并组织实施，
并列行为核对
-/
def check_1932c9dd51bc_33 : Rule := ⟨"市和区电力管理部门", "推动电力需求侧管理工作，建立健全电力需求侧管理运行机制", .none, "组织实施"⟩
theorem rule_1932c9dd51bc_33 (e : Evidence) :
    review check_1932c9dd51bc_33 e = .met ↔ fulfilled check_1932c9dd51bc_33 e :=
  met_iff check_1932c9dd51bc_33 e
example : tests check_1932c9dd51bc_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十条（节选）　市建设行政管理部门会同有关部门组织编制居住区公共服务设施配置标准，其中社区商业设施配置标准应当征求市商务行政管理部门意见，并将全市商业布局规划中的相关指标要求纳入配置标准。
并列行为核对
-/
def check_40171d116b14_10 : Rule := ⟨"市建设行政管理部门会同有关部门组织编制居住区公共服务设施配置标准，其中社区商业设施配置标准", "征求市商务行政管理部门意见", .none, "将全市商业布局规划中的相关指标要求纳入配置标准"⟩
theorem rule_40171d116b14_10 (e : Evidence) :
    review check_40171d116b14_10 e = .met ↔ fulfilled check_40171d116b14_10 e :=
  met_iff check_40171d116b14_10 e
example : tests check_40171d116b14_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十六条（节选）　获得精神文明表彰情况，应当记入企业、个人信用记录，并纳入公共信用信息平台。
并列行为核对
-/
def check_11b3d906f18f_46 : Rule := ⟨"获得精神文明表彰情况，", "记入企业、个人信用记录", .none, "纳入公共信用信息平台"⟩
theorem rule_11b3d906f18f_46 (e : Evidence) :
    review check_11b3d906f18f_46 e = .met ↔ fulfilled check_11b3d906f18f_46 e :=
  met_iff check_11b3d906f18f_46 e
example : tests check_11b3d906f18f_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第五条（节选）　市人民政府应当根据国家基本公共文化服务指导标准，结合本市实际需求、财政能力和文化特色，制定并调整本市基本公共文化服务实施标准。
并列行为核对
-/
def check_41fc1e2ce7db_5 : Rule := ⟨"市人民政府", "根据国家基本公共文化服务指导标准，结合本市实际需求、财政能力和文化特色，制定", .none, "调整本市基本公共文化服务实施标准"⟩
theorem rule_41fc1e2ce7db_5 (e : Evidence) :
    review check_41fc1e2ce7db_5 e = .met ↔ fulfilled check_41fc1e2ce7db_5 e :=
  met_iff check_41fc1e2ce7db_5 e
example : tests check_41fc1e2ce7db_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十五条（节选）　公共文化设施的选址，应当征求公众意见，遵循服务人口集中、交通便利、方便群众参与且易于疏散的原则，符合公共文化设施的功能和特点，并在公共文化设施专项规划中予以明确。
并列行为核对
-/
def check_41fc1e2ce7db_15 : Rule := ⟨"公共文化设施的选址，", "征求公众意见，遵循服务人口集中、交通便利、方便群众参与且易于疏散的原则，符合公共文化设施的功能和特点", .none, "在公共文化设施专项规划中予以明确"⟩
theorem rule_41fc1e2ce7db_15 (e : Evidence) :
    review check_41fc1e2ce7db_15 e = .met ↔ fulfilled check_41fc1e2ce7db_15 e :=
  met_iff check_41fc1e2ce7db_15 e
example : tests check_41fc1e2ce7db_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十三条（节选）　根据公共电信基础设施有关规划建设的需要，机关、企事业单位和公共机构等所属公共设施，市政设施、公路、铁路、机场、地铁等公共设施应当向公共电信基础设施建设开放，并提供通行便利。
并列行为核对
-/
def check_ee90328799ee_13 : Rule := ⟨"根据公共电信基础设施有关规划建设的需要，机关、企事业单位和公共机构等所属公共设施，市政设施、公路、铁路、机场、地铁等公共设施", "向公共电信基础设施建设开放", .none, "提供通行便利"⟩
theorem rule_ee90328799ee_13 (e : Evidence) :
    review check_ee90328799ee_13 e = .met ↔ fulfilled check_ee90328799ee_13 e :=
  met_iff check_ee90328799ee_13 e
example : tests check_ee90328799ee_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十五条（节选）　因城市总体规划调整、城市重大基础设施建设、国家重点工程建设、城市重大防灾救灾项目的需要，确需占用公园用地的，应当经市市容园林行政管理部门同意，并按照有关规定办理相关手续。
并列行为核对
-/
def check_f36e820925ef_15 : Rule := ⟨"因城市总体规划调整、城市重大基础设施建设、国家重点工程建设、城市重大防灾救灾项目的需要，确需占用公园用地的，", "经市市容园林行政管理部门同意", .none, "按照有关规定办理相关手续"⟩
theorem rule_f36e820925ef_15 (e : Evidence) :
    review check_f36e820925ef_15 e = .met ↔ fulfilled check_f36e820925ef_15 e :=
  met_iff check_f36e820925ef_15 e
example : tests check_f36e820925ef_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第十六条（节选）　在公园内进行工程施工、设施设备维修时，应当在施工现场进行围挡，设置安全警示标志，并保持现场环境整洁。
并列行为核对
-/
def check_f36e820925ef_16 : Rule := ⟨"在公园内进行工程施工、设施设备维修时，", "在施工现场进行围挡，设置安全警示标志", .none, "保持现场环境整洁"⟩
theorem rule_f36e820925ef_16 (e : Evidence) :
    review check_f36e820925ef_16 e = .met ↔ fulfilled check_f36e820925ef_16 e :=
  met_iff check_f36e820925ef_16 e
example : tests check_f36e820925ef_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第十四条（节选）　养老服务设施应当按照国家和本市规定的建设标准和技术规范进行建设，并符合无障碍环境、消防安全、环境保护等有关要求。
并列行为核对
-/
def check_c1f051990a50_14 : Rule := ⟨"养老服务设施", "按照国家和本市规定的建设标准和技术规范进行建设", .none, "符合无障碍环境、消防安全、环境保护等有关要求"⟩
theorem rule_c1f051990a50_14 (e : Evidence) :
    review check_c1f051990a50_14 e = .met ↔ fulfilled check_c1f051990a50_14 e :=
  met_iff check_c1f051990a50_14 e
example : tests check_c1f051990a50_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae57063176c
原文节选
第十九条（节选）　农业机械试验鉴定机构应当按照规定对农业机械产品进行适用性、安全性和可靠性检测，作出技术评价，并公布检测结果，
并列行为核对
-/
def check_140d55b85f46_19 : Rule := ⟨"农业机械试验鉴定机构", "按照规定对农业机械产品进行适用性、安全性和可靠性检测，作出技术评价", .none, "公布检测结果"⟩
theorem rule_140d55b85f46_19 (e : Evidence) :
    review check_140d55b85f46_19 e = .met ↔ fulfilled check_140d55b85f46_19 e :=
  met_iff check_140d55b85f46_19 e
example : tests check_140d55b85f46_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十七条（节选）　国家支持农业和农村经济发展的建设项目，有条件的农民专业合作社申报该项目时，有关部门应当加强指导并提供相关服务。
并列行为核对
-/
def check_d0155772349b_17 : Rule := ⟨"国家支持农业和农村经济发展的建设项目，有条件的农民专业合作社申报该项目时，有关部门", "加强指导", .none, "提供相关服务"⟩
theorem rule_d0155772349b_17 (e : Evidence) :
    review check_d0155772349b_17 e = .met ↔ fulfilled check_d0155772349b_17 e :=
  met_iff check_d0155772349b_17 e
example : tests check_d0155772349b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第九条（节选）　应当扶持具有本地产业特色的实践、实训基地建设，给予资金、场地、设施等支持，并对农民教育培训示范机构在教学设施设备等方面提供保障。
并列行为核对
-/
def check_4cf63227d35b_9 : Rule := ⟨"", "扶持具有本地产业特色的实践、实训基地建设，给予资金、场地、设施等支持", .none, "对农民教育培训示范机构在教学设施设备等方面提供保障"⟩
theorem rule_4cf63227d35b_9 (e : Evidence) :
    review check_4cf63227d35b_9 e = .met ↔ fulfilled check_4cf63227d35b_9 e :=
  met_iff check_4cf63227d35b_9 e
example : tests check_4cf63227d35b_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十七条（节选）　应当利用广播、电视、网络等形式，采取互动式教学方法，开展远程教育培训，并逐步完善远程教育培训系统。
并列行为核对
-/
def check_4cf63227d35b_17 : Rule := ⟨"", "利用广播、电视、网络等形式，采取互动式教学方法，开展远程教育培训", .none, "逐步完善远程教育培训系统"⟩
theorem rule_4cf63227d35b_17 (e : Evidence) :
    review check_4cf63227d35b_17 e = .met ↔ fulfilled check_4cf63227d35b_17 e :=
  met_iff check_4cf63227d35b_17 e
example : tests check_4cf63227d35b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十一条（节选）　听证机构应当在听证会召开的三日前确定旁听人名单并通知旁听人。
并列行为核对
-/
def check_e57897d929e7_11 : Rule := ⟨"听证机构", "在听证会召开的三日前确定旁听人名单", .none, "通知旁听人"⟩
theorem rule_e57897d929e7_11 (e : Evidence) :
    review check_e57897d929e7_11 e = .met ↔ fulfilled check_e57897d929e7_11 e :=
  met_iff check_e57897d929e7_11 e
example : tests check_e57897d929e7_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第四条（节选）　劳动保障监察应当遵循公正与公开、监察与服务相结合的原则，并接受社会的监督。
并列行为核对
-/
def check_fdd56c4e47df_4 : Rule := ⟨"劳动保障监察", "遵循公正与公开、监察与服务相结合的原则", .none, "接受社会的监督"⟩
theorem rule_fdd56c4e47df_4 (e : Evidence) :
    review check_fdd56c4e47df_4 e = .met ↔ fulfilled check_fdd56c4e47df_4 e :=
  met_iff check_fdd56c4e47df_4 e
example : tests check_fdd56c4e47df_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a56b812ef3
原文节选
第十六条（节选）　劳动保障监察应当由两名以上劳动保障监察人员共同进行，出示执法证件，并告知被检查单位监察的内容、要求和法律依据。
并列行为核对
-/
def check_fdd56c4e47df_16 : Rule := ⟨"劳动保障监察", "由两名以上劳动保障监察人员共同进行，出示执法证件", .none, "告知被检查单位监察的内容、要求和法律依据"⟩
theorem rule_fdd56c4e47df_16 (e : Evidence) :
    review check_fdd56c4e47df_16 e = .met ↔ fulfilled check_fdd56c4e47df_16 e :=
  met_iff check_fdd56c4e47df_16 e
example : tests check_fdd56c4e47df_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第十八条（节选）　已经取得销售许可证的预售商品房整体转让的，双方应当向房地产行政主管部门办理商品房销售许可证变更登记手续，并且通知购房人。
并列行为核对
-/
def check_9e9379235293_18 : Rule := ⟨"已经取得销售许可证的预售商品房整体转让的，双方", "向房地产行政主管部门办理商品房销售许可证变更登记手续", .none, "通知购房人"⟩
theorem rule_9e9379235293_18 (e : Evidence) :
    review check_9e9379235293_18 e = .met ↔ fulfilled check_9e9379235293_18 e :=
  met_iff check_9e9379235293_18 e
example : tests check_9e9379235293_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十二条（节选）　受委托从事土壤污染风险管控和修复的单位应当具备相应的专业能力，对其出具的各类报告的真实性、准确性、完整性负责，并按照约定对风险管控、修复、后期管理等活动结果负责。
并列行为核对
-/
def check_3edf90c2581f_32 : Rule := ⟨"受委托从事土壤污染风险管控和修复的单位", "具备相应的专业能力，对其出具的各类报告的真实性、准确性、完整性负责", .none, "按照约定对风险管控、修复、后期管理等活动结果负责"⟩
theorem rule_3edf90c2581f_32 (e : Evidence) :
    review check_3edf90c2581f_32 e = .met ↔ fulfilled check_3edf90c2581f_32 e :=
  met_iff check_3edf90c2581f_32 e
example : tests check_3edf90c2581f_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十九条（节选）　生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，应当依法公开土壤污染状况和防治信息，并将依法查处的违法信息及处罚结果纳入信用信息共享平台和市场主体信用信息公示系统，
并列行为核对
-/
def check_3edf90c2581f_49 : Rule := ⟨"生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，", "依法公开土壤污染状况和防治信息", .none, "将依法查处的违法信息及处罚结果纳入信用信息共享平台和市场主体信用信息公示系统"⟩
theorem rule_3edf90c2581f_49 (e : Evidence) :
    review check_3edf90c2581f_49 e = .met ↔ fulfilled check_3edf90c2581f_49 e :=
  met_iff check_3edf90c2581f_49 e
example : tests check_3edf90c2581f_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十七条（节选）　组织编制机关应当向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告并附具征求意见的情况。
并列行为核对
-/
def check_c2f1437f4504_27 : Rule := ⟨"组织编制机关", "向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_c2f1437f4504_27 (e : Evidence) :
    review check_c2f1437f4504_27 e = .met ↔ fulfilled check_c2f1437f4504_27 e :=
  met_iff check_c2f1437f4504_27 e
example : tests check_c2f1437f4504_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第十条（节选）　城市供水设施建设，应当由具有相应资质的设计、施工单位承担，并符合国家和本市的相关技术标准和规范。
并列行为核对
-/
def check_bbd99c4fbf77_10 : Rule := ⟨"城市供水设施建设，", "由具有相应资质的设计、施工单位承担", .none, "符合国家和本市的相关技术标准和规范"⟩
theorem rule_bbd99c4fbf77_10 (e : Evidence) :
    review check_bbd99c4fbf77_10 e = .met ↔ fulfilled check_bbd99c4fbf77_10 e :=
  met_iff check_bbd99c4fbf77_10 e
example : tests check_bbd99c4fbf77_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三十二条（节选）　用户需要水表分户、移表、增容、变更的，应当到供水企业办理相关手续，并按照有关规定交纳费用，
并列行为核对
-/
def check_bbd99c4fbf77_32 : Rule := ⟨"用户需要水表分户、移表、增容、变更的，", "到供水企业办理相关手续", .none, "按照有关规定交纳费用"⟩
theorem rule_bbd99c4fbf77_32 (e : Evidence) :
    review check_bbd99c4fbf77_32 e = .met ↔ fulfilled check_bbd99c4fbf77_32 e :=
  met_iff check_bbd99c4fbf77_32 e
example : tests check_bbd99c4fbf77_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三十三条（节选）　工程建设需要临时使用城市供水的，建设单位应当在办理用水计划指标后，与供水企业签订临时用水协议，并按照约定使用。
并列行为核对
-/
def check_bbd99c4fbf77_33 : Rule := ⟨"工程建设需要临时使用城市供水的，建设单位", "在办理用水计划指标后，与供水企业签订临时用水协议", .none, "按照约定使用"⟩
theorem rule_bbd99c4fbf77_33 (e : Evidence) :
    review check_bbd99c4fbf77_33 e = .met ↔ fulfilled check_bbd99c4fbf77_33 e :=
  met_iff check_bbd99c4fbf77_33 e
example : tests check_bbd99c4fbf77_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十二条（节选）　企业事业单位投资建设城市道路，必须经城市道路管理部门批准，并符合城市总体规划和城市道路技术规范。
并列行为核对
-/
def check_8bb03f697d33_12 : Rule := ⟨"企业事业单位投资建设城市道路，", "经城市道路管理部门批准", .none, "符合城市总体规划和城市道路技术规范"⟩
theorem rule_8bb03f697d33_12 (e : Evidence) :
    review check_8bb03f697d33_12 e = .met ↔ fulfilled check_8bb03f697d33_12 e :=
  met_iff check_8bb03f697d33_12 e
example : tests check_8bb03f697d33_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第三十二条（节选）　各种地下管线的产权单位，因管线事故进行抢修需要立即挖掘道路的，应当同时向城市道路管理部门口头通报，并在二十四小时内向城市道路管理部门补办手续。
并列行为核对
-/
def check_8bb03f697d33_32 : Rule := ⟨"各种地下管线的产权单位，因管线事故进行抢修需要立即挖掘道路的，", "同时向城市道路管理部门口头通报", .none, "在二十四小时内向城市道路管理部门补办手续"⟩
theorem rule_8bb03f697d33_32 (e : Evidence) :
    review check_8bb03f697d33_32 e = .met ↔ fulfilled check_8bb03f697d33_32 e :=
  met_iff check_8bb03f697d33_32 e
example : tests check_8bb03f697d33_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三十五条（节选）　城镇排水主管部门应当对城镇污水处理设施运营情况进行监督和考核，并将监督考核情况向社会公布。
并列行为核对
-/
def check_4973dc53ebc4_35 : Rule := ⟨"城镇排水主管部门", "对城镇污水处理设施运营情况进行监督和考核", .none, "将监督考核情况向社会公布"⟩
theorem rule_4973dc53ebc4_35 (e : Evidence) :
    review check_4973dc53ebc4_35 e = .met ↔ fulfilled check_4973dc53ebc4_35 e :=
  met_iff check_4973dc53ebc4_35 e
example : tests check_4973dc53ebc4_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十条（节选）　医疗保障经办机构、医疗保险费征收机构等应当按照职责分工及时为用人单位和参保人员建立档案，完整、准确记录基本医疗保险登记、缴费、待遇支付等个人权益的相关信息，并提供查询、咨询等相关服务。
并列行为核对
-/
def check_83ad3ddb4c04_30 : Rule := ⟨"医疗保障经办机构、医疗保险费征收机构等", "按照职责分工及时为用人单位和参保人员建立档案，完整、准确记录基本医疗保险登记、缴费、待遇支付等个人权益的相关信息", .none, "提供查询、咨询等相关服务"⟩
theorem rule_83ad3ddb4c04_30 (e : Evidence) :
    review check_83ad3ddb4c04_30 e = .met ↔ fulfilled check_83ad3ddb4c04_30 e :=
  met_iff check_83ad3ddb4c04_30 e
example : tests check_83ad3ddb4c04_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十三条（节选）　生态环境主管部门和其他负有环境保护监督管理职责的部门，应当将依法查处排污单位的违法行为及处罚结果及时向社会公布，并记入市场主体信用信息公示系统。
并列行为核对
-/
def check_9a0d228dba15_23 : Rule := ⟨"生态环境主管部门和其他负有环境保护监督管理职责的部门，", "将依法查处排污单位的违法行为及处罚结果及时向社会公布", .none, "记入市场主体信用信息公示系统"⟩
theorem rule_9a0d228dba15_23 (e : Evidence) :
    review check_9a0d228dba15_23 e = .met ↔ fulfilled check_9a0d228dba15_23 e :=
  met_iff check_9a0d228dba15_23 e
example : tests check_9a0d228dba15_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第三十一条（节选）　纳入排污许可证管理的向大气排放污染物的单位，应当按照规定向生态环境主管部门申请核发排污许可证，并按照排污许可证载明的污染物种类、排放总量指标等要求排放污染物，
并列行为核对
-/
def check_9a0d228dba15_31 : Rule := ⟨"纳入排污许可证管理的向大气排放污染物的单位，", "按照规定向生态环境主管部门申请核发排污许可证", .none, "按照排污许可证载明的污染物种类、排放总量指标等要求排放污染物"⟩
theorem rule_9a0d228dba15_31 (e : Evidence) :
    review check_9a0d228dba15_31 e = .met ↔ fulfilled check_9a0d228dba15_31 e :=
  met_iff check_9a0d228dba15_31 e
example : tests check_9a0d228dba15_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第十四条（节选）　本市各级人民代表大会代表中，应当保证有适当数量的妇女代表，并按照国家规定，
并列行为核对
-/
def check_a245b9d067f2_14 : Rule := ⟨"本市各级人民代表大会代表中，", "保证有适当数量的妇女代表", .none, "按照国家规定"⟩
theorem rule_a245b9d067f2_14 (e : Evidence) :
    review check_a245b9d067f2_14 e = .met ↔ fulfilled check_a245b9d067f2_14 e :=
  met_iff check_a245b9d067f2_14 e
example : tests check_a245b9d067f2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十八条（节选）　学校组织集体活动前，应当进行安全评估，采取必要的防范措施，并对学生进行安全教育。
并列行为核对
-/
def check_3812ede41d41_18 : Rule := ⟨"学校组织集体活动前，", "进行安全评估，采取必要的防范措施", .none, "对学生进行安全教育"⟩
theorem rule_3812ede41d41_18 (e : Evidence) :
    review check_3812ede41d41_18 e = .met ↔ fulfilled check_3812ede41d41_18 e :=
  met_iff check_3812ede41d41_18 e
example : tests check_3812ede41d41_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第二十七条（节选）　生产经营单位应当建立健全并落实安全风险分级管控制度，
并列行为核对
-/
def check_7628bfb9f148_27 : Rule := ⟨"生产经营单位", "建立健全", .none, "落实安全风险分级管控制度"⟩
theorem rule_7628bfb9f148_27 (e : Evidence) :
    review check_7628bfb9f148_27 e = .met ↔ fulfilled check_7628bfb9f148_27 e :=
  met_iff check_7628bfb9f148_27 e
example : tests check_7628bfb9f148_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第二十四条（节选）　有关单位和个人在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，应当事先征得宗教活动场所同意，并向相关主管部门依法办理相应手续。
并列行为核对
-/
def check_8b3b780d39d7_24 : Rule := ⟨"有关单位和个人在宗教活动场所内设立商业服务网点、举办陈列展览、拍摄电影电视片和开展其他活动，", "事先征得宗教活动场所同意", .none, "向相关主管部门依法办理相应手续"⟩
theorem rule_8b3b780d39d7_24 (e : Evidence) :
    review check_8b3b780d39d7_24 e = .met ↔ fulfilled check_8b3b780d39d7_24 e :=
  met_iff check_8b3b780d39d7_24 e
example : tests check_8b3b780d39d7_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十八条（节选）　教师应当取得国家规定的教师资格，并符合教师岗位聘用条件。
并列行为核对
-/
def check_a5d0d9d206bc_28 : Rule := ⟨"教师", "取得国家规定的教师资格", .none, "符合教师岗位聘用条件"⟩
theorem rule_a5d0d9d206bc_28 (e : Evidence) :
    review check_a5d0d9d206bc_28 e = .met ↔ fulfilled check_a5d0d9d206bc_28 e :=
  met_iff check_a5d0d9d206bc_28 e
example : tests check_a5d0d9d206bc_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十七条（节选）　根据需要组织防空警报试鸣的，必须经市人民政府批准，并在五日前发布公告。
并列行为核对
-/
def check_c64f659481e4_27 : Rule := ⟨"根据需要组织防空警报试鸣的，", "经市人民政府批准", .none, "在五日前发布公告"⟩
theorem rule_c64f659481e4_27 (e : Evidence) :
    review check_c64f659481e4_27 e = .met ↔ fulfilled check_c64f659481e4_27 e :=
  met_iff check_c64f659481e4_27 e
example : tests check_c64f659481e4_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第四十八条（节选）　有关机关、组织应当按照规定认真研究办理代表建议、批评和意见，与代表联系沟通，充分听取意见，并在规定期限内书面答复代表。
并列行为核对
-/
def check_05ecc0f8c64e_48 : Rule := ⟨"有关机关、组织", "按照规定认真研究办理代表建议、批评和意见，与代表联系沟通，充分听取意见", .none, "在规定期限内书面答复代表"⟩
theorem rule_05ecc0f8c64e_48 (e : Evidence) :
    review check_05ecc0f8c64e_48 e = .met ↔ fulfilled check_05ecc0f8c64e_48 e :=
  met_iff check_05ecc0f8c64e_48 e
example : tests check_05ecc0f8c64e_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十九条（节选）　市和区人民政府应当采取措施，保障和改善区、乡镇国家农业技术推广机构专业技术人员的工作条件、生活条件和待遇，并按照国家规定给予补贴，
并列行为核对
-/
def check_dbe5e9489fa4_29 : Rule := ⟨"市和区人民政府", "采取措施，保障和改善区、乡镇国家农业技术推广机构专业技术人员的工作条件、生活条件和待遇", .none, "按照国家规定给予补贴"⟩
theorem rule_dbe5e9489fa4_29 (e : Evidence) :
    review check_dbe5e9489fa4_29 e = .met ↔ fulfilled check_dbe5e9489fa4_29 e :=
  met_iff check_dbe5e9489fa4_29 e
example : tests check_dbe5e9489fa4_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第八条（节选）　村民委员会及其成员应当遵守法律、法规和政策，遵守并组织实施村民自治章程、村规民约，
并列行为核对
-/
def check_0cb8576f97a7_8 : Rule := ⟨"村民委员会及其成员", "遵守法律、法规和政策，遵守", .none, "组织实施村民自治章程、村规民约"⟩
theorem rule_0cb8576f97a7_8 (e : Evidence) :
    review check_0cb8576f97a7_8 e = .met ↔ fulfilled check_0cb8576f97a7_8 e :=
  met_iff check_0cb8576f97a7_8 e
example : tests check_0cb8576f97a7_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十八条（节选）　公益林业建设、管理和重大林业基础设施的投资，应当纳入各级人民政府的财政预算，并予以优先安排。
并列行为核对
-/
def check_2e2c415bb730_38 : Rule := ⟨"公益林业建设、管理和重大林业基础设施的投资，", "纳入各级人民政府的财政预算", .none, "予以优先安排"⟩
theorem rule_2e2c415bb730_38 (e : Evidence) :
    review check_2e2c415bb730_38 e = .met ↔ fulfilled check_2e2c415bb730_38 e :=
  met_iff check_2e2c415bb730_38 e
example : tests check_2e2c415bb730_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d4f1043b4
原文节选
第二十七条（节选）　托儿所、幼儿园应当具备保护婴幼儿健康的卫生条件，并建立卫生保健制度。
并列行为核对
-/
def check_2f6c88a4c174_27 : Rule := ⟨"托儿所、幼儿园", "具备保护婴幼儿健康的卫生条件", .none, "建立卫生保健制度"⟩
theorem rule_2f6c88a4c174_27 (e : Evidence) :
    review check_2f6c88a4c174_27 e = .met ↔ fulfilled check_2f6c88a4c174_27 e :=
  met_iff check_2f6c88a4c174_27 e
example : tests check_2f6c88a4c174_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十三条（节选）　利用地源热泵技术取用地下水的，抽灌水时应当保持采灌平衡并按照规定进行监测。
并列行为核对
-/
def check_47bcc89184c6_23 : Rule := ⟨"利用地源热泵技术取用地下水的，抽灌水时", "保持采灌平衡", .none, "按照规定进行监测"⟩
theorem rule_47bcc89184c6_23 (e : Evidence) :
    review check_47bcc89184c6_23 e = .met ↔ fulfilled check_47bcc89184c6_23 e :=
  met_iff check_47bcc89184c6_23 e
example : tests check_47bcc89184c6_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十八条（节选）　对依法批准的水工程管理范围内的土地，土地行政主管部门应当依法予以确权，并办理土地使用证。
并列行为核对
-/
def check_47bcc89184c6_28 : Rule := ⟨"对依法批准的水工程管理范围内的土地，土地行政主管部门", "依法予以确权", .none, "办理土地使用证"⟩
theorem rule_47bcc89184c6_28 (e : Evidence) :
    review check_47bcc89184c6_28 e = .met ↔ fulfilled check_47bcc89184c6_28 e :=
  met_iff check_47bcc89184c6_28 e
example : tests check_47bcc89184c6_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第十九条（节选）　接到人民政府复议许可的决定后，集会、游行、示威的负责人决定不举行集会、游行、示威的，应当到作出复议决定许可书的人民政府填写《不举行集会游行示威报告书》，并将复议决定许可书送交人民政府。
并列行为核对
-/
def check_630fae7820ff_19 : Rule := ⟨"接到人民政府复议许可的决定后，集会、游行、示威的负责人决定不举行集会、游行、示威的，", "到作出复议决定许可书的人民政府填写《不举行集会游行示威报告书》", .none, "将复议决定许可书送交人民政府"⟩
theorem rule_630fae7820ff_19 (e : Evidence) :
    review check_630fae7820ff_19 e = .met ↔ fulfilled check_630fae7820ff_19 e :=
  met_iff check_630fae7820ff_19 e
example : tests check_630fae7820ff_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第二十九条（节选）　客运公共交通站牌应当标明线路名称、首末班车时间、所在站点和沿途停靠站点的名称、开往方向、收费标准等内容，并保持清晰、完好；
并列行为核对
-/
def check_1c2db3962bd1_29 : Rule := ⟨"客运公共交通站牌", "标明线路名称、首末班车时间、所在站点和沿途停靠站点的名称、开往方向、收费标准等内容", .none, "保持清晰、完好"⟩
theorem rule_1c2db3962bd1_29 (e : Evidence) :
    review check_1c2db3962bd1_29 e = .met ↔ fulfilled check_1c2db3962bd1_29 e :=
  met_iff check_1c2db3962bd1_29 e
example : tests check_1c2db3962bd1_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十四条（节选）　市和区、县人民政府及其相关部门，应当采取措施实施定点屠宰和储备制度，保障清真牛羊肉商品供应，并按照国家和本市有关规定对承担定点屠宰和储备清真牛羊肉商品任务的单位给予财政补贴。
并列行为核对
-/
def check_ff8bfe264e50_14 : Rule := ⟨"市和区、县人民政府及其相关部门，", "采取措施实施定点屠宰和储备制度，保障清真牛羊肉商品供应", .none, "按照国家和本市有关规定对承担定点屠宰和储备清真牛羊肉商品任务的单位给予财政补贴"⟩
theorem rule_ff8bfe264e50_14 (e : Evidence) :
    review check_ff8bfe264e50_14 e = .met ↔ fulfilled check_ff8bfe264e50_14 e :=
  met_iff check_ff8bfe264e50_14 e
example : tests check_ff8bfe264e50_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第八条（节选）　接受代建委托的工程项目管理单位应当具备国家规定的资格，并按照本市有关规定配备与建设项目规模相适应的管理人员和专业技术人员。
并列行为核对
-/
def check_11269947277d_8 : Rule := ⟨"接受代建委托的工程项目管理单位", "具备国家规定的资格", .none, "按照本市有关规定配备与建设项目规模相适应的管理人员和专业技术人员"⟩
theorem rule_11269947277d_8 (e : Evidence) :
    review check_11269947277d_8 e = .met ↔ fulfilled check_11269947277d_8 e :=
  met_iff check_11269947277d_8 e
example : tests check_11269947277d_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十三条（节选）　房地产开发企业在销售商品房时，应当向购买人明示所售房屋的节能措施、保温工程保修期等信息，在商品房买卖合同、住宅质量保证书和住宅使用说明书中载明，并对其真实性、准确性负责。
并列行为核对
-/
def check_733c1a1fa6bb_23 : Rule := ⟨"房地产开发企业在销售商品房时，", "向购买人明示所售房屋的节能措施、保温工程保修期等信息，在商品房买卖合同、住宅质量保证书和住宅使用说明书中载明", .none, "对其真实性、准确性负责"⟩
theorem rule_733c1a1fa6bb_23 (e : Evidence) :
    review check_733c1a1fa6bb_23 e = .met ↔ fulfilled check_733c1a1fa6bb_23 e :=
  met_iff check_733c1a1fa6bb_23 e
example : tests check_733c1a1fa6bb_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第二十六条（节选）　从事建设工程监测业务的单位，应当具有相应资质，对建设工程施工安全承担监测责任，及时将监测数据和监测报告报送委托单位，并对其真实性、准确性负责。
并列行为核对
-/
def check_a0e88c5e36be_26 : Rule := ⟨"从事建设工程监测业务的单位，", "具有相应资质，对建设工程施工安全承担监测责任，及时将监测数据和监测报告报送委托单位", .none, "对其真实性、准确性负责"⟩
theorem rule_a0e88c5e36be_26 (e : Evidence) :
    review check_a0e88c5e36be_26 e = .met ↔ fulfilled check_a0e88c5e36be_26 e :=
  met_iff check_a0e88c5e36be_26 e
example : tests check_a0e88c5e36be_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第三十四条（节选）　施工单位使用的施工机械应当具有产品合格证，并在使用前对其安全状况进行查验。
并列行为核对
-/
def check_a0e88c5e36be_34 : Rule := ⟨"施工单位使用的施工机械", "具有产品合格证", .none, "在使用前对其安全状况进行查验"⟩
theorem rule_a0e88c5e36be_34 (e : Evidence) :
    review check_a0e88c5e36be_34 e = .met ↔ fulfilled check_a0e88c5e36be_34 e :=
  met_iff check_a0e88c5e36be_34 e
example : tests check_a0e88c5e36be_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第十四条（节选）　市、区志愿服务联合会、协会和青年志愿者协会等志愿服务组织，应当发挥枢纽作用，培育、发展各类志愿服务组织，面向各行业、各领域吸纳团体会员、拓展分支机构，并做好相应的指导和服务。
并列行为核对
-/
def check_b53dc4842997_14 : Rule := ⟨"市、区志愿服务联合会、协会和青年志愿者协会等志愿服务组织，", "发挥枢纽作用，培育、发展各类志愿服务组织，面向各行业、各领域吸纳团体会员、拓展分支机构", .none, "做好相应的指导和服务"⟩
theorem rule_b53dc4842997_14 (e : Evidence) :
    review check_b53dc4842997_14 e = .met ↔ fulfilled check_b53dc4842997_14 e :=
  met_iff check_b53dc4842997_14 e
example : tests check_b53dc4842997_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十五条（节选）　市级政府投资项目应当按照国家有关规定合理确定并严格执行建设工期，
并列行为核对
-/
def check_b1a2fea0e82d_35 : Rule := ⟨"市级政府投资项目", "按照国家有关规定合理确定", .none, "严格执行建设工期"⟩
theorem rule_b1a2fea0e82d_35 (e : Evidence) :
    review check_b1a2fea0e82d_35 e = .met ↔ fulfilled check_b1a2fea0e82d_35 e :=
  met_iff check_b1a2fea0e82d_35 e
example : tests check_b1a2fea0e82d_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十六条（节选）　项目后评价应当对项目建成后的实际效果与项目可行性研究报告、初步设计及其批复文件进行对比分析，对投资决策、建设管理、项目效益等方面进行全面评价，并提出明确意见。
并列行为核对
-/
def check_b1a2fea0e82d_46 : Rule := ⟨"项目后评价", "对项目建成后的实际效果与项目可行性研究报告、初步设计及其批复文件进行对比分析，对投资决策、建设管理、项目效益等方面进行全面评价", .none, "提出明确意见"⟩
theorem rule_b1a2fea0e82d_46 (e : Evidence) :
    review check_b1a2fea0e82d_46 e = .met ↔ fulfilled check_b1a2fea0e82d_46 e :=
  met_iff check_b1a2fea0e82d_46 e
example : tests check_b1a2fea0e82d_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十九条（节选）　市发展改革部门和依法对政府投资项目负有监督管理职责的其他部门，应当依法接受单位和个人对市级政府投资项目审批和建设过程中的违法违规行为的投诉和举报，并按照有关规定进行查处。
并列行为核对
-/
def check_b1a2fea0e82d_49 : Rule := ⟨"市发展改革部门和依法对政府投资项目负有监督管理职责的其他部门，", "依法接受单位和个人对市级政府投资项目审批和建设过程中的违法违规行为的投诉和举报", .none, "按照有关规定进行查处"⟩
theorem rule_b1a2fea0e82d_49 (e : Evidence) :
    review check_b1a2fea0e82d_49 e = .met ↔ fulfilled check_b1a2fea0e82d_49 e :=
  met_iff check_b1a2fea0e82d_49 e
example : tests check_b1a2fea0e82d_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十八条（节选）　实行政府定价、政府指导价的景区应当对军人军属、退役军人和其他优抚对象、老年人、残疾人、未成年人、学生等，按照有关规定实行门票价格减免优惠，并设立明示标志。
并列行为核对
-/
def check_5945dc7423fb_48 : Rule := ⟨"实行政府定价、政府指导价的景区", "对军人军属、退役军人和其他优抚对象、老年人、残疾人、未成年人、学生等，按照有关规定实行门票价格减免优惠", .none, "设立明示标志"⟩
theorem rule_5945dc7423fb_48 (e : Evidence) :
    review check_5945dc7423fb_48 e = .met ↔ fulfilled check_5945dc7423fb_48 e :=
  met_iff check_5945dc7423fb_48 e
example : tests check_5945dc7423fb_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第三十九条（节选）　表决结果应当当场公布，并报乡、民族乡、镇人民政府和区民政部门备案。
并列行为核对
-/
def check_86e101a0c174_39 : Rule := ⟨"表决结果", "当场公布", .none, "报乡、民族乡、镇人民政府和区民政部门备案"⟩
theorem rule_86e101a0c174_39 (e : Evidence) :
    review check_86e101a0c174_39 e = .met ↔ fulfilled check_86e101a0c174_39 e :=
  met_iff check_86e101a0c174_39 e
example : tests check_86e101a0c174_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十八条（节选）　市和区国家综合档案馆的收集档案范围细则和工作方案，应当经同级档案主管部门审核同意并报上级档案主管部门备案后施行。
并列行为核对
-/
def check_a01d2347a516_18 : Rule := ⟨"市和区国家综合档案馆的收集档案范围细则和工作方案，", "经同级档案主管部门审核同意", .none, "报上级档案主管部门备案后施行"⟩
theorem rule_a01d2347a516_18 (e : Evidence) :
    review check_a01d2347a516_18 e = .met ↔ fulfilled check_a01d2347a516_18 e :=
  met_iff check_a01d2347a516_18 e
example : tests check_a01d2347a516_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十五条（节选）　国家档案馆应当设置专门的档案利用场所并配备相应的设施、设备，
并列行为核对
-/
def check_a01d2347a516_35 : Rule := ⟨"国家档案馆", "设置专门的档案利用场所", .none, "配备相应的设施、设备"⟩
theorem rule_a01d2347a516_35 (e : Evidence) :
    review check_a01d2347a516_35 e = .met ↔ fulfilled check_a01d2347a516_35 e :=
  met_iff check_a01d2347a516_35 e
example : tests check_a01d2347a516_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十三条（节选）　档案馆应当对接收的电子档案进行检测，并采取管理措施和技术手段确保电子档案在长期保存过程中的真实性、完整性、可用性和安全性。
并列行为核对
-/
def check_a01d2347a516_43 : Rule := ⟨"档案馆", "对接收的电子档案进行检测", .none, "采取管理措施和技术手段确保电子档案在长期保存过程中的真实性、完整性、可用性和安全性"⟩
theorem rule_a01d2347a516_43 (e : Evidence) :
    review check_a01d2347a516_43 e = .met ↔ fulfilled check_a01d2347a516_43 e :=
  met_iff check_a01d2347a516_43 e
example : tests check_a01d2347a516_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十八条（节选）　各级人民政府及其有关部门应当鼓励残疾人自主择业、自主创业和灵活就业，并在资金、信贷等方面给予扶持；
并列行为核对
-/
def check_f1feda06fcc4_28 : Rule := ⟨"各级人民政府及其有关部门", "鼓励残疾人自主择业、自主创业和灵活就业", .none, "在资金、信贷等方面给予扶持"⟩
theorem rule_f1feda06fcc4_28 (e : Evidence) :
    review check_f1feda06fcc4_28 e = .met ↔ fulfilled check_f1feda06fcc4_28 e :=
  met_iff check_f1feda06fcc4_28 e
example : tests check_f1feda06fcc4_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十三条（节选）　民政部门应当设立专门殡仪服务场所，方便群众进行殡仪悼念等活动，并通过文明、节俭、快捷的服务引导群众移风易俗办丧事。
并列行为核对
-/
def check_64835e543afa_13 : Rule := ⟨"民政部门", "设立专门殡仪服务场所，方便群众进行殡仪悼念等活动", .none, "通过文明、节俭、快捷的服务引导群众移风易俗办丧事"⟩
theorem rule_64835e543afa_13 (e : Evidence) :
    review check_64835e543afa_13 e = .met ↔ fulfilled check_64835e543afa_13 e :=
  met_iff check_64835e543afa_13 e
example : tests check_64835e543afa_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十七条（节选）　确因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，及时向相关民营经济组织及其经营者作出说明，并对民营经济组织因此受到的损失予以补偿。
并列行为核对
-/
def check_faf73ea8e947_67 : Rule := ⟨"确因国家利益、社会公共利益需要改变政策承诺、合同约定的，", "依照法定权限和程序进行，及时向相关民营经济组织及其经营者作出说明", .none, "对民营经济组织因此受到的损失予以补偿"⟩
theorem rule_faf73ea8e947_67 (e : Evidence) :
    review check_faf73ea8e947_67 e = .met ↔ fulfilled check_faf73ea8e947_67 e :=
  met_iff check_faf73ea8e947_67 e
example : tests check_faf73ea8e947_67 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第二十五条（节选）　市人民政府应当组织气象主管机构和发展改革、住房城乡建设等相关部门，编制需要进行气候可行性论证的规划和建设项目目录，并向社会公开。
并列公开核对
-/
def check_b1d0296d60e2_25 : Rule := ⟨"市人民政府", "组织气象主管机构和发展改革、住房城乡建设等相关部门，编制需要进行气候可行性论证的规划和建设项目目录", .audience "向社会", "公开"⟩
theorem rule_b1d0296d60e2_25 (e : Evidence) :
    review check_b1d0296d60e2_25 e = .met ↔ fulfilled check_b1d0296d60e2_25 e :=
  met_iff check_b1d0296d60e2_25 e
example : tests check_b1d0296d60e2_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第五条（节选）　市和区、县人民政府应当加强对气象工作的领导，根据社会经济发展需要确定地方气象事业项目，并将地方气象事业纳入同级国民经济和社会发展计划及财政预算。
并列行为核对
-/
def check_791c271d9640_5 : Rule := ⟨"市和区、县人民政府", "加强对气象工作的领导，根据社会经济发展需要确定地方气象事业项目", .none, "将地方气象事业纳入同级国民经济和社会发展计划及财政预算"⟩
theorem rule_791c271d9640_5 (e : Evidence) :
    review check_791c271d9640_5 e = .met ↔ fulfilled check_791c271d9640_5 e :=
  met_iff check_791c271d9640_5 e
example : tests check_791c271d9640_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第十一条（节选）　市和区、县人民政府及其有关部门，应当组织开展防风工作，加强海塘、堤防、避风港、防护林、避风锚地、紧急避难场所等建设，并定期组织开展搭建物、广告牌、在建建（构）筑物防风加固工作的监督检查。
并列时效核对
-/
def check_33053375771f_11 : Rule := ⟨"市和区、县人民政府及其有关部门，", "组织开展防风工作，加强海塘、堤防、避风港、防护林、避风锚地、紧急避难场所等建设", .timing "定期", "组织开展搭建物、广告牌、在建建（构）筑物防风加固工作的监督检查"⟩
theorem rule_33053375771f_11 (e : Evidence) :
    review check_33053375771f_11 e = .met ↔ fulfilled check_33053375771f_11 e :=
  met_iff check_33053375771f_11 e
example : tests check_33053375771f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十八条（节选）　气象灾害应急处置工作结束后，市和区、县人民政府应当组织有关部门对气象灾害造成的损失进行调查和评估，制定恢复重建计划，并向上一级人民政府报告。
并列行为核对
-/
def check_33053375771f_28 : Rule := ⟨"气象灾害应急处置工作结束后，市和区、县人民政府", "组织有关部门对气象灾害造成的损失进行调查和评估，制定恢复重建计划", .none, "向上一级人民政府报告"⟩
theorem rule_33053375771f_28 (e : Evidence) :
    review check_33053375771f_28 e = .met ↔ fulfilled check_33053375771f_28 e :=
  met_iff check_33053375771f_28 e
example : tests check_33053375771f_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二十四条（节选）　排放水污染物的企业事业单位应当按照规定向社会公开监测数据，并建立监测数据档案，
并列行为核对
-/
def check_6796228f520e_24 : Rule := ⟨"排放水污染物的企业事业单位", "按照规定向社会公开监测数据", .none, "建立监测数据档案"⟩
theorem rule_6796228f520e_24 (e : Evidence) :
    review check_6796228f520e_24 e = .met ↔ fulfilled check_6796228f520e_24 e :=
  met_iff check_6796228f520e_24 e
example : tests check_6796228f520e_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二十八条（节选）　生态环境主管部门和其他负有水环境保护监督管理职责的部门，应当将被查处排污单位的违法行为及行政处罚结果及时向社会公布，并记入市场主体信用信息公示系统。
并列行为核对
-/
def check_6796228f520e_28 : Rule := ⟨"生态环境主管部门和其他负有水环境保护监督管理职责的部门，", "将被查处排污单位的违法行为及行政处罚结果及时向社会公布", .none, "记入市场主体信用信息公示系统"⟩
theorem rule_6796228f520e_28 (e : Evidence) :
    review check_6796228f520e_28 e = .met ↔ fulfilled check_6796228f520e_28 e :=
  met_iff check_6796228f520e_28 e
example : tests check_6796228f520e_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十九条（节选）　在本市从事测绘活动的单位，应当依法取得测绘资质证书，并在资质等级许可的范围内从事测绘活动。
并列行为核对
-/
def check_fdd73ddfb5d6_19 : Rule := ⟨"在本市从事测绘活动的单位，", "依法取得测绘资质证书", .none, "在资质等级许可的范围内从事测绘活动"⟩
theorem rule_fdd73ddfb5d6_19 (e : Evidence) :
    review check_fdd73ddfb5d6_19 e = .met ↔ fulfilled check_fdd73ddfb5d6_19 e :=
  met_iff check_fdd73ddfb5d6_19 e
example : tests check_fdd73ddfb5d6_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8798ec6c4bac
原文节选
第十二条（节选）　海域使用论证单位应当按照国家有关规定和标准，科学、客观、公正地进行海域使用论证，并对论证结论负责。
并列行为核对
-/
def check_8d1b01266d62_12 : Rule := ⟨"海域使用论证单位", "按照国家有关规定和标准，科学、客观、公正地进行海域使用论证", .none, "对论证结论负责"⟩
theorem rule_8d1b01266d62_12 (e : Evidence) :
    review check_8d1b01266d62_12 e = .met ↔ fulfilled check_8d1b01266d62_12 e :=
  met_iff check_8d1b01266d62_12 e
example : tests check_8d1b01266d62_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第八条（节选）　经营者经营惊险娱乐项目，应当具备保障消费者人身安全的技术条件，配备符合要求的安全设施、必要的救护人员和设施，并制定相应的应急预案。
并列行为核对
-/
def check_25aa9dd86caf_8 : Rule := ⟨"经营者经营惊险娱乐项目，", "具备保障消费者人身安全的技术条件，配备符合要求的安全设施、必要的救护人员和设施", .none, "制定相应的应急预案"⟩
theorem rule_25aa9dd86caf_8 (e : Evidence) :
    review check_25aa9dd86caf_8 e = .met ↔ fulfilled check_25aa9dd86caf_8 e :=
  met_iff check_25aa9dd86caf_8 e
example : tests check_25aa9dd86caf_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第二十七条（节选）　对燃气泄漏的报修，应当先行告知燃气用户需采取的应急措施，并立即派人到现场抢修；
并列时效核对
-/
def check_df29656f29ec_27 : Rule := ⟨"对燃气泄漏的报修，", "先行告知燃气用户需采取的应急措施", .timing "立即", "派人到现场抢修"⟩
theorem rule_df29656f29ec_27 (e : Evidence) :
    review check_df29656f29ec_27 e = .met ↔ fulfilled check_df29656f29ec_27 e :=
  met_iff check_df29656f29ec_27 e
example : tests check_df29656f29ec_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四十八条（节选）　供水、供电、供气、供热、通信、有线电视等专业经营服务单位，应当直接为业主提供服务，向最终用户收取有关费用，并依法承担物业管理区域内相关管线和设施设备维修、养护责任。
并列依据核对
-/
def check_d020bc3e5b24_48 : Rule := ⟨"供水、供电、供气、供热、通信、有线电视等专业经营服务单位，", "直接为业主提供服务，向最终用户收取有关费用", .legalBasis "依法", "承担物业管理区域内相关管线和设施设备维修、养护责任"⟩
theorem rule_d020bc3e5b24_48 (e : Evidence) :
    review check_d020bc3e5b24_48 e = .met ↔ fulfilled check_d020bc3e5b24_48 e :=
  met_iff check_d020bc3e5b24_48 e
example : tests check_d020bc3e5b24_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第五十条（节选）　业主、物业使用人装饰装修房屋的，应当事先告知物业服务企业，遵守物业服务企业提示的合理注意事项，并配合其进行必要的现场检查。
并列行为核对
-/
def check_d020bc3e5b24_50 : Rule := ⟨"业主、物业使用人装饰装修房屋的，", "事先告知物业服务企业，遵守物业服务企业提示的合理注意事项", .none, "配合其进行必要的现场检查"⟩
theorem rule_d020bc3e5b24_50 (e : Evidence) :
    review check_d020bc3e5b24_50 e = .met ↔ fulfilled check_d020bc3e5b24_50 e :=
  met_iff check_d020bc3e5b24_50 e
example : tests check_d020bc3e5b24_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十五条（节选）　事故调查报告应当经同级人民政府批复，并报上一级特种设备安全监督管理部门备案。
并列行为核对
-/
def check_d171608ee244_55 : Rule := ⟨"事故调查报告", "经同级人民政府批复", .none, "报上一级特种设备安全监督管理部门备案"⟩
theorem rule_d171608ee244_55 (e : Evidence) :
    review check_d171608ee244_55 e = .met ↔ fulfilled check_d171608ee244_55 e :=
  met_iff check_d171608ee244_55 e
example : tests check_d171608ee244_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第六条（节选）　市和区人民政府应当将生态文明教育所需经费纳入本级财政预算并予以保障。
并列行为核对
-/
def check_23eba352c589_6 : Rule := ⟨"市和区人民政府", "将生态文明教育所需经费纳入本级财政预算", .none, "予以保障"⟩
theorem rule_23eba352c589_6 (e : Evidence) :
    review check_23eba352c589_6 e = .met ↔ fulfilled check_23eba352c589_6 e :=
  met_iff check_23eba352c589_6 e
example : tests check_23eba352c589_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第五十五条（节选）　重点排污单位应当按照规定向社会公开自动监测数据和人工监测数据，并建立监测数据档案，
并列行为核对
-/
def check_bff3b40f8659_55 : Rule := ⟨"重点排污单位", "按照规定向社会公开自动监测数据和人工监测数据", .none, "建立监测数据档案"⟩
theorem rule_bff3b40f8659_55 (e : Evidence) :
    review check_bff3b40f8659_55 e = .met ↔ fulfilled check_bff3b40f8659_55 e :=
  met_iff check_bff3b40f8659_55 e
example : tests check_bff3b40f8659_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第七十三条（节选）　单位和个人在装饰装修过程中产生的建筑垃圾，应当袋装密闭收集，按照生活垃圾分类投放管理责任人规定的地点单独堆放，并承担运输、处理费用。
并列行为核对
-/
def check_97e8557f0368_73 : Rule := ⟨"单位和个人在装饰装修过程中产生的建筑垃圾，", "袋装密闭收集，按照生活垃圾分类投放管理责任人规定的地点单独堆放", .none, "承担运输、处理费用"⟩
theorem rule_97e8557f0368_73 (e : Evidence) :
    review check_97e8557f0368_73 e = .met ↔ fulfilled check_97e8557f0368_73 e :=
  met_iff check_97e8557f0368_73 e
example : tests check_97e8557f0368_73 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十一条（节选）　守信联合激励和失信联合惩戒措施清单应当列明联合激励和惩戒的具体事项、实施依据、实施主体、实施手段、实施对象等内容，并向社会公布。
并列公开核对
-/
def check_3f085cebdfae_31 : Rule := ⟨"守信联合激励和失信联合惩戒措施清单", "列明联合激励和惩戒的具体事项、实施依据、实施主体、实施手段、实施对象等内容", .audience "向社会", "公布"⟩
theorem rule_3f085cebdfae_31 (e : Evidence) :
    review check_3f085cebdfae_31 e = .met ↔ fulfilled check_3f085cebdfae_31 e :=
  met_iff check_3f085cebdfae_31 e
example : tests check_3f085cebdfae_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第七十二条（节选）　依法开展突发事件应对工作的市和区人民政府、相关部门和单位应当按照国家和本市有关规定，对突发事件应对工作中形成的有关文字、图表、声像等材料进行收集、整理、归档，并向相关档案馆移交。
并列行为核对
-/
def check_17aebc376d83_72 : Rule := ⟨"依法开展突发事件应对工作的市和区人民政府、相关部门和单位", "按照国家和本市有关规定，对突发事件应对工作中形成的有关文字、图表、声像等材料进行收集、整理、归档", .none, "向相关档案馆移交"⟩
theorem rule_17aebc376d83_72 (e : Evidence) :
    review check_17aebc376d83_72 e = .met ↔ fulfilled check_17aebc376d83_72 e :=
  met_iff check_17aebc376d83_72 e
example : tests check_17aebc376d83_72 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第三十二条（节选）　市和区人民政府应当根据国家有关规定和粮食应急需要，在地方政府粮食储备中建立适度规模的成品粮储备，并保持一定比例的小包装成品粮。
并列行为核对
-/
def check_23a30bbbffe6_32 : Rule := ⟨"市和区人民政府", "根据国家有关规定和粮食应急需要，在地方政府粮食储备中建立适度规模的成品粮储备", .none, "保持一定比例的小包装成品粮"⟩
theorem rule_23a30bbbffe6_32 (e : Evidence) :
    review check_23a30bbbffe6_32 e = .met ↔ fulfilled check_23a30bbbffe6_32 e :=
  met_iff check_23a30bbbffe6_32 e
example : tests check_23a30bbbffe6_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第六十六条（节选）　发展改革、农业农村、粮食和储备、规划资源、水务、生态环境、市场监管、工业和信息化等有关部门，应当按照职责对粮食生产、储备、流通、加工等实施监督检查，并建立粮食安全监管协调机制和信息共享机制，
并列行为核对
-/
def check_23a30bbbffe6_66 : Rule := ⟨"发展改革、农业农村、粮食和储备、规划资源、水务、生态环境、市场监管、工业和信息化等有关部门，", "按照职责对粮食生产、储备、流通、加工等实施监督检查", .none, "建立粮食安全监管协调机制和信息共享机制"⟩
theorem rule_23a30bbbffe6_66 (e : Evidence) :
    review check_23a30bbbffe6_66 e = .met ↔ fulfilled check_23a30bbbffe6_66 e :=
  met_iff check_23a30bbbffe6_66 e
example : tests check_23a30bbbffe6_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十六条（节选）　档案、文化和旅游、退役军人事务、规划资源、住房城乡建设等部门以及党史研究机构，应当按照各自职责对红色资源建立档案，纳入红色资源档案信息平台，并运用现代信息技术对相关资料进行数字化保存和呈现。
并列行为核对
-/
def check_73ae437a02ae_16 : Rule := ⟨"档案、文化和旅游、退役军人事务、规划资源、住房城乡建设等部门以及党史研究机构，", "按照各自职责对红色资源建立档案，纳入红色资源档案信息平台", .none, "运用现代信息技术对相关资料进行数字化保存和呈现"⟩
theorem rule_73ae437a02ae_16 (e : Evidence) :
    review check_73ae437a02ae_16 e = .met ↔ fulfilled check_73ae437a02ae_16 e :=
  met_iff check_73ae437a02ae_16 e
example : tests check_73ae437a02ae_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十六条（节选）　新建、改建、扩建城市道路、公路时应当种植行道树，并对原有树木加以保护。
并列行为核对
-/
def check_99faa2112e8c_26 : Rule := ⟨"新建、改建、扩建城市道路、公路时", "种植行道树", .none, "对原有树木加以保护"⟩
theorem rule_99faa2112e8c_26 (e : Evidence) :
    review check_99faa2112e8c_26 e = .met ↔ fulfilled check_99faa2112e8c_26 e :=
  met_iff check_99faa2112e8c_26 e
example : tests check_99faa2112e8c_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第五条（节选）　市和区、县人民政府应当采取措施支持新型肥料的研制开发和推广应用，扶持肥料产业的发展，并将肥料管理及相关技术推广等工作所需经费，
并列行为核对
-/
def check_f226822ee1b4_5 : Rule := ⟨"市和区、县人民政府", "采取措施支持新型肥料的研制开发和推广应用，扶持肥料产业的发展", .none, "将肥料管理及相关技术推广等工作所需经费"⟩
theorem rule_f226822ee1b4_5 (e : Evidence) :
    review check_f226822ee1b4_5 e = .met ↔ fulfilled check_f226822ee1b4_5 e :=
  met_iff check_f226822ee1b4_5 e
example : tests check_f226822ee1b4_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十二条（节选）　新建轨道交通工程试运行合格的，建设单位应当组织开展竣工验收，依法办理消防等专项验收，并取得验收合格文件。
并列行为核对
-/
def check_c1d7edb43805_12 : Rule := ⟨"新建轨道交通工程试运行合格的，建设单位", "组织开展竣工验收，依法办理消防等专项验收", .none, "取得验收合格文件"⟩
theorem rule_c1d7edb43805_12 (e : Evidence) :
    review check_c1d7edb43805_12 e = .met ↔ fulfilled check_c1d7edb43805_12 e :=
  met_iff check_c1d7edb43805_12 e
example : tests check_c1d7edb43805_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第四十一条（节选）　国家要求安装卫星定位装置和智能视频监控报警装置的道路运输车辆，应当按照规定安装，并保持装置的正常使用状态，
并列行为核对
-/
def check_b31ded5f9ff3_41 : Rule := ⟨"国家要求安装卫星定位装置和智能视频监控报警装置的道路运输车辆，", "按照规定安装", .none, "保持装置的正常使用状态"⟩
theorem rule_b31ded5f9ff3_41 (e : Evidence) :
    review check_b31ded5f9ff3_41 e = .met ↔ fulfilled check_b31ded5f9ff3_41 e :=
  met_iff check_b31ded5f9ff3_41 e
example : tests check_b31ded5f9ff3_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第十二条（节选）　从事院前医疗急救服务的医师和护士应当依法进行执业注册取得执业证书，并按照国家有关规定接受相关继续医学教育。
并列行为核对
-/
def check_846e66bfed8a_12 : Rule := ⟨"从事院前医疗急救服务的医师和护士", "依法进行执业注册取得执业证书", .none, "按照国家有关规定接受相关继续医学教育"⟩
theorem rule_846e66bfed8a_12 (e : Evidence) :
    review check_846e66bfed8a_12 e = .met ↔ fulfilled check_846e66bfed8a_12 e :=
  met_iff check_846e66bfed8a_12 e
example : tests check_846e66bfed8a_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十五条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，院前医疗急救机构应当接受卫生健康主管部门统一调配，做好突发事件的紧急医疗救援，并按照国家和本市的有关规定报送相关信息。
并列行为核对
-/
def check_846e66bfed8a_35 : Rule := ⟨"发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件时，院前医疗急救机构", "接受卫生健康主管部门统一调配，做好突发事件的紧急医疗救援", .none, "按照国家和本市的有关规定报送相关信息"⟩
theorem rule_846e66bfed8a_35 (e : Evidence) :
    review check_846e66bfed8a_35 e = .met ↔ fulfilled check_846e66bfed8a_35 e :=
  met_iff check_846e66bfed8a_35 e
example : tests check_846e66bfed8a_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第十八条（节选）　教育、人力资源和社会保障部门，应当对学校、培训机构开展预防未成年人犯罪和预防校园欺凌的教育进行指导和监督，并按照有关规定予以考核。
并列行为核对
-/
def check_7748fcb17c58_18 : Rule := ⟨"教育、人力资源和社会保障部门，", "对学校、培训机构开展预防未成年人犯罪和预防校园欺凌的教育进行指导和监督", .none, "按照有关规定予以考核"⟩
theorem rule_7748fcb17c58_18 (e : Evidence) :
    review check_7748fcb17c58_18 e = .met ↔ fulfilled check_7748fcb17c58_18 e :=
  met_iff check_7748fcb17c58_18 e
example : tests check_7748fcb17c58_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第二十三条（节选）　食品、食品添加剂生产经营者委托生产食品、食品添加剂的，应当委托取得食品生产许可、食品添加剂生产许可的生产者生产，并对其生产行为进行监督，
并列行为核对
-/
def check_19272fb95564_23 : Rule := ⟨"食品、食品添加剂生产经营者委托生产食品、食品添加剂的，", "委托取得食品生产许可、食品添加剂生产许可的生产者生产", .none, "对其生产行为进行监督"⟩
theorem rule_19272fb95564_23 (e : Evidence) :
    review check_19272fb95564_23 e = .met ↔ fulfilled check_19272fb95564_23 e :=
  met_iff check_19272fb95564_23 e
example : tests check_19272fb95564_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十五条（节选）　外商投资企业报送的年度会计报表，应当经中国注册会计师审核验证并出具报告。
并列行为核对
-/
def check_680d457bf860_25 : Rule := ⟨"外商投资企业报送的年度会计报表，", "经中国注册会计师审核验证", .none, "出具报告"⟩
theorem rule_680d457bf860_25 (e : Evidence) :
    review check_680d457bf860_25 e = .met ↔ fulfilled check_680d457bf860_25 e :=
  met_iff check_680d457bf860_25 e
example : tests check_680d457bf860_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
