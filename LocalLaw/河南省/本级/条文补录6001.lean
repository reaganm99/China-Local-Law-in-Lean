import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第十七条（节选）　用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作内容、工作地点、工作条件、基本劳动报酬、福利待遇、社会保险等招聘信息，应当真实、合法，不得含有民族、种族、性别、宗教信仰等方面的歧视性内容。
同案履行及禁止核对
-/
def check_60274f72c4ac_17 : Rule :=
  ⟨"用人单位发布或者向人力资源服务机构提供的单位基本情况、招聘人数、招聘条件、工作内容、工作地点、工作条件、基本劳动报酬、福利待遇、社会保险等招聘信息，应当", "真实、合法", "不得", "含有民族、种族、性别、宗教信仰等方面的歧视性内容", .mustNot⟩
theorem rule_60274f72c4ac_17 (e : Evidence) :
    review check_60274f72c4ac_17 e = .met ↔ complete check_60274f72c4ac_17 e :=
  met_iff check_60274f72c4ac_17 e
example : tests check_60274f72c4ac_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第二十三条（节选）　人力资源服务机构接受用人单位委托招聘人员，或者大众传播媒介、公共场所管理者、电信业务经营者以及互联网信息服务提供者等接受用人单位委托发布招聘信息，应当要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人身份证件、用人单位的委托证明，并对所提供材料的真实性、合法性进行审查。
同案两步履行核对
-/
def check_60274f72c4ac_23 : Rule :=
  ⟨"人力资源服务机构接受用人单位委托招聘人员，或者大众传播媒介、公共场所管理者、电信业务经营者以及互联网信息服务提供者等接受用人单位委托发布招聘信息，应当", "要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人身份证件、用人单位的委托证明", "并", "对所提供材料的真实性、合法性进行审查", .must⟩
theorem rule_60274f72c4ac_23 (e : Evidence) :
    review check_60274f72c4ac_23 e = .met ↔ complete check_60274f72c4ac_23 e :=
  met_iff check_60274f72c4ac_23 e
example : tests check_60274f72c4ac_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第四条（节选）　价格监督检查应当保护合法、公开、公平竞争，制止价格欺诈、价格垄断、牟取暴利以及乱涨价、乱收费等扰乱价格秩序和破坏物价稳定的违法行为。
并列行动分别核对
-/
def check_36cc2c82e290_4 : Rule :=
  ⟨"价格监督检查应当", "保护合法、公开、公平竞争", "", "制止价格欺诈、价格垄断、牟取暴利以及乱涨价、乱收费等扰乱价格秩序和破坏物价稳定的违法行为", .must⟩
theorem rule_36cc2c82e290_4 (e : Evidence) :
    review check_36cc2c82e290_4 e = .met ↔ complete check_36cc2c82e290_4 e :=
  met_iff check_36cc2c82e290_4 e
example : tests check_36cc2c82e290_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第二十一条（节选）　商业银行等金融机构对同等申请条件下经营主体的贷款利率和贷款条件应当保持一致，不得对中小企业等经营主体设置贷款审批歧视性规定。
同案履行及禁止核对
-/
def check_691b26ad3739_21 : Rule :=
  ⟨"商业银行等金融机构对同等申请条件下经营主体的贷款利率和贷款条件应当", "保持一致", "不得", "对中小企业等经营主体设置贷款审批歧视性规定", .mustNot⟩
theorem rule_691b26ad3739_21 (e : Evidence) :
    review check_691b26ad3739_21 e = .met ↔ complete check_691b26ad3739_21 e :=
  met_iff check_691b26ad3739_21 e
example : tests check_691b26ad3739_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十条（节选）　县级以上人民政府财政用于科学技术经费的增长幅度，应当高于本级财政经常性收入的增长幅度，并优先用于高新技术研究开发与成果转化。
同案两步履行核对
-/
def check_5e5278600723_40 : Rule :=
  ⟨"县级以上人民政府财政用于科学技术经费的增长幅度，应当", "高于本级财政经常性收入的增长幅度", "并", "优先用于高新技术研究开发与成果转化", .must⟩
theorem rule_5e5278600723_40 (e : Evidence) :
    review check_5e5278600723_40 e = .met ↔ complete check_5e5278600723_40 e :=
  met_iff check_5e5278600723_40 e
example : tests check_5e5278600723_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十四条（节选）　公路建设项目应当实行招标投标和工程监理制度，不得转包。
同案履行及禁止核对
-/
def check_23b4da955db5_14 : Rule :=
  ⟨"公路建设项目应当", "实行招标投标和工程监理制度", "不得", "转包", .mustNot⟩
theorem rule_23b4da955db5_14 (e : Evidence) :
    review check_23b4da955db5_14 e = .met ↔ complete check_23b4da955db5_14 e :=
  met_iff check_23b4da955db5_14 e
example : tests check_23b4da955db5_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第二十条（节选）　县级以上人民政府对穿越饮用水水源保护区的道路、桥梁，应当设置交通警示牌、防护栏，建设截流沟、沉淀池等必要的应急防护设施。
并列行动分别核对
-/
def check_8c4887704ab6_20 : Rule :=
  ⟨"县级以上人民政府对穿越饮用水水源保护区的道路、桥梁，应当", "设置交通警示牌、防护栏", "", "建设截流沟、沉淀池等必要的应急防护设施", .must⟩
theorem rule_8c4887704ab6_20 (e : Evidence) :
    review check_8c4887704ab6_20 e = .met ↔ complete check_8c4887704ab6_20 e :=
  met_iff check_8c4887704ab6_20 e
example : tests check_8c4887704ab6_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第十二条（节选）　编制历史文化名城保护规划，应当进行科学论证，并广泛征求有关部门、专家学者和社会公众的意见。
同案两步履行核对
-/
def check_053fc9e6f8cb_12 : Rule :=
  ⟨"编制历史文化名城保护规划，应当", "进行科学论证", "并", "广泛征求有关部门、专家学者和社会公众的意见", .must⟩
theorem rule_053fc9e6f8cb_12 (e : Evidence) :
    review check_053fc9e6f8cb_12 e = .met ↔ complete check_053fc9e6f8cb_12 e :=
  met_iff check_053fc9e6f8cb_12 e
example : tests check_053fc9e6f8cb_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第四十条（节选）　提请常务委员会会议审议的地方性法规案，有关专门委员会应当就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见，并在收到地方性法规案后六个月内向主任会议报告。
同案两步履行核对
-/
def check_8f72b9c1c125_40 : Rule :=
  ⟨"提请常务委员会会议审议的地方性法规案，有关专门委员会应当", "就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见", "并", "在收到地方性法规案后六个月内向主任会议报告", .must⟩
theorem rule_8f72b9c1c125_40 (e : Evidence) :
    review check_8f72b9c1c125_40 e = .met ↔ complete check_8f72b9c1c125_40 e :=
  met_iff check_8f72b9c1c125_40 e
example : tests check_8f72b9c1c125_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第十一条（节选）　地方铁路发展规划应当依据本省经济建设的实际需要制定，并与国家铁路、公路运输和内河航运发展规划相协调。
同案两步履行核对
-/
def check_0a94fb1f6351_11 : Rule :=
  ⟨"地方铁路发展规划应当", "依据本省经济建设的实际需要制定", "并", "与国家铁路、公路运输和内河航运发展规划相协调", .must⟩
theorem rule_0a94fb1f6351_11 (e : Evidence) :
    review check_0a94fb1f6351_11 e = .met ↔ complete check_0a94fb1f6351_11 e :=
  met_iff check_0a94fb1f6351_11 e
example : tests check_0a94fb1f6351_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十一条（节选）　安阳殷墟保护规划应当纳入省级国土空间规划、黄河流域生态保护和高质量发展规划，并与省、安阳市相关专项规划相衔接。
同案两步履行核对
-/
def check_76fb7f13717f_11 : Rule :=
  ⟨"安阳殷墟保护规划应当", "纳入省级国土空间规划、黄河流域生态保护和高质量发展规划", "并", "与省、安阳市相关专项规划相衔接", .must⟩
theorem rule_76fb7f13717f_11 (e : Evidence) :
    review check_76fb7f13717f_11 e = .met ↔ complete check_76fb7f13717f_11 e :=
  met_iff check_76fb7f13717f_11 e
example : tests check_76fb7f13717f_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第三十三条（节选）　对同时担任两级以上人民代表大会代表职务的代表，如果采取法律规定的限制人身自由措施，应当按照程序同时向有关人民代表大会主席团或者常务委员会提出许可的申请，并按照其中最高一级人民代表大会主席团或者常务委员会的决定执行。
同案两步履行核对
-/
def check_f1c7849e8b92_33 : Rule :=
  ⟨"对同时担任两级以上人民代表大会代表职务的代表，如果采取法律规定的限制人身自由措施，应当", "按照程序同时向有关人民代表大会主席团或者常务委员会提出许可的申请", "并", "按照其中最高一级人民代表大会主席团或者常务委员会的决定执行", .must⟩
theorem rule_f1c7849e8b92_33 (e : Evidence) :
    review check_f1c7849e8b92_33 e = .met ↔ complete check_f1c7849e8b92_33 e :=
  met_iff check_f1c7849e8b92_33 e
example : tests check_f1c7849e8b92_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十五条（节选）　招标人应当将资格预审结果同时书面通知所有申请参加资格预审的潜在投标人，并向未通过资格预审的潜在投标人书面说明理由。
同案两步履行核对
-/
def check_25a91bd07b24_25 : Rule :=
  ⟨"招标人应当", "将资格预审结果同时书面通知所有申请参加资格预审的潜在投标人", "并", "向未通过资格预审的潜在投标人书面说明理由", .must⟩
theorem rule_25a91bd07b24_25 (e : Evidence) :
    review check_25a91bd07b24_25 e = .met ↔ complete check_25a91bd07b24_25 e :=
  met_iff check_25a91bd07b24_25 e
example : tests check_25a91bd07b24_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第四条（节选）　基本建设、旅游开发和文物利用等活动应当遵守文物保护工作的方针，不得对文物造成损害。
同案履行及禁止核对
-/
def check_25ba3f7da0ea_4 : Rule :=
  ⟨"基本建设、旅游开发和文物利用等活动应当", "遵守文物保护工作的方针", "不得", "对文物造成损害", .mustNot⟩
theorem rule_25ba3f7da0ea_4 (e : Evidence) :
    review check_25ba3f7da0ea_4 e = .met ↔ complete check_25ba3f7da0ea_4 e :=
  met_iff check_25ba3f7da0ea_4 e
example : tests check_25ba3f7da0ea_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十条（节选）　各类普通教育和特殊教育机构，应当严格按照《残疾人保障法》第二十五条、第二十六条的有关规定招收残疾人就学，不得拒绝。
同案履行及禁止核对
-/
def check_69a281abd2c7_20 : Rule :=
  ⟨"各类普通教育和特殊教育机构，应当", "严格按照《残疾人保障法》第二十五条、第二十六条的有关规定招收残疾人就学", "不得", "拒绝", .mustNot⟩
theorem rule_69a281abd2c7_20 (e : Evidence) :
    review check_69a281abd2c7_20 e = .met ↔ complete check_69a281abd2c7_20 e :=
  met_iff check_69a281abd2c7_20 e
example : tests check_69a281abd2c7_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十八条（节选）　机关、团体、企业事业单位、民办非企业单位，应当按在职职工总数的一定比例安排残疾人就业，并为其选择适当的工种和岗位。
同案两步履行核对
-/
def check_69a281abd2c7_28 : Rule :=
  ⟨"机关、团体、企业事业单位、民办非企业单位，应当", "按在职职工总数的一定比例安排残疾人就业", "并", "为其选择适当的工种和岗位", .must⟩
theorem rule_69a281abd2c7_28 (e : Evidence) :
    review check_69a281abd2c7_28 e = .met ↔ complete check_69a281abd2c7_28 e :=
  met_iff check_69a281abd2c7_28 e
example : tests check_69a281abd2c7_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第三十三条（节选）　工会应当尊重企业及其投资者的合法权益，支持企业的生产和经营管理；
并列行动分别核对
-/
def check_7ed7c9915be5_33 : Rule :=
  ⟨"工会应当", "尊重企业及其投资者的合法权益", "", "支持企业的生产和经营管理", .must⟩
theorem rule_7ed7c9915be5_33 (e : Evidence) :
    review check_7ed7c9915be5_33 e = .met ↔ complete check_7ed7c9915be5_33 e :=
  met_iff check_7ed7c9915be5_33 e
example : tests check_7ed7c9915be5_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第三十八条（节选）　广播电视发射台、转播台、差转台、收转台必须按照规定的时间和节目内容完整地发射、转播广播电视节目，不得开办自办节目和播放广告。
同案履行及禁止核对
-/
def check_ea0cb3dc4372_38 : Rule :=
  ⟨"广播电视发射台、转播台、差转台、收转台必须", "按照规定的时间和节目内容完整地发射、转播广播电视节目", "不得", "开办自办节目和播放广告", .mustNot⟩
theorem rule_ea0cb3dc4372_38 (e : Evidence) :
    review check_ea0cb3dc4372_38 e = .met ↔ complete check_ea0cb3dc4372_38 e :=
  met_iff check_ea0cb3dc4372_38 e
example : tests check_ea0cb3dc4372_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四十三条（节选）　扶贫项目的立项、设计、实施，应当公开征求扶持对象的意见，尊重其意愿。
并列行动分别核对
-/
def check_67d22869f36d_43 : Rule :=
  ⟨"扶贫项目的立项、设计、实施，应当", "公开征求扶持对象的意见", "", "尊重其意愿", .must⟩
theorem rule_67d22869f36d_43 (e : Evidence) :
    review check_67d22869f36d_43 e = .met ↔ complete check_67d22869f36d_43 e :=
  met_iff check_67d22869f36d_43 e
example : tests check_67d22869f36d_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第十三条（节选）　被督导单位及其工作人员对依法实施的教育督导应当积极配合，不得拒绝和阻挠。
同案履行及禁止核对
-/
def check_7fe741706a5f_13 : Rule :=
  ⟨"被督导单位及其工作人员对依法实施的教育督导应当", "积极配合", "不得", "拒绝和阻挠", .mustNot⟩
theorem rule_7fe741706a5f_13 (e : Evidence) :
    review check_7fe741706a5f_13 e = .met ↔ complete check_7fe741706a5f_13 e :=
  met_iff check_7fe741706a5f_13 e
example : tests check_7fe741706a5f_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第七十七条（节选）　A级旅游景区实行讲解员服务制度，讲解员应当经过培训后上岗，并佩戴景区统一制发的讲解员标识。
同案两步履行核对
-/
def check_3a12a0ee0679_77 : Rule :=
  ⟨"A级旅游景区实行讲解员服务制度，讲解员应当", "经过培训后上岗", "并", "佩戴景区统一制发的讲解员标识", .must⟩
theorem rule_3a12a0ee0679_77 (e : Evidence) :
    review check_3a12a0ee0679_77 e = .met ↔ complete check_3a12a0ee0679_77 e :=
  met_iff check_3a12a0ee0679_77 e
example : tests check_3a12a0ee0679_77 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第六十一条（节选）　勘探、采矿、开采地下水、人工回灌补给地下水以及建设地下工程和污水输送管道，应当采取防护措施，不得污染地下水。
同案履行及禁止核对
-/
def check_59572cad7cb7_61 : Rule :=
  ⟨"勘探、采矿、开采地下水、人工回灌补给地下水以及建设地下工程和污水输送管道，应当", "采取防护措施", "不得", "污染地下水", .mustNot⟩
theorem rule_59572cad7cb7_61 (e : Evidence) :
    review check_59572cad7cb7_61 e = .met ↔ complete check_59572cad7cb7_61 e :=
  met_iff check_59572cad7cb7_61 e
example : tests check_59572cad7cb7_61 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十三条（节选）　县级以上人民政府及其林业部门，应当组织、协调有关部门建立湿地执法协作机制，加强对湿地保护和管理工作的监督检查。
并列行动分别核对
-/
def check_759913f3cad4_23 : Rule :=
  ⟨"县级以上人民政府及其林业部门，应当", "组织、协调有关部门建立湿地执法协作机制", "", "加强对湿地保护和管理工作的监督检查", .must⟩
theorem rule_759913f3cad4_23 (e : Evidence) :
    review check_759913f3cad4_23 e = .met ↔ complete check_759913f3cad4_23 e :=
  met_iff check_759913f3cad4_23 e
example : tests check_759913f3cad4_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第十七条（节选）　开办烟草专卖品生产企业，应当依法取得烟草专卖生产企业许可证，并经市场监督管理部门核准登记。
同案两步履行核对
-/
def check_c80d7d012819_17 : Rule :=
  ⟨"开办烟草专卖品生产企业，应当", "依法取得烟草专卖生产企业许可证", "并", "经市场监督管理部门核准登记", .must⟩
theorem rule_c80d7d012819_17 (e : Evidence) :
    review check_c80d7d012819_17 e = .met ↔ complete check_c80d7d012819_17 e :=
  met_iff check_c80d7d012819_17 e
example : tests check_c80d7d012819_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第十九条（节选）　从事烟草制品批发业务，应当依法取得烟草专卖批发企业许可证，并经市场监督管理部门核准登记。
同案两步履行核对
-/
def check_c80d7d012819_19 : Rule :=
  ⟨"从事烟草制品批发业务，应当", "依法取得烟草专卖批发企业许可证", "并", "经市场监督管理部门核准登记", .must⟩
theorem rule_c80d7d012819_19 (e : Evidence) :
    review check_c80d7d012819_19 e = .met ↔ complete check_c80d7d012819_19 e :=
  met_iff check_c80d7d012819_19 e
example : tests check_c80d7d012819_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第三十三条（节选）　发生煤矿安全事故，煤矿企业、有关部门应当依法及时、如实报告，不得隐瞒不报、谎报或者拖延不报。
同案履行及禁止核对
-/
def check_8ea8d7d183af_33 : Rule :=
  ⟨"发生煤矿安全事故，煤矿企业、有关部门应当", "依法及时、如实报告", "不得", "隐瞒不报、谎报或者拖延不报", .mustNot⟩
theorem rule_8ea8d7d183af_33 (e : Evidence) :
    review check_8ea8d7d183af_33 e = .met ↔ complete check_8ea8d7d183af_33 e :=
  met_iff check_8ea8d7d183af_33 e
example : tests check_8ea8d7d183af_33 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第四十条（节选）　用以交易的水权应当已经通过水量分配方案、取水许可、县级以上人民政府或者其授权的水行政主管部门确认，并具备相应的工程条件和计量监测能力。
同案两步履行核对
-/
def check_4e4c26197269_40 : Rule :=
  ⟨"用以交易的水权应当", "已经通过水量分配方案、取水许可、县级以上人民政府或者其授权的水行政主管部门确认", "并", "具备相应的工程条件和计量监测能力", .must⟩
theorem rule_4e4c26197269_40 (e : Evidence) :
    review check_4e4c26197269_40 e = .met ↔ complete check_4e4c26197269_40 e :=
  met_iff check_4e4c26197269_40 e
example : tests check_4e4c26197269_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十四条（节选）　见义勇为人员因见义勇为致残，符合视同工伤情形的，应当认定为工伤，并按照《工伤保险条例》和《河南省工伤保险条例》的规定享受工伤保险待遇；
同案两步履行核对
-/
def check_2ddc3bb664dd_24 : Rule :=
  ⟨"见义勇为人员因见义勇为致残，符合视同工伤情形的，应当", "认定为工伤", "并", "按照《工伤保险条例》和《河南省工伤保险条例》的规定享受工伤保险待遇", .must⟩
theorem rule_2ddc3bb664dd_24 (e : Evidence) :
    review check_2ddc3bb664dd_24 e = .met ↔ complete check_2ddc3bb664dd_24 e :=
  met_iff check_2ddc3bb664dd_24 e
example : tests check_2ddc3bb664dd_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十九条（节选）　为社会提供公证数据的产品质量检验机构，应当经省级以上计量行政主管部门计量认证，并按国家有关规定申请复查。
同案两步履行核对
-/
def check_12406aee531a_29 : Rule :=
  ⟨"为社会提供公证数据的产品质量检验机构，应当", "经省级以上计量行政主管部门计量认证", "并", "按国家有关规定申请复查", .must⟩
theorem rule_12406aee531a_29 (e : Evidence) :
    review check_12406aee531a_29 e = .met ↔ complete check_12406aee531a_29 e :=
  met_iff check_12406aee531a_29 e
example : tests check_12406aee531a_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十六条（节选）　经营快递业务的企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人，并告知收件人或者代收人当面验收。
同案两步履行核对
-/
def check_4bce119aadf3_26 : Rule :=
  ⟨"经营快递业务的企业应当", "将快件投递到约定的收件地址、收件人或者收件人指定的代收人", "并", "告知收件人或者代收人当面验收", .must⟩
theorem rule_4bce119aadf3_26 (e : Evidence) :
    review check_4bce119aadf3_26 e = .met ↔ complete check_4bce119aadf3_26 e :=
  met_iff check_4bce119aadf3_26 e
example : tests check_4bce119aadf3_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十三条（节选）　高速公路服务区应当建设停车区、休息区、购物区、餐饮区、加油充电区、汽车维修区、交通安全宣传区等功能区，配备无障碍公共卫生间、饮用水等免费配套服务设施以及污水处理、夜间照明、备用电源等设施。
并列行动分别核对
-/
def check_36a9e4726305_13 : Rule :=
  ⟨"高速公路服务区应当", "建设停车区、休息区、购物区、餐饮区、加油充电区、汽车维修区、交通安全宣传区等功能区", "", "配备无障碍公共卫生间、饮用水等免费配套服务设施以及污水处理、夜间照明、备用电源等设施", .must⟩
theorem rule_36a9e4726305_13 (e : Evidence) :
    review check_36a9e4726305_13 e = .met ↔ complete check_36a9e4726305_13 e :=
  met_iff check_36a9e4726305_13 e
example : tests check_36a9e4726305_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
