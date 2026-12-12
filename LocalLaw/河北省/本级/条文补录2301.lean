import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第三十三条（节选）　相关森林、林木、林地、草原的经营单位以及从事旅游服务的单位应当将森林草原防火作为业务培训的重要内容，提高消防宣传教育培训能力，在醒目位置设置防火警示宣传标志、张贴防火提示语,对相关人员进行森林草原防火安全宣传教育,并按照规定配备防火设施、器材,及时组织清除可燃物。
并列行为核对
-/
def check_53829ec33b70_33 : Rule := ⟨"相关森林、林木、林地、草原的经营单位以及从事旅游服务的单位", "将森林草原防火作为业务培训的重要内容，提高消防宣传教育培训能力，在醒目位置设置防火警示宣传标志、张贴防火提示语,对相关人员进行森林草原防火安全宣传教育,", .none, "按照规定配备防火设施、器材,及时组织清除可燃物"⟩
theorem rule_53829ec33b70_33 (e : Evidence) :
    review check_53829ec33b70_33 e = .met ↔ fulfilled check_53829ec33b70_33 e :=
  met_iff check_53829ec33b70_33 e
example : tests check_53829ec33b70_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408086bda66ef
原文节选
第五十六条（节选）　村民委员会、村务监督委员会、村集体经济组织等应当在乡镇党委和村党组织的领导下，实行村民自治、发展集体所有制经济、维护农民合法权益，并接受村民监督。
并列行为核对
-/
def check_8d090338a9f8_56 : Rule := ⟨"村民委员会、村务监督委员会、村集体经济组织等", "在乡镇党委和村党组织的领导下，实行村民自治、发展集体所有制经济、维护农民合法权益", .none, "接受村民监督"⟩
theorem rule_8d090338a9f8_56 (e : Evidence) :
    review check_8d090338a9f8_56 e = .met ↔ fulfilled check_8d090338a9f8_56 e :=
  met_iff check_8d090338a9f8_56 e
example : tests check_8d090338a9f8_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第二十七条（节选）　从事种植业的农民、农业种植大户、家庭农场、农民合作社、农业龙头企业等农业生产经营者，应当推进秸秆综合利用并加强对农产品采收后的秸秆及树叶、荒草等的管理，
并列行为核对
-/
def check_7b6cd4d00a7e_27 : Rule := ⟨"从事种植业的农民、农业种植大户、家庭农场、农民合作社、农业龙头企业等农业生产经营者，", "推进秸秆综合利用", .none, "加强对农产品采收后的秸秆及树叶、荒草等的管理"⟩
theorem rule_7b6cd4d00a7e_27 (e : Evidence) :
    review check_7b6cd4d00a7e_27 e = .met ↔ fulfilled check_7b6cd4d00a7e_27 e :=
  met_iff check_7b6cd4d00a7e_27 e
example : tests check_7b6cd4d00a7e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第十九条（节选）　建设单位与建筑市场各方主体签订工程合同时，应当考虑因不可抗力等因素导致停工对工期和造价的影响，并在合同中约定。
并列行为核对
-/
def check_3689c9359565_19 : Rule := ⟨"建设单位与建筑市场各方主体签订工程合同时，", "考虑因不可抗力等因素导致停工对工期和造价的影响", .none, "在合同中约定"⟩
theorem rule_3689c9359565_19 (e : Evidence) :
    review check_3689c9359565_19 e = .met ↔ fulfilled check_3689c9359565_19 e :=
  met_iff check_3689c9359565_19 e
example : tests check_3689c9359565_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第二十条（节选）　住房城乡建设行政主管部门、城市管理综合行政执法部门应当按照职责分工建立建筑市场监督管理工作考核评价制度，对建筑市场监督管理工作情况进行通报，并向社会公布。
并列公开核对
-/
def check_3689c9359565_20 : Rule := ⟨"住房城乡建设行政主管部门、城市管理综合行政执法部门", "按照职责分工建立建筑市场监督管理工作考核评价制度，对建筑市场监督管理工作情况进行通报", .audience "向社会", "公布"⟩
theorem rule_3689c9359565_20 (e : Evidence) :
    review check_3689c9359565_20 e = .met ↔ fulfilled check_3689c9359565_20 e :=
  met_iff check_3689c9359565_20 e
example : tests check_3689c9359565_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十一条（节选）　土方施工应当合理控制土方开挖和存留时间，并采取土方表面压实、防尘网遮盖等防尘措施。
并列行为核对
-/
def check_0f9c5f9df0f8_11 : Rule := ⟨"土方施工", "合理控制土方开挖和存留时间", .none, "采取土方表面压实、防尘网遮盖等防尘措施"⟩
theorem rule_0f9c5f9df0f8_11 (e : Evidence) :
    review check_0f9c5f9df0f8_11 e = .met ↔ fulfilled check_0f9c5f9df0f8_11 e :=
  met_iff check_0f9c5f9df0f8_11 e
example : tests check_0f9c5f9df0f8_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十三条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的车辆，应当采取完全密闭措施，保持车体整洁，防止物料散落滴漏，并按照规定路线行驶。
并列行为核对
-/
def check_0f9c5f9df0f8_13 : Rule := ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等易产生扬尘污染物料的车辆，", "采取完全密闭措施，保持车体整洁，防止物料散落滴漏", .none, "按照规定路线行驶"⟩
theorem rule_0f9c5f9df0f8_13 (e : Evidence) :
    review check_0f9c5f9df0f8_13 e = .met ↔ fulfilled check_0f9c5f9df0f8_13 e :=
  met_iff check_0f9c5f9df0f8_13 e
example : tests check_0f9c5f9df0f8_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十七条（节选）　常务委员会相关工作机构应当对提交的材料进行审查，并向主任会议提出审查意见，
并列行为核对
-/
def check_65abac0ec069_17 : Rule := ⟨"常务委员会相关工作机构", "对提交的材料进行审查", .none, "向主任会议提出审查意见"⟩
theorem rule_65abac0ec069_17 (e : Evidence) :
    review check_65abac0ec069_17 e = .met ↔ fulfilled check_65abac0ec069_17 e :=
  met_iff check_65abac0ec069_17 e
example : tests check_65abac0ec069_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十条（节选）　提出地方性法规案，应当附法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_e331197abdc3_30 : Rule := ⟨"提出地方性法规案，", "附法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_e331197abdc3_30 (e : Evidence) :
    review check_e331197abdc3_30 e = .met ↔ fulfilled check_e331197abdc3_30 e :=
  met_iff check_e331197abdc3_30 e
example : tests check_e331197abdc3_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第三十九条（节选）　在每届省人民代表大会第一次会议上提出的工作报告，应当对上届工作进行总结，并对今后的工作提出建议。
并列行为核对
-/
def check_e331197abdc3_39 : Rule := ⟨"在每届省人民代表大会第一次会议上提出的工作报告，", "对上届工作进行总结", .none, "对今后的工作提出建议"⟩
theorem rule_e331197abdc3_39 (e : Evidence) :
    review check_e331197abdc3_39 e = .met ↔ fulfilled check_e331197abdc3_39 e :=
  met_iff check_e331197abdc3_39 e
example : tests check_e331197abdc3_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第十一条（节选）　集体协商双方代表没有重大理由不可随意变更，确需变更的，应当遵守协商代表产生的程序，并在更换后书面告知对方。
并列行为核对
-/
def check_2e375e61cdda_11 : Rule := ⟨"集体协商双方代表没有重大理由不可随意变更，确需变更的，", "遵守协商代表产生的程序", .none, "在更换后书面告知对方"⟩
theorem rule_2e375e61cdda_11 (e : Evidence) :
    review check_2e375e61cdda_11 e = .met ↔ fulfilled check_2e375e61cdda_11 e :=
  met_iff check_2e375e61cdda_11 e
example : tests check_2e375e61cdda_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十五条（节选）　申请人申请办理实行容缺受理的行政许可事项,主要申请材料齐全且符合法定形式的,行政审批部门、承担行政审批的行业主管部门应当先予受理,并当场一次性告知申请人需要补齐的材料、时限等。
并列时效核对
-/
def check_cf896130120c_25 : Rule := ⟨"申请人申请办理实行容缺受理的行政许可事项,主要申请材料齐全且符合法定形式的,行政审批部门、承担行政审批的行业主管部门", "先予受理,", .timing "当场", "一次性告知申请人需要补齐的材料、时限等"⟩
theorem rule_cf896130120c_25 (e : Evidence) :
    review check_cf896130120c_25 e = .met ↔ fulfilled check_cf896130120c_25 e :=
  met_iff check_cf896130120c_25 e
example : tests check_cf896130120c_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第二十九条（节选）　省、设区的市设立的科学技术奖应当重点奖励经过转化、推广并取得重大经济效益、环境效益、社会效益的优秀科技成果。
并列行为核对
-/
def check_71bf86719977_29 : Rule := ⟨"省、设区的市设立的科学技术奖", "重点奖励经过转化、推广", .none, "取得重大经济效益、环境效益、社会效益的优秀科技成果"⟩
theorem rule_71bf86719977_29 (e : Evidence) :
    review check_71bf86719977_29 e = .met ↔ fulfilled check_71bf86719977_29 e :=
  met_iff check_71bf86719977_29 e
example : tests check_71bf86719977_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第十六条（节选）　新建、扩建建设工程，根据国土空间规划需要配套建设信息基础设施的，建设单位应当按照国家和本省有关标准配套建设光缆、电缆、微波设备、卫星通信设备、机房、基站（含室内外分布系统）、铁塔、管道、杆路、交接箱和供电设备等通信基础设施，并将通信基础设施纳入建设工程的设计文件，
并列行为核对
-/
def check_c9b994ca9f88_16 : Rule := ⟨"新建、扩建建设工程，根据国土空间规划需要配套建设信息基础设施的，建设单位", "按照国家和本省有关标准配套建设光缆、电缆、微波设备、卫星通信设备、机房、基站（含室内外分布系统）、铁塔、管道、杆路、交接箱和供电设备等通信基础设施", .none, "将通信基础设施纳入建设工程的设计文件"⟩
theorem rule_c9b994ca9f88_16 (e : Evidence) :
    review check_c9b994ca9f88_16 e = .met ↔ fulfilled check_c9b994ca9f88_16 e :=
  met_iff check_c9b994ca9f88_16 e
example : tests check_c9b994ca9f88_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第十四条（节选）　省人民政府农业机械主管部门应当会同省人民政府发展和改革部门、财政部门，根据促进农业结构调整、发展粮食生产核心区建设、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布本省支持推广的先进适用的农业机械产品目录，并定期调整。
并列时效核对
-/
def check_f7dd40b06231_14 : Rule := ⟨"省人民政府农业机械主管部门", "会同省人民政府发展和改革部门、财政部门，根据促进农业结构调整、发展粮食生产核心区建设、保护自然资源与生态环境、推广农业新技术与加快农机具更新的原则，确定、公布本省支持推广的先进适用的农业机械产品目录", .timing "定期", "调整"⟩
theorem rule_f7dd40b06231_14 (e : Evidence) :
    review check_f7dd40b06231_14 e = .met ↔ fulfilled check_f7dd40b06231_14 e :=
  met_iff check_f7dd40b06231_14 e
example : tests check_f7dd40b06231_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第十六条（节选）　县级以上人民政府农业机械主管部门以及产品质量监督部门、工商行政管理部门应当按照各自职责明确投诉监督机构，公布监督电话，设置监督信箱，并负责接受农业机械产品质量、维修质量和作业质量的投诉，
并列行为核对
-/
def check_f7dd40b06231_16 : Rule := ⟨"县级以上人民政府农业机械主管部门以及产品质量监督部门、工商行政管理部门", "按照各自职责明确投诉监督机构，公布监督电话，设置监督信箱", .none, "负责接受农业机械产品质量、维修质量和作业质量的投诉"⟩
theorem rule_f7dd40b06231_16 (e : Evidence) :
    review check_f7dd40b06231_16 e = .met ↔ fulfilled check_f7dd40b06231_16 e :=
  met_iff check_f7dd40b06231_16 e
example : tests check_f7dd40b06231_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第十七条（节选）　被调查单位和个人应当予以配合，提供有关资料和信息，并对其真实性负责。
并列行为核对
-/
def check_f7dd40b06231_17 : Rule := ⟨"被调查单位和个人", "予以配合，提供有关资料和信息", .none, "对其真实性负责"⟩
theorem rule_f7dd40b06231_17 (e : Evidence) :
    review check_f7dd40b06231_17 e = .met ↔ fulfilled check_f7dd40b06231_17 e :=
  met_iff check_f7dd40b06231_17 e
example : tests check_f7dd40b06231_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb152a794ff4
原文节选
第三十一条（节选）　从事拖拉机、联合收割机驾驶培训活动的机构，应当具备与其培训活动相适应的场地、设备、人员等条件，并接受农业机械主管部门的监督管理。
并列行为核对
-/
def check_f7dd40b06231_31 : Rule := ⟨"从事拖拉机、联合收割机驾驶培训活动的机构，", "具备与其培训活动相适应的场地、设备、人员等条件", .none, "接受农业机械主管部门的监督管理"⟩
theorem rule_f7dd40b06231_31 (e : Evidence) :
    review check_f7dd40b06231_31 e = .met ↔ fulfilled check_f7dd40b06231_31 e :=
  met_iff check_f7dd40b06231_31 e
example : tests check_f7dd40b06231_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第二十九条（节选）　乡、镇人民政府应当对农村土地承包经营权流转合同及有关文件、文本、资料等进行归档并妥善保管。
并列行为核对
-/
def check_178af47c225c_29 : Rule := ⟨"乡、镇人民政府", "对农村土地承包经营权流转合同及有关文件、文本、资料等进行归档", .none, "妥善保管"⟩
theorem rule_178af47c225c_29 (e : Evidence) :
    review check_178af47c225c_29 e = .met ↔ fulfilled check_178af47c225c_29 e :=
  met_iff check_178af47c225c_29 e
example : tests check_178af47c225c_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第十六条（节选）　各项开支应当由集体经济组织主管财务的负责人按照制度审批，严格审批手续，并接受群众监督。
并列行为核对
-/
def check_42084d06dd79_16 : Rule := ⟨"各项开支", "由集体经济组织主管财务的负责人按照制度审批，严格审批手续", .none, "接受群众监督"⟩
theorem rule_42084d06dd79_16 (e : Evidence) :
    review check_42084d06dd79_16 e = .met ↔ fulfilled check_42084d06dd79_16 e :=
  met_iff check_42084d06dd79_16 e
example : tests check_42084d06dd79_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第十六条（节选）　农民合作社应当实行财务公开，定期向本社成员公布经营状况、财务状况、成员权益，及时公布获得财政补助、接受他人捐赠等重大事项并接受监督。
并列行为核对
-/
def check_93c79d4d222c_16 : Rule := ⟨"农民合作社", "实行财务公开，定期向本社成员公布经营状况、财务状况、成员权益，及时公布获得财政补助、接受他人捐赠等重大事项", .none, "接受监督"⟩
theorem rule_93c79d4d222c_16 (e : Evidence) :
    review check_93c79d4d222c_16 e = .met ↔ fulfilled check_93c79d4d222c_16 e :=
  met_iff check_93c79d4d222c_16 e
example : tests check_93c79d4d222c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287697f93483
原文节选
第十六条（节选）　执行劳动和社会保障监察公务应当由两名以上劳动和社会保障监察人员共同进行，出示执法证件，并告知被检查单位监察的内容、要求和法律依据。
并列行为核对
-/
def check_d625ad9909b8_16 : Rule := ⟨"执行劳动和社会保障监察公务", "由两名以上劳动和社会保障监察人员共同进行，出示执法证件", .none, "告知被检查单位监察的内容、要求和法律依据"⟩
theorem rule_d625ad9909b8_16 (e : Evidence) :
    review check_d625ad9909b8_16 e = .met ↔ fulfilled check_d625ad9909b8_16 e :=
  met_iff check_d625ad9909b8_16 e
example : tests check_d625ad9909b8_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十四条（节选）　配套工程运行机构应当合理布设水质监测点，定期开展水质监测，并向用水单位公开水质监测信息。
并列行为核对
-/
def check_2d3df403292f_34 : Rule := ⟨"配套工程运行机构", "合理布设水质监测点，定期开展水质监测", .none, "向用水单位公开水质监测信息"⟩
theorem rule_2d3df403292f_34 (e : Evidence) :
    review check_2d3df403292f_34 e = .met ↔ fulfilled check_2d3df403292f_34 e :=
  met_iff check_2d3df403292f_34 e
example : tests check_2d3df403292f_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第三十五条（节选）　受水区设区的市、县级人民政府应当组织有关部门和配套工程运行机构，对配套工程保护范围内的环境状况和污染风险进行调查评估，筛查可能存在的风险因素，并采取相应的风险防范措施。
并列行为核对
-/
def check_2d3df403292f_35 : Rule := ⟨"受水区设区的市、县级人民政府", "组织有关部门和配套工程运行机构，对配套工程保护范围内的环境状况和污染风险进行调查评估，筛查可能存在的风险因素", .none, "采取相应的风险防范措施"⟩
theorem rule_2d3df403292f_35 (e : Evidence) :
    review check_2d3df403292f_35 e = .met ↔ fulfilled check_2d3df403292f_35 e :=
  met_iff check_2d3df403292f_35 e
example : tests check_2d3df403292f_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第三十七条（节选）　规范性文件备案审查工作结束后，备案审查工作机构、相关专工委应当整理相关资料，并移交人民代表大会常务委员会办公厅（室）归档保存。
并列行为核对
-/
def check_947ea75fd192_37 : Rule := ⟨"规范性文件备案审查工作结束后，备案审查工作机构、相关专工委", "整理相关资料", .none, "移交人民代表大会常务委员会办公厅（室）归档保存"⟩
theorem rule_947ea75fd192_37 (e : Evidence) :
    review check_947ea75fd192_37 e = .met ↔ fulfilled check_947ea75fd192_37 e :=
  met_iff check_947ea75fd192_37 e
example : tests check_947ea75fd192_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第十二条（节选）　编制国土保护和治理规划应当经过专家论证，并征求公众和其他有关方面的意见。
并列行为核对
-/
def check_205d0eab00a0_12 : Rule := ⟨"编制国土保护和治理规划", "经过专家论证", .none, "征求公众和其他有关方面的意见"⟩
theorem rule_205d0eab00a0_12 (e : Evidence) :
    review check_205d0eab00a0_12 e = .met ↔ fulfilled check_205d0eab00a0_12 e :=
  met_iff check_205d0eab00a0_12 e
example : tests check_205d0eab00a0_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第四十四条（节选）　计划在执行过程中经评估需要进行调整的，省人民政府应当提出调整方案，并说明调整的理由和依据，
并列行为核对
-/
def check_d0deee9a156b_44 : Rule := ⟨"计划在执行过程中经评估需要进行调整的，省人民政府", "提出调整方案", .none, "说明调整的理由和依据"⟩
theorem rule_d0deee9a156b_44 (e : Evidence) :
    review check_d0deee9a156b_44 e = .met ↔ fulfilled check_d0deee9a156b_44 e :=
  met_iff check_d0deee9a156b_44 e
example : tests check_d0deee9a156b_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第十二条（节选）　制定地方土壤污染风险管控标准，应当组织专家进行审查和论证，并征求有关部门、行业协会、企业事业单位和公众等方面的意见。
并列行为核对
-/
def check_81c1a6dd6b79_12 : Rule := ⟨"制定地方土壤污染风险管控标准，", "组织专家进行审查和论证", .none, "征求有关部门、行业协会、企业事业单位和公众等方面的意见"⟩
theorem rule_81c1a6dd6b79_12 (e : Evidence) :
    review check_81c1a6dd6b79_12 e = .met ↔ fulfilled check_81c1a6dd6b79_12 e :=
  met_iff check_81c1a6dd6b79_12 e
example : tests check_81c1a6dd6b79_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第三十五条（节选）　实施土壤污染状况调查活动应当按照国家和本省相关标准、指南和技术规范开展，并编制土壤污染状况调查报告。
并列行为核对
-/
def check_81c1a6dd6b79_35 : Rule := ⟨"实施土壤污染状况调查活动", "按照国家和本省相关标准、指南和技术规范开展", .none, "编制土壤污染状况调查报告"⟩
theorem rule_81c1a6dd6b79_35 (e : Evidence) :
    review check_81c1a6dd6b79_35 e = .met ↔ fulfilled check_81c1a6dd6b79_35 e :=
  met_iff check_81c1a6dd6b79_35 e
example : tests check_81c1a6dd6b79_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第四十二条（节选）　从事土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动的单位，应当具备相应的专业能力，包括具备与其承担业务相适应的工作场所、相关专业技术人员和设备等，并加强专业技术人员生态环境保护法律法规、管理政策和专业知识培训，
并列行为核对
-/
def check_81c1a6dd6b79_42 : Rule := ⟨"从事土壤污染状况调查和土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动的单位，", "具备相应的专业能力，包括具备与其承担业务相适应的工作场所、相关专业技术人员和设备等", .none, "加强专业技术人员生态环境保护法律法规、管理政策和专业知识培训"⟩
theorem rule_81c1a6dd6b79_42 (e : Evidence) :
    review check_81c1a6dd6b79_42 e = .met ↔ fulfilled check_81c1a6dd6b79_42 e :=
  met_iff check_81c1a6dd6b79_42 e
example : tests check_81c1a6dd6b79_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十三条（节选）　提出法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_acb76ce5812d_23 : Rule := ⟨"提出法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_acb76ce5812d_23 (e : Evidence) :
    review check_acb76ce5812d_23 e = .met ↔ fulfilled check_acb76ce5812d_23 e :=
  met_iff check_acb76ce5812d_23 e
example : tests check_acb76ce5812d_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第七条（节选）　从事地质勘查及地质勘探工程、地质测绘和各类样品的采集、加工和测试等活动的单位，应当向省以上人民政府地质矿产主管部门申请办理勘查资格登记手续，领取相应的地质勘查资格证书并按照资格证书规定的范围从事地质勘查活动。
并列行为核对
-/
def check_edd9a7f1d50c_7 : Rule := ⟨"从事地质勘查及地质勘探工程、地质测绘和各类样品的采集、加工和测试等活动的单位，", "向省以上人民政府地质矿产主管部门申请办理勘查资格登记手续，领取相应的地质勘查资格证书", .none, "按照资格证书规定的范围从事地质勘查活动"⟩
theorem rule_edd9a7f1d50c_7 (e : Evidence) :
    review check_edd9a7f1d50c_7 e = .met ↔ fulfilled check_edd9a7f1d50c_7 e :=
  met_iff check_edd9a7f1d50c_7 e
example : tests check_edd9a7f1d50c_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第二十八条（节选）　承担地质勘查项目的单位应当按照国家规定的地质勘查技术规范、设计文件和合同约定进行施工，并建立健全质量保证体系，
并列行为核对
-/
def check_edd9a7f1d50c_28 : Rule := ⟨"承担地质勘查项目的单位", "按照国家规定的地质勘查技术规范、设计文件和合同约定进行施工", .none, "建立健全质量保证体系"⟩
theorem rule_edd9a7f1d50c_28 (e : Evidence) :
    review check_edd9a7f1d50c_28 e = .met ↔ fulfilled check_edd9a7f1d50c_28 e :=
  met_iff check_edd9a7f1d50c_28 e
example : tests check_edd9a7f1d50c_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十八条（节选）　建设工程的分期实施范围应当相对完整，并在建设工程规划许可证附图中明确分期同步配套建设的基础设施、公共服务设施。
并列行为核对
-/
def check_0713ee63705a_58 : Rule := ⟨"建设工程的分期实施范围", "相对完整", .none, "在建设工程规划许可证附图中明确分期同步配套建设的基础设施、公共服务设施"⟩
theorem rule_0713ee63705a_58 (e : Evidence) :
    review check_0713ee63705a_58 e = .met ↔ fulfilled check_0713ee63705a_58 e :=
  met_iff check_0713ee63705a_58 e
example : tests check_0713ee63705a_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第二十八条（节选）　城市环境卫生专业规划应当根据城市布局、自然环境、现状特点，结合当地社会经济状况编制，并符合城市容貌标准和城市环境卫生设施设置标准。
并列行为核对
-/
def check_204ded70c591_28 : Rule := ⟨"城市环境卫生专业规划", "根据城市布局、自然环境、现状特点，结合当地社会经济状况编制", .none, "符合城市容貌标准和城市环境卫生设施设置标准"⟩
theorem rule_204ded70c591_28 (e : Evidence) :
    review check_204ded70c591_28 e = .met ↔ fulfilled check_204ded70c591_28 e :=
  met_iff check_204ded70c591_28 e
example : tests check_204ded70c591_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第五条（节选）　县级和乡级土地利用总体规划应当按照国家技术规程，确定基本农田保护区，并在规划文本和图件中明确基本农田保护的数量和位置。
并列行为核对
-/
def check_701435618c7e_5 : Rule := ⟨"县级和乡级土地利用总体规划", "按照国家技术规程，确定基本农田保护区", .none, "在规划文本和图件中明确基本农田保护的数量和位置"⟩
theorem rule_701435618c7e_5 (e : Evidence) :
    review check_701435618c7e_5 e = .met ↔ fulfilled check_701435618c7e_5 e :=
  met_iff check_701435618c7e_5 e
example : tests check_701435618c7e_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十一条（节选）　用于工业生产的锅炉应当达到国家和本省规定的锅炉大气污染物排放标准，并标明燃料要求和大气污染物排放控制指标。
并列行为核对
-/
def check_72943cdb3206_31 : Rule := ⟨"用于工业生产的锅炉", "达到国家和本省规定的锅炉大气污染物排放标准", .none, "标明燃料要求和大气污染物排放控制指标"⟩
theorem rule_72943cdb3206_31 (e : Evidence) :
    review check_72943cdb3206_31 e = .met ↔ fulfilled check_72943cdb3206_31 e :=
  met_iff check_72943cdb3206_31 e
example : tests check_72943cdb3206_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十六条（节选）　从事各类工程建设等施工活动以及物料运输、堆放和其他产生扬尘污染物的建设单位和施工单位，应当向所在地人民政府负责监督管理扬尘污染防治的主管部门备案，并采取措施防止产生扬尘污染。
并列行为核对
-/
def check_72943cdb3206_36 : Rule := ⟨"从事各类工程建设等施工活动以及物料运输、堆放和其他产生扬尘污染物的建设单位和施工单位，", "向所在地人民政府负责监督管理扬尘污染防治的主管部门备案", .none, "采取措施防止产生扬尘污染"⟩
theorem rule_72943cdb3206_36 (e : Evidence) :
    review check_72943cdb3206_36 e = .met ↔ fulfilled check_72943cdb3206_36 e :=
  met_iff check_72943cdb3206_36 e
example : tests check_72943cdb3206_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三十四条（节选）　生产经营单位应当将重大危险源存在的危险因素和安全措施、应急措施及时如实告知从业人员和相关人员，在醒目位置设置警示标志，并按照有关规定将重大危险源及其有关安全措施、应急预案报应急管理部门和有关部门备案，
并列行为核对
-/
def check_16c5d607e5bb_34 : Rule := ⟨"生产经营单位", "将重大危险源存在的危险因素和安全措施、应急措施及时如实告知从业人员和相关人员，在醒目位置设置警示标志", .none, "按照有关规定将重大危险源及其有关安全措施、应急预案报应急管理部门和有关部门备案"⟩
theorem rule_16c5d607e5bb_34 (e : Evidence) :
    review check_16c5d607e5bb_34 e = .met ↔ fulfilled check_16c5d607e5bb_34 e :=
  met_iff check_16c5d607e5bb_34 e
example : tests check_16c5d607e5bb_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三十七条（节选）　宗教教职人员跨省从事宗教教务活动，应当经省宗教团体同意，并报省宗教事务部门备案。
并列行为核对
-/
def check_111af4b3a8ea_37 : Rule := ⟨"宗教教职人员跨省从事宗教教务活动，", "经省宗教团体同意", .none, "报省宗教事务部门备案"⟩
theorem rule_111af4b3a8ea_37 (e : Evidence) :
    review check_111af4b3a8ea_37 e = .met ↔ fulfilled check_111af4b3a8ea_37 e :=
  met_iff check_111af4b3a8ea_37 e
example : tests check_111af4b3a8ea_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第四十九条（节选）　县级以上人民政府用于实施义务教育财政拨款的增长比例应当高于财政经常性收入的增长比例，并保证在校学生人均义务教育费用、人均公用经费和教职工工资逐步增长。
并列行为核对
-/
def check_f9114d1f9da8_49 : Rule := ⟨"县级以上人民政府用于实施义务教育财政拨款的增长比例", "高于财政经常性收入的增长比例", .none, "保证在校学生人均义务教育费用、人均公用经费和教职工工资逐步增长"⟩
theorem rule_f9114d1f9da8_49 (e : Evidence) :
    review check_f9114d1f9da8_49 e = .met ↔ fulfilled check_f9114d1f9da8_49 e :=
  met_iff check_f9114d1f9da8_49 e
example : tests check_f9114d1f9da8_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五十条（节选）　县级人民政府编制预算，应当均衡安排义务教育经费，并向农村地区学校和薄弱学校倾斜。
并列行为核对
-/
def check_f9114d1f9da8_50 : Rule := ⟨"县级人民政府编制预算，", "均衡安排义务教育经费", .none, "向农村地区学校和薄弱学校倾斜"⟩
theorem rule_f9114d1f9da8_50 (e : Evidence) :
    review check_f9114d1f9da8_50 e = .met ↔ fulfilled check_f9114d1f9da8_50 e :=
  met_iff check_f9114d1f9da8_50 e
example : tests check_f9114d1f9da8_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第六条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，向本级人民代表大会代表通报，并向社会公开。
并列公开核对
-/
def check_8d5e0ad5b425_6 : Rule := ⟨"常务委员会行使监督职权的情况，", "向本级人民代表大会报告，向本级人民代表大会代表通报", .audience "向社会", "公开"⟩
theorem rule_8d5e0ad5b425_6 (e : Evidence) :
    review check_8d5e0ad5b425_6 e = .met ↔ fulfilled check_8d5e0ad5b425_6 e :=
  met_iff check_8d5e0ad5b425_6 e
example : tests check_8d5e0ad5b425_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第五条（节选）　对受委托的组织应当加强管理，对其实施行政处罚的行为负责监督，并对该行为的后果承担法律责任。
并列行为核对
-/
def check_b2b559d2d279_5 : Rule := ⟨"对受委托的组织", "加强管理，对其实施行政处罚的行为负责监督", .none, "对该行为的后果承担法律责任"⟩
theorem rule_b2b559d2d279_5 (e : Evidence) :
    review check_b2b559d2d279_5 e = .met ↔ fulfilled check_b2b559d2d279_5 e :=
  met_iff check_b2b559d2d279_5 e
example : tests check_b2b559d2d279_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876f42134e1
原文节选
第二十一条（节选）　村民小组组长应当对本组村民负责，并接受本组村民的监督。
并列行为核对
-/
def check_63a381afcc3f_21 : Rule := ⟨"村民小组组长", "对本组村民负责", .none, "接受本组村民的监督"⟩
theorem rule_63a381afcc3f_21 (e : Evidence) :
    review check_63a381afcc3f_21 e = .met ↔ fulfilled check_63a381afcc3f_21 e :=
  met_iff check_63a381afcc3f_21 e
example : tests check_63a381afcc3f_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第十四条（节选）　广播、电视、报纸、电信、互联网等传播媒体向社会传播气象预报、灾害性天气警报等气象信息，必须使用气象主管机构所属的气象台站直接提供的适时气象信息，并标明发布的时间和气象台站的名称。
并列行为核对
-/
def check_39d6bb55eb58_14 : Rule := ⟨"广播、电视、报纸、电信、互联网等传播媒体向社会传播气象预报、灾害性天气警报等气象信息，", "使用气象主管机构所属的气象台站直接提供的适时气象信息", .none, "标明发布的时间和气象台站的名称"⟩
theorem rule_39d6bb55eb58_14 (e : Evidence) :
    review check_39d6bb55eb58_14 e = .met ↔ fulfilled check_39d6bb55eb58_14 e :=
  met_iff check_39d6bb55eb58_14 e
example : tests check_39d6bb55eb58_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第四十九条（节选）　经营洗浴、洗车等高耗水的服务行业，应当采用符合国家规定的节水工艺，安装、使用节约用水设施、设备，根据用水定额制定并实施节水计划。
并列行为核对
-/
def check_68cbbe0d7045_49 : Rule := ⟨"经营洗浴、洗车等高耗水的服务行业，", "采用符合国家规定的节水工艺，安装、使用节约用水设施、设备，根据用水定额制定", .none, "实施节水计划"⟩
theorem rule_68cbbe0d7045_49 (e : Evidence) :
    review check_68cbbe0d7045_49 e = .met ↔ fulfilled check_68cbbe0d7045_49 e :=
  met_iff check_68cbbe0d7045_49 e
example : tests check_68cbbe0d7045_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第十七条（节选）　矿山需要闭坑时，矿山企业必须对闭坑后可能引起的危害采取预防措施，编制闭坑设计，提前报矿山企业主管部门批准，并报当地劳动行政主管部门备案，
并列行为核对
-/
def check_c27ae4528192_17 : Rule := ⟨"矿山需要闭坑时，矿山企业", "对闭坑后可能引起的危害采取预防措施，编制闭坑设计，提前报矿山企业主管部门批准", .none, "报当地劳动行政主管部门备案"⟩
theorem rule_c27ae4528192_17 (e : Evidence) :
    review check_c27ae4528192_17 e = .met ↔ fulfilled check_c27ae4528192_17 e :=
  met_iff check_c27ae4528192_17 e
example : tests check_c27ae4528192_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六条（节选）　从事建筑活动的勘察、设计、施工单位和建筑工程的监理、工程质量检测中介服务机构，必须依照法律、行政法规的有关规定，向建设行政主管部门申请领取相应的资质证书，并按照资质证书规定的业务范围从事建筑和中介服务活动。
并列行为核对
-/
def check_71241f330ea1_6 : Rule := ⟨"从事建筑活动的勘察、设计、施工单位和建筑工程的监理、工程质量检测中介服务机构，", "依照法律、行政法规的有关规定，向建设行政主管部门申请领取相应的资质证书", .none, "按照资质证书规定的业务范围从事建筑和中介服务活动"⟩
theorem rule_71241f330ea1_6 (e : Evidence) :
    review check_71241f330ea1_6 e = .met ↔ fulfilled check_71241f330ea1_6 e :=
  met_iff check_71241f330ea1_6 e
example : tests check_71241f330ea1_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第十一条（节选）　在本省从事建筑及中介服务活动的省外企业，应当向省建设行政主管部门报送企业信息，并接受工程所在地县级以上人民政府建设行政主管部门的监督管理。
并列行为核对
-/
def check_71241f330ea1_11 : Rule := ⟨"在本省从事建筑及中介服务活动的省外企业，", "向省建设行政主管部门报送企业信息", .none, "接受工程所在地县级以上人民政府建设行政主管部门的监督管理"⟩
theorem rule_71241f330ea1_11 (e : Evidence) :
    review check_71241f330ea1_11 e = .met ↔ fulfilled check_71241f330ea1_11 e :=
  met_iff check_71241f330ea1_11 e
example : tests check_71241f330ea1_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第十条（节选）　在技术交易活动中，卖方应当是所提供技术的合法拥有者，并保证其技术的真实性、合法性；
并列行为核对
-/
def check_e3ca36c8df5f_10 : Rule := ⟨"在技术交易活动中，卖方", "是所提供技术的合法拥有者", .none, "保证其技术的真实性、合法性"⟩
theorem rule_e3ca36c8df5f_10 (e : Evidence) :
    review check_e3ca36c8df5f_10 e = .met ↔ fulfilled check_e3ca36c8df5f_10 e :=
  met_iff check_e3ca36c8df5f_10 e
example : tests check_e3ca36c8df5f_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第三十一条（节选）　城乡客运车辆应当按照规定线路行驶，在规定站点上下乘客，并加强乘客引导管理，
并列行为核对
-/
def check_011995cd4a72_31 : Rule := ⟨"城乡客运车辆", "按照规定线路行驶，在规定站点上下乘客", .none, "加强乘客引导管理"⟩
theorem rule_011995cd4a72_31 (e : Evidence) :
    review check_011995cd4a72_31 e = .met ↔ fulfilled check_011995cd4a72_31 e :=
  met_iff check_011995cd4a72_31 e
example : tests check_011995cd4a72_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十九条（节选）　候选人自愿放弃候选人资格的，应当在选举日七日前以书面形式向村民选举委员会提出，缺额的候选人按提名时得票多少的顺序递补，并予以公布。
并列行为核对
-/
def check_861609c9625e_19 : Rule := ⟨"候选人自愿放弃候选人资格的，", "在选举日七日前以书面形式向村民选举委员会提出，缺额的候选人按提名时得票多少的顺序递补", .none, "予以公布"⟩
theorem rule_861609c9625e_19 (e : Evidence) :
    review check_861609c9625e_19 e = .met ↔ fulfilled check_861609c9625e_19 e :=
  met_iff check_861609c9625e_19 e
example : tests check_861609c9625e_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第二十九条（节选）　鉴定委员会进行医学技术鉴定时，必须由五名以上单数相关专业的成员参加，并实行回避制度。
并列行为核对
-/
def check_78aeaaba71f9_29 : Rule := ⟨"鉴定委员会进行医学技术鉴定时，", "由五名以上单数相关专业的成员参加", .none, "实行回避制度"⟩
theorem rule_78aeaaba71f9_29 (e : Evidence) :
    review check_78aeaaba71f9_29 e = .met ↔ fulfilled check_78aeaaba71f9_29 e :=
  met_iff check_78aeaaba71f9_29 e
example : tests check_78aeaaba71f9_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二十七条（节选）　从事民用建筑节能检测的建设工程质量检测机构应当依法取得相应等级的资质证书，在其资质许可的范围内从事民用建筑节能检测活动，并对其出具的检测结果负责。
并列行为核对
-/
def check_b8f215997880_27 : Rule := ⟨"从事民用建筑节能检测的建设工程质量检测机构", "依法取得相应等级的资质证书，在其资质许可的范围内从事民用建筑节能检测活动", .none, "对其出具的检测结果负责"⟩
theorem rule_b8f215997880_27 (e : Evidence) :
    review check_b8f215997880_27 e = .met ↔ fulfilled check_b8f215997880_27 e :=
  met_iff check_b8f215997880_27 e
example : tests check_b8f215997880_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f86c7b5130
原文节选
第三十条（节选）　县级以上人民政府应当监督检查下级人民政府及其有关部门履行气候资源保护和开发利用情况，并纳入综合考核内容，
并列行为核对
-/
def check_bae668b900a5_30 : Rule := ⟨"县级以上人民政府", "监督检查下级人民政府及其有关部门履行气候资源保护和开发利用情况", .none, "纳入综合考核内容"⟩
theorem rule_bae668b900a5_30 (e : Evidence) :
    review check_bae668b900a5_30 e = .met ↔ fulfilled check_bae668b900a5_30 e :=
  met_iff check_bae668b900a5_30 e
example : tests check_bae668b900a5_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第十三条（节选）　县级以上人民政府有关部门在国家和省重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及城乡规划编制中，应当依法开展气候可行性论证，并将论证结果纳入项目可行性研究报告。
并列行为核对
-/
def check_4f4e48859405_13 : Rule := ⟨"县级以上人民政府有关部门在国家和省重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及城乡规划编制中，", "依法开展气候可行性论证", .none, "将论证结果纳入项目可行性研究报告"⟩
theorem rule_4f4e48859405_13 (e : Evidence) :
    review check_4f4e48859405_13 e = .met ↔ fulfilled check_4f4e48859405_13 e :=
  met_iff check_4f4e48859405_13 e
example : tests check_4f4e48859405_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第四十二条（节选）　县级以上人民政府在气象灾害应急处置工作结束后，应当组织有关部门对气象灾害造成的损失进行调查评估，制定恢复重建计划，组织实施，并向上一级人民政府报告。
并列行为核对
-/
def check_4f4e48859405_42 : Rule := ⟨"县级以上人民政府在气象灾害应急处置工作结束后，", "组织有关部门对气象灾害造成的损失进行调查评估，制定恢复重建计划，组织实施", .none, "向上一级人民政府报告"⟩
theorem rule_4f4e48859405_42 (e : Evidence) :
    review check_4f4e48859405_42 e = .met ↔ fulfilled check_4f4e48859405_42 e :=
  met_iff check_4f4e48859405_42 e
example : tests check_4f4e48859405_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第十二条（节选）　大型水库和与防汛工作有密切关系的中型水库、闸坝等水利工程以及与水资源管理工作有关的重要取退水口，应当设置水文监测设施，确定专人负责，并在省水文机构的指导下，
并列行为核对
-/
def check_27b0267123e0_12 : Rule := ⟨"大型水库和与防汛工作有密切关系的中型水库、闸坝等水利工程以及与水资源管理工作有关的重要取退水口，", "设置水文监测设施，确定专人负责", .none, "在省水文机构的指导下"⟩
theorem rule_27b0267123e0_12 (e : Evidence) :
    review check_27b0267123e0_12 e = .met ↔ fulfilled check_27b0267123e0_12 e :=
  met_iff check_27b0267123e0_12 e
example : tests check_27b0267123e0_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第五十三条（节选）　依法实行排污许可管理的企业事业单位和其他生产经营者，应当按照有关规定和监测规范，对其排放的水污染物进行监测，并保存原始监测记录。
并列行为核对
-/
def check_2fc163dd2369_53 : Rule := ⟨"依法实行排污许可管理的企业事业单位和其他生产经营者，", "按照有关规定和监测规范，对其排放的水污染物进行监测", .none, "保存原始监测记录"⟩
theorem rule_2fc163dd2369_53 (e : Evidence) :
    review check_2fc163dd2369_53 e = .met ↔ fulfilled check_2fc163dd2369_53 e :=
  met_iff check_2fc163dd2369_53 e
example : tests check_2fc163dd2369_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第五十条（节选）　省、设区的市、县（市、区）应当明确河（湖）长制工作机构，负责协助本级总河（湖）长、河（湖）长对下级河（湖）长和本级责任部门落实河（湖）长制工作任务进行指导、协调、督察，并定期通报相关情况；
并列时效核对
-/
def check_35e914854612_50 : Rule := ⟨"省、设区的市、县（市、区）", "明确河（湖）长制工作机构，负责协助本级总河（湖）长、河（湖）长对下级河（湖）长和本级责任部门落实河（湖）长制工作任务进行指导、协调、督察", .timing "定期", "通报相关情况"⟩
theorem rule_35e914854612_50 (e : Evidence) :
    review check_35e914854612_50 e = .met ↔ fulfilled check_35e914854612_50 e :=
  met_iff check_35e914854612_50 e
example : tests check_35e914854612_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第十七条（节选）　出海船舶应当按规定标明船名、船号、船籍港和悬挂船名牌，并保持字迹清晰。
并列行为核对
-/
def check_5fe9abf6c46b_17 : Rule := ⟨"出海船舶", "按规定标明船名、船号、船籍港和悬挂船名牌", .none, "保持字迹清晰"⟩
theorem rule_5fe9abf6c46b_17 (e : Evidence) :
    review check_5fe9abf6c46b_17 e = .met ↔ fulfilled check_5fe9abf6c46b_17 e :=
  met_iff check_5fe9abf6c46b_17 e
example : tests check_5fe9abf6c46b_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第十三条（节选）　律师事务所、基层法律服务所应当根据法律援助机构指派，及时安排律师、基层法律服务工作者承办法律援助案件，并对本所律师、基层法律服务工作者履行法律援助义务提供支持和保障。
并列行为核对
-/
def check_78fa0e06bc4f_13 : Rule := ⟨"律师事务所、基层法律服务所", "根据法律援助机构指派，及时安排律师、基层法律服务工作者承办法律援助案件", .none, "对本所律师、基层法律服务工作者履行法律援助义务提供支持和保障"⟩
theorem rule_78fa0e06bc4f_13 (e : Evidence) :
    review check_78fa0e06bc4f_13 e = .met ↔ fulfilled check_78fa0e06bc4f_13 e :=
  met_iff check_78fa0e06bc4f_13 e
example : tests check_78fa0e06bc4f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第十五条（节选）　征收、征用集体所有的水域、滩涂，应当依照法律、法规规定办理，并依法给予补偿。
并列依据核对
-/
def check_02a90266dee8_15 : Rule := ⟨"征收、征用集体所有的水域、滩涂，", "依照法律、法规规定办理", .legalBasis "依法", "给予补偿"⟩
theorem rule_02a90266dee8_15 (e : Evidence) :
    review check_02a90266dee8_15 e = .met ↔ fulfilled check_02a90266dee8_15 e :=
  met_iff check_02a90266dee8_15 e
example : tests check_02a90266dee8_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二十四条（节选）　渔业船舶应当悬挂统一式样的船名牌并保持清晰、完整。
并列行为核对
-/
def check_aadfa7586b43_24 : Rule := ⟨"渔业船舶", "悬挂统一式样的船名牌", .none, "保持清晰、完整"⟩
theorem rule_aadfa7586b43_24 (e : Evidence) :
    review check_aadfa7586b43_24 e = .met ↔ fulfilled check_aadfa7586b43_24 e :=
  met_iff check_aadfa7586b43_24 e
example : tests check_aadfa7586b43_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第二十七条（节选）　海洋渔业船舶从事捕捞养殖作业的，应当编组出海作业，明确编组指挥船，并保持相互通信畅通，
并列行为核对
-/
def check_aadfa7586b43_27 : Rule := ⟨"海洋渔业船舶从事捕捞养殖作业的，", "编组出海作业，明确编组指挥船", .none, "保持相互通信畅通"⟩
theorem rule_aadfa7586b43_27 (e : Evidence) :
    review check_aadfa7586b43_27 e = .met ↔ fulfilled check_aadfa7586b43_27 e :=
  met_iff check_aadfa7586b43_27 e
example : tests check_aadfa7586b43_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第三十六条（节选）　渔业港口内的渔业船舶应当在规定区域停泊，并采取有效的防风、防火、防冻、防煤气中毒、防盗等措施，
并列行为核对
-/
def check_aadfa7586b43_36 : Rule := ⟨"渔业港口内的渔业船舶", "在规定区域停泊", .none, "采取有效的防风、防火、防冻、防煤气中毒、防盗等措施"⟩
theorem rule_aadfa7586b43_36 (e : Evidence) :
    review check_aadfa7586b43_36 e = .met ↔ fulfilled check_aadfa7586b43_36 e :=
  met_iff check_aadfa7586b43_36 e
example : tests check_aadfa7586b43_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第十三条（节选）　港口建设项目应当明确对施工期废水、废气、噪声、固体废物、粉尘等污染的防治措施，将污染防治和生态保护的费用列入工程预算，并在施工承包合同中明确施工单位污染防治责任。
并列行为核对
-/
def check_abfd3a490c9c_13 : Rule := ⟨"港口建设项目", "明确对施工期废水、废气、噪声、固体废物、粉尘等污染的防治措施，将污染防治和生态保护的费用列入工程预算", .none, "在施工承包合同中明确施工单位污染防治责任"⟩
theorem rule_abfd3a490c9c_13 (e : Evidence) :
    review check_abfd3a490c9c_13 e = .met ↔ fulfilled check_abfd3a490c9c_13 e :=
  met_iff check_abfd3a490c9c_13 e
example : tests check_abfd3a490c9c_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第十五条（节选）　省级重要湿地、一般湿地名录及范围应当根据湿地资源实际情况及时调整，并按照原批准程序办理。
并列行为核对
-/
def check_a1e3bca57542_15 : Rule := ⟨"省级重要湿地、一般湿地名录及范围", "根据湿地资源实际情况及时调整", .none, "按照原批准程序办理"⟩
theorem rule_a1e3bca57542_15 (e : Evidence) :
    review check_a1e3bca57542_15 e = .met ↔ fulfilled check_a1e3bca57542_15 e :=
  met_iff check_a1e3bca57542_15 e
example : tests check_a1e3bca57542_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第十四条（节选）　确需变更的，应当由原编制部门组织开展专题研究、评估论证，并按照原程序报经批准。
并列行为核对
-/
def check_7cba8fe9d43a_14 : Rule := ⟨"确需变更的，", "由原编制部门组织开展专题研究、评估论证", .none, "按照原程序报经批准"⟩
theorem rule_7cba8fe9d43a_14 (e : Evidence) :
    review check_7cba8fe9d43a_14 e = .met ↔ fulfilled check_7cba8fe9d43a_14 e :=
  met_iff check_7cba8fe9d43a_14 e
example : tests check_7cba8fe9d43a_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第十五条（节选）　在矿区范围批准后，采矿权申请人是矿山企业的，应当向地质矿产主管部门缴纳采矿权有偿取得费用，领取采矿许可证，并办理采矿权登记手续；
并列行为核对
-/
def check_b5e7776a47e1_15 : Rule := ⟨"在矿区范围批准后，采矿权申请人是矿山企业的，", "向地质矿产主管部门缴纳采矿权有偿取得费用，领取采矿许可证", .none, "办理采矿权登记手续"⟩
theorem rule_b5e7776a47e1_15 (e : Evidence) :
    review check_b5e7776a47e1_15 e = .met ↔ fulfilled check_b5e7776a47e1_15 e :=
  met_iff check_b5e7776a47e1_15 e
example : tests check_b5e7776a47e1_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第八条（节选）　各级农业、工业等行政主管部门应当结合各自职能和任务制定本行业科普工作计划，并组织实施；
并列行为核对
-/
def check_a84fe293e96d_8 : Rule := ⟨"各级农业、工业等行政主管部门", "结合各自职能和任务制定本行业科普工作计划", .none, "组织实施"⟩
theorem rule_a84fe293e96d_8 (e : Evidence) :
    review check_a84fe293e96d_8 e = .met ↔ fulfilled check_a84fe293e96d_8 e :=
  met_iff check_a84fe293e96d_8 e
example : tests check_a84fe293e96d_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第九条（节选）　各级教育行政主管部门应当会同有关部门、团体制定青少年科普教育和活动计划，并组织实施；
并列行为核对
-/
def check_a84fe293e96d_9 : Rule := ⟨"各级教育行政主管部门", "会同有关部门、团体制定青少年科普教育和活动计划", .none, "组织实施"⟩
theorem rule_a84fe293e96d_9 (e : Evidence) :
    review check_a84fe293e96d_9 e = .met ↔ fulfilled check_a84fe293e96d_9 e :=
  met_iff check_a84fe293e96d_9 e
example : tests check_a84fe293e96d_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b164f6e0d
原文节选
第七条（节选）　机关、团体、企业事业单位、部队、村（居）民委员会应当按照规定组织本单位、本区域的人员参加绿化活动，履行植树义务，并做好本单位、本区域的绿化工作。
并列行为核对
-/
def check_9227b2ae6c0c_7 : Rule := ⟨"机关、团体、企业事业单位、部队、村（居）民委员会", "按照规定组织本单位、本区域的人员参加绿化活动，履行植树义务", .none, "做好本单位、本区域的绿化工作"⟩
theorem rule_9227b2ae6c0c_7 (e : Evidence) :
    review check_9227b2ae6c0c_7 e = .met ↔ fulfilled check_9227b2ae6c0c_7 e :=
  met_iff check_9227b2ae6c0c_7 e
example : tests check_9227b2ae6c0c_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第四十四条（节选）　为老年人提供优待服务的单位，应当明示优待服务内容，并在向老年人提供服务时告知相关优待规定。
并列行为核对
-/
def check_278e2a2c3dd0_44 : Rule := ⟨"为老年人提供优待服务的单位，", "明示优待服务内容", .none, "在向老年人提供服务时告知相关优待规定"⟩
theorem rule_278e2a2c3dd0_44 (e : Evidence) :
    review check_278e2a2c3dd0_44 e = .met ↔ fulfilled check_278e2a2c3dd0_44 e :=
  met_iff check_278e2a2c3dd0_44 e
example : tests check_278e2a2c3dd0_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
原文节选
第五条（节选）　县级以上人民政府工业和信息化、住房城乡建设、交通运输、农业、统计等有关部门以及负责机关事务管理工作的机构，应当在各自的职责范围内负责节能监督管理工作，并接受同级节能主管部门的指导。
并列行为核对
-/
def check_4c37fd95da13_5 : Rule := ⟨"县级以上人民政府工业和信息化、住房城乡建设、交通运输、农业、统计等有关部门以及负责机关事务管理工作的机构，", "在各自的职责范围内负责节能监督管理工作", .none, "接受同级节能主管部门的指导"⟩
theorem rule_4c37fd95da13_5 (e : Evidence) :
    review check_4c37fd95da13_5 e = .met ↔ fulfilled check_4c37fd95da13_5 e :=
  met_iff check_4c37fd95da13_5 e
example : tests check_4c37fd95da13_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第二十四条（节选）　经营者应当配备与经营项目相适应的计量器具，并保持其计量准确。
并列行为核对
-/
def check_e319d6a5d829_24 : Rule := ⟨"经营者", "配备与经营项目相适应的计量器具", .none, "保持其计量准确"⟩
theorem rule_e319d6a5d829_24 (e : Evidence) :
    review check_e319d6a5d829_24 e = .met ↔ fulfilled check_e319d6a5d829_24 e :=
  met_iff check_e319d6a5d829_24 e
example : tests check_e319d6a5d829_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第十五条（节选）　稽察特派员应当认真听取被稽察单位的意见，并对其陈述、申辩的事项、理由和证据进行核实。
并列行为核对
-/
def check_a0af615bae36_15 : Rule := ⟨"稽察特派员", "认真听取被稽察单位的意见", .none, "对其陈述、申辩的事项、理由和证据进行核实"⟩
theorem rule_a0af615bae36_15 (e : Evidence) :
    review check_a0af615bae36_15 e = .met ↔ fulfilled check_a0af615bae36_15 e :=
  met_iff check_a0af615bae36_15 e
example : tests check_a0af615bae36_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第十三条（节选）　长城所在地县级以上人民政府及其文物主管部门应当根据长城点段的本体类型、价值特征、保存状况和城乡区位等因素，制定并实施科学合理的保护措施。
并列行为核对
-/
def check_ef59704e481b_13 : Rule := ⟨"长城所在地县级以上人民政府及其文物主管部门", "根据长城点段的本体类型、价值特征、保存状况和城乡区位等因素，制定", .none, "实施科学合理的保护措施"⟩
theorem rule_ef59704e481b_13 (e : Evidence) :
    review check_ef59704e481b_13 e = .met ↔ fulfilled check_ef59704e481b_13 e :=
  met_iff check_ef59704e481b_13 e
example : tests check_ef59704e481b_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第三十七条（节选）　地震灾害发生后，县级以上人民政府地震工作主管部门对地震灾区应当加强地震监测，在地震现场设立流动观测点，及时分析、判定、报告地震活动趋势，并组织开展破坏性地震科学调查工作，
并列行为核对
-/
def check_61f683a2d737_37 : Rule := ⟨"地震灾害发生后，县级以上人民政府地震工作主管部门对地震灾区", "加强地震监测，在地震现场设立流动观测点，及时分析、判定、报告地震活动趋势", .none, "组织开展破坏性地震科学调查工作"⟩
theorem rule_61f683a2d737_37 (e : Evidence) :
    review check_61f683a2d737_37 e = .met ↔ fulfilled check_61f683a2d737_37 e :=
  met_iff check_61f683a2d737_37 e
example : tests check_61f683a2d737_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746c5735ed0179
原文节选
第四十二条（节选）　重大、较大及一般地震灾害发生后，省人民政府应当组织有关部门和地震灾区设区的市、县（市）人民政府，根据国家有关规定编制地震灾后恢复重建规划并组织实施。
并列行为核对
-/
def check_61f683a2d737_42 : Rule := ⟨"重大、较大及一般地震灾害发生后，省人民政府", "组织有关部门和地震灾区设区的市、县（市）人民政府，根据国家有关规定编制地震灾后恢复重建规划", .none, "组织实施"⟩
theorem rule_61f683a2d737_42 (e : Evidence) :
    review check_61f683a2d737_42 e = .met ↔ fulfilled check_61f683a2d737_42 e :=
  met_iff check_61f683a2d737_42 e
example : tests check_61f683a2d737_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三十五条（节选）　县级以上人民政府对与非物质文化遗产代表性项目直接关联的遗址、遗迹及其附属物，应当划定保护范围，制定具体保护措施，建立专门档案，并在进行城乡规划和建设时采取措施予以整体保护。
并列行为核对
-/
def check_0930f9e5febf_35 : Rule := ⟨"县级以上人民政府对与非物质文化遗产代表性项目直接关联的遗址、遗迹及其附属物，", "划定保护范围，制定具体保护措施，建立专门档案", .none, "在进行城乡规划和建设时采取措施予以整体保护"⟩
theorem rule_0930f9e5febf_35 (e : Evidence) :
    review check_0930f9e5febf_35 e = .met ↔ fulfilled check_0930f9e5febf_35 e :=
  met_iff check_0930f9e5febf_35 e
example : tests check_0930f9e5febf_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a94ad265fc0
原文节选
第四条（节选）　餐饮服务提供者应当加强餐饮服务从业人员佩戴口罩的管理，为其从业人员免费提供符合国家、行业等相关标准的口罩，监督从业人员佩戴口罩，并按照国家有关规定对废弃口罩进行收集处理；
并列行为核对
-/
def check_cadbf7215281_4 : Rule := ⟨"餐饮服务提供者", "加强餐饮服务从业人员佩戴口罩的管理，为其从业人员免费提供符合国家、行业等相关标准的口罩，监督从业人员佩戴口罩", .none, "按照国家有关规定对废弃口罩进行收集处理"⟩
theorem rule_cadbf7215281_4 (e : Evidence) :
    review check_cadbf7215281_4 e = .met ↔ fulfilled check_cadbf7215281_4 e :=
  met_iff check_cadbf7215281_4 e
example : tests check_cadbf7215281_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十八条（节选）　雄安新区应当采取措施引进北京市和其他地区优质医疗资源，促进医疗资源和信息共享，并依法支持、鼓励社会资本和境外医疗人员参与提供医疗卫生服务。
并列依据核对
-/
def check_c3cbbfd622d8_58 : Rule := ⟨"雄安新区", "采取措施引进北京市和其他地区优质医疗资源，促进医疗资源和信息共享", .legalBasis "依法", "支持、鼓励社会资本和境外医疗人员参与提供医疗卫生服务"⟩
theorem rule_c3cbbfd622d8_58 (e : Evidence) :
    review check_c3cbbfd622d8_58 e = .met ↔ fulfilled check_c3cbbfd622d8_58 e :=
  met_iff check_c3cbbfd622d8_58 e
example : tests check_c3cbbfd622d8_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
