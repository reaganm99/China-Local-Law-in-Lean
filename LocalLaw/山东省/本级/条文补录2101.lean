import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第十条（节选）　县级以上人民政府可以采取政府购买服务的方式，委托人力资源服务机构开展人力资源服务活动。
许可条件与方式
-/
def check_f5bceec54f28_10 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采取政府购买服务的方式", "委托人力资源服务机构开展人力资源服务活动"⟩
theorem rule_f5bceec54f28_10 (e : Evidence) :
    review check_f5bceec54f28_10 e = .allowed ↔ established check_f5bceec54f28_10 e :=
  established_iff check_f5bceec54f28_10 e
example : tests check_f5bceec54f28_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第二十二条（节选）　人力资源服务机构可以与用人单位订立人力资源管理服务外包合同，向用人单位提供人力资源业务流程、招聘流程、薪酬福利等外包服务。
许可条件与完整事项
-/
def check_f5bceec54f28_22 : Rule := ⟨.may, none, some "人力资源服务机构", .none, "与用人单位订立人力资源管理服务外包合同，向用人单位提供人力资源业务流程、招聘流程、薪酬福利等外包服务"⟩
theorem rule_f5bceec54f28_22 (e : Evidence) :
    review check_f5bceec54f28_22 e = .allowed ↔ established check_f5bceec54f28_22 e :=
  established_iff check_f5bceec54f28_22 e
example : tests check_f5bceec54f28_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第十一条（节选）　县级以上人民政府可以根据当地气候特点、地理条件、人员密集度、交通、通讯等，提出人工影响天气作业点布设需求。
许可条件与完整事项
-/
def check_15bfaf706842_11 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "根据当地气候特点、地理条件、人员密集度、交通、通讯等，提出人工影响天气作业点布设需求"⟩
theorem rule_15bfaf706842_11 (e : Evidence) :
    review check_15bfaf706842_11 e = .allowed ↔ established check_15bfaf706842_11 e :=
  established_iff check_15bfaf706842_11 e
example : tests check_15bfaf706842_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第四十二条（节选）　设区的市、县（市、区）人民政府可以结合本地实际制定人才奖励政策，对有突出贡献的人才给予表彰奖励。
许可条件与依据
-/
def check_1322f8e03c76_42 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .basis "结合本地实际制定人才奖励政策", "对有突出贡献的人才给予表彰奖励"⟩
theorem rule_1322f8e03c76_42 (e : Evidence) :
    review check_1322f8e03c76_42 e = .allowed ↔ established check_1322f8e03c76_42 e :=
  established_iff check_1322f8e03c76_42 e
example : tests check_1322f8e03c76_42 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十八条（节选）　听证机构可以根据本规定和每次举行立法听证会的情况，制定具体的听证规则和会场纪律。
许可条件与依据
-/
def check_a853768c455c_18 : Rule := ⟨.may, none, some "听证机构", .basis "根据本规定和每次举行立法听证会的情况", "制定具体的听证规则和会场纪律"⟩
theorem rule_a853768c455c_18 (e : Evidence) :
    review check_a853768c455c_18 e = .allowed ↔ established check_a853768c455c_18 e :=
  established_iff check_a853768c455c_18 e
example : tests check_a853768c455c_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第九条（节选）　常务委员会主任会议可以根据需要，决定常务委员会专家顾问、基层立法联系点有关人员等列席和安排公民旁听常务委员会会议。
许可条件与完整事项
-/
def check_0328901fc30f_9 : Rule := ⟨.may, none, some "常务委员会主任会议", .none, "根据需要，决定常务委员会专家顾问、基层立法联系点有关人员等列席和安排公民旁听常务委员会会议"⟩
theorem rule_0328901fc30f_9 (e : Evidence) :
    review check_0328901fc30f_9 e = .allowed ↔ established check_0328901fc30f_9 e :=
  established_iff check_0328901fc30f_9 e
example : tests check_0328901fc30f_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第二十三条（节选）　常务委员会全体会议听取有关报告后，可以由分组会议和联组会议进行审议；
许可条件与完整事项
-/
def check_0328901fc30f_23 : Rule := ⟨.may, some "常务委员会全体会议听取有关报告后", none, .none, "由分组会议和联组会议进行审议"⟩
theorem rule_0328901fc30f_23 (e : Evidence) :
    review check_0328901fc30f_23 e = .allowed ↔ established check_0328901fc30f_23 e :=
  established_iff check_0328901fc30f_23 e
example : tests check_0328901fc30f_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十二条（节选）　常务委员会主任会议可以向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议。
许可条件与完整事项
-/
def check_0328901fc30f_32 : Rule := ⟨.may, none, some "常务委员会主任会议", .none, "向常务委员会提议组织关于特定问题的调查委员会，提请常务委员会审议"⟩
theorem rule_0328901fc30f_32 (e : Evidence) :
    review check_0328901fc30f_32 e = .allowed ↔ established check_0328901fc30f_32 e :=
  established_iff check_0328901fc30f_32 e
example : tests check_0328901fc30f_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_54d1c01650ec_10 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_54d1c01650ec_10 (e : Evidence) :
    review check_54d1c01650ec_10 e = .allowed ↔ established check_54d1c01650ec_10 e :=
  established_iff check_54d1c01650ec_10 e
example : tests check_54d1c01650ec_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十九条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_54d1c01650ec_19 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_54d1c01650ec_19 (e : Evidence) :
    review check_54d1c01650ec_19 e = .allowed ↔ established check_54d1c01650ec_19 e :=
  established_iff check_54d1c01650ec_19 e
example : tests check_54d1c01650ec_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十八条（节选）　应代表的要求，主席团可以组织候选人同代表见面、座谈。
许可条件与完整事项
-/
def check_54d1c01650ec_48 : Rule := ⟨.may, some "应代表的要求", some "主席团", .none, "组织候选人同代表见面、座谈"⟩
theorem rule_54d1c01650ec_48 (e : Evidence) :
    review check_54d1c01650ec_48 e = .allowed ↔ established check_54d1c01650ec_48 e :=
  established_iff check_54d1c01650ec_48 e
example : tests check_54d1c01650ec_48 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处可以在村（社区）设立便民服务站点，提供政务服务事项办理延伸服务。
许可条件与完整事项
-/
def check_6c39065599ce_33 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "在村（社区）设立便民服务站点，提供政务服务事项办理延伸服务"⟩
theorem rule_6c39065599ce_33 (e : Evidence) :
    review check_6c39065599ce_33 e = .allowed ↔ established check_6c39065599ce_33 e :=
  established_iff check_6c39065599ce_33 e
example : tests check_6c39065599ce_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十四条（节选）　县级以上人民政府可以通过设立引导资金、提供贷款贴息、发放补助资金以及风险补偿、示范推广等方式，对科技成果转化项目给予支持。
许可条件与方式
-/
def check_e048484a5eee_24 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过设立引导资金、提供贷款贴息、发放补助资金以及风险补偿、示范推广等方式", "对科技成果转化项目给予支持"⟩
theorem rule_e048484a5eee_24 (e : Evidence) :
    review check_e048484a5eee_24 e = .allowed ↔ established check_e048484a5eee_24 e :=
  established_iff check_e048484a5eee_24 e
example : tests check_e048484a5eee_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第十五条（节选）　各级人民政府和有关部门可以通过政府购买服务的方式，委托社会力量提供公共体育标准研究、统计分析、信息平台建设、设施运营与管理，以及体育运动竞赛组织与实施、公益性体育培训、健身指导等公共体育服务，组织承办体育交流与推广等公益性体育活动。
许可条件与方式
-/
def check_e295a5e49ce0_15 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .method "通过政府购买服务的方式", "委托社会力量提供公共体育标准研究、统计分析、信息平台建设、设施运营与管理，以及体育运动竞赛组织与实施、公益性体育培训、健身指导等公共体育服务，组织承办体育交流与推广等公益性体育活动"⟩
theorem rule_e295a5e49ce0_15 (e : Evidence) :
    review check_e295a5e49ce0_15 e = .allowed ↔ established check_e295a5e49ce0_15 e :=
  established_iff check_e295a5e49ce0_15 e
example : tests check_e295a5e49ce0_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第十九条（节选）　县级以上人民政府可以通过组织发放体育健身消费券等方式，引导公众到合法经营、符合条件的全民健身服务单位开展健身活动。
许可条件与方式
-/
def check_e295a5e49ce0_19 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过组织发放体育健身消费券等方式", "引导公众到合法经营、符合条件的全民健身服务单位开展健身活动"⟩
theorem rule_e295a5e49ce0_19 (e : Evidence) :
    review check_e295a5e49ce0_19 e = .allowed ↔ established check_e295a5e49ce0_19 e :=
  established_iff check_e295a5e49ce0_19 e
example : tests check_e295a5e49ce0_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第三十条（节选）　县级以上人民政府可以采用贴息等方式，支持金融机构向农民和农业生产经营组织购买先进适用的农业机械以及科研单位从事农业机械开发活动提供贷款。
许可条件与方式
-/
def check_5717aae8232a_30 : Rule := ⟨.may, none, some "县级以上人民政府", .method "采用贴息等方式", "支持金融机构向农民和农业生产经营组织购买先进适用的农业机械以及科研单位从事农业机械开发活动提供贷款"⟩
theorem rule_5717aae8232a_30 (e : Evidence) :
    review check_5717aae8232a_30 e = .allowed ↔ established check_5717aae8232a_30 e :=
  established_iff check_5717aae8232a_30 e
example : tests check_5717aae8232a_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第四十一条（节选）　村民委员会可以将村道的保护纳入村规民约，加强对村道保护的宣传，增强村民护路意识。
许可条件与完整事项
-/
def check_c8ff79c0c7bf_41 : Rule := ⟨.may, none, some "村民委员会", .none, "将村道的保护纳入村规民约，加强对村道保护的宣传，增强村民护路意识"⟩
theorem rule_c8ff79c0c7bf_41 (e : Evidence) :
    review check_c8ff79c0c7bf_41 e = .allowed ↔ established check_c8ff79c0c7bf_41 e :=
  established_iff check_c8ff79c0c7bf_41 e
example : tests check_c8ff79c0c7bf_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第五十一条（节选）　县级人民政府交通运输主管部门可以在农村公路上设置超限检测技术监控设施，自动检测、拍摄和记录行驶中货运车辆的车货总质量、外廓尺寸、车辆图像等信息。
许可条件与完整事项
-/
def check_c8ff79c0c7bf_51 : Rule := ⟨.may, none, some "县级人民政府交通运输主管部门", .none, "在农村公路上设置超限检测技术监控设施，自动检测、拍摄和记录行驶中货运车辆的车货总质量、外廓尺寸、车辆图像等信息"⟩
theorem rule_c8ff79c0c7bf_51 (e : Evidence) :
    review check_c8ff79c0c7bf_51 e = .allowed ↔ established check_c8ff79c0c7bf_51 e :=
  established_iff check_c8ff79c0c7bf_51 e
example : tests check_c8ff79c0c7bf_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十四条（节选）　订立劳动合同时，用人单位与劳动者可以约定试用期、培训、保守秘密、补充保险、竞业限制、福利待遇等事项。
许可条件与完整事项
-/
def check_7912c8cb29ce_14 : Rule := ⟨.may, some "订立劳动合同时", some "用人单位与劳动者", .none, "约定试用期、培训、保守秘密、补充保险、竞业限制、福利待遇等事项"⟩
theorem rule_7912c8cb29ce_14 (e : Evidence) :
    review check_7912c8cb29ce_14 e = .allowed ↔ established check_7912c8cb29ce_14 e :=
  established_iff check_7912c8cb29ce_14 e
example : tests check_7912c8cb29ce_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十六条（节选）　用人单位与劳动者协商一致，可以续订劳动合同；
许可条件与完整事项
-/
def check_7912c8cb29ce_16 : Rule := ⟨.may, some "用人单位与劳动者协商一致", none, .none, "续订劳动合同"⟩
theorem rule_7912c8cb29ce_16 (e : Evidence) :
    review check_7912c8cb29ce_16 e = .allowed ↔ established check_7912c8cb29ce_16 e :=
  established_iff check_7912c8cb29ce_16 e
example : tests check_7912c8cb29ce_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第二十五条（节选）　用人单位与劳动者协商一致，可以变更劳动合同。
许可条件与完整事项
-/
def check_7912c8cb29ce_25 : Rule := ⟨.may, some "用人单位与劳动者协商一致", none, .none, "变更劳动合同"⟩
theorem rule_7912c8cb29ce_25 (e : Evidence) :
    review check_7912c8cb29ce_25 e = .allowed ↔ established check_7912c8cb29ce_25 e :=
  established_iff check_7912c8cb29ce_25 e
example : tests check_7912c8cb29ce_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第七条（节选）　华侨团体的负责人经县级以上人民代表大会常务委员会决定，可以列席本级人民代表大会会议。
许可条件与完整事项
-/
def check_bd37acf5fbc1_7 : Rule := ⟨.may, some "华侨团体的负责人经县级以上人民代表大会常务委员会决定", none, .none, "列席本级人民代表大会会议"⟩
theorem rule_bd37acf5fbc1_7 (e : Evidence) :
    review check_bd37acf5fbc1_7 e = .allowed ↔ established check_bd37acf5fbc1_7 e :=
  established_iff check_bd37acf5fbc1_7 e
example : tests check_bd37acf5fbc1_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十四条（节选）　华侨学生可以按照国家规定报名参加联合招收华侨、香港特别行政区和澳门特别行政区以及台湾地区学生的招生考试。
许可条件与完整事项
-/
def check_bd37acf5fbc1_14 : Rule := ⟨.may, none, some "华侨学生", .none, "按照国家规定报名参加联合招收华侨、香港特别行政区和澳门特别行政区以及台湾地区学生的招生考试"⟩
theorem rule_bd37acf5fbc1_14 (e : Evidence) :
    review check_bd37acf5fbc1_14 e = .allowed ↔ established check_bd37acf5fbc1_14 e :=
  established_iff check_bd37acf5fbc1_14 e
example : tests check_bd37acf5fbc1_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十条（节选）　选民居住比较集中的，可以召开选举大会，进行选举。
许可条件与完整事项
-/
def check_1e09e07284c3_40 : Rule := ⟨.may, some "选民居住比较集中的", none, .none, "召开选举大会，进行选举"⟩
theorem rule_1e09e07284c3_40 (e : Evidence) :
    review check_1e09e07284c3_40 e = .allowed ↔ established check_1e09e07284c3_40 e :=
  established_iff check_1e09e07284c3_40 e
example : tests check_1e09e07284c3_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十六条（节选）　台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工可以根据社会保险、住房公积金管理的有关规定参加社会保险和缴存、提取、使用住房公积金，并与所在地居民享有同等权利。
许可条件与完整事项
-/
def check_78a160f67446_26 : Rule := ⟨.may, none, some "台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工", .none, "根据社会保险、住房公积金管理的有关规定参加社会保险和缴存、提取、使用住房公积金，并与所在地居民享有同等权利"⟩
theorem rule_78a160f67446_26 (e : Evidence) :
    review check_78a160f67446_26 e = .allowed ↔ established check_78a160f67446_26 e :=
  established_iff check_78a160f67446_26 e
example : tests check_78a160f67446_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第二十四条（节选）　根据国有林场的立地条件类型、林种及经济条件，可以将林场划分为生态公益、商品经营和混合经营三种类型，实行分类管理。
许可条件与完整事项
-/
def check_da28f18c756f_24 : Rule := ⟨.may, some "根据国有林场的立地条件类型、林种及经济条件", none, .none, "将林场划分为生态公益、商品经营和混合经营三种类型，实行分类管理"⟩
theorem rule_da28f18c756f_24 (e : Evidence) :
    review check_da28f18c756f_24 e = .allowed ↔ established check_da28f18c756f_24 e :=
  established_iff check_da28f18c756f_24 e
example : tests check_da28f18c756f_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第二十五条（节选）　对适宜整体开发的土地整治项目,经依法流转后，可以由社会组织投资经营。
许可条件与完整事项
-/
def check_e93f5c3223c4_25 : Rule := ⟨.may, some "对适宜整体开发的土地整治项目,经依法流转后", none, .none, "由社会组织投资经营"⟩
theorem rule_e93f5c3223c4_25 (e : Evidence) :
    review check_e93f5c3223c4_25 e = .allowed ↔ established check_e93f5c3223c4_25 e :=
  established_iff check_e93f5c3223c4_25 e
example : tests check_e93f5c3223c4_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第十二条（节选）　省人民政府可以根据本省经济技术发展水平、土壤环境质量安全的需要，制定土壤污染风险管控标准，逐步完善土壤污染状况监测、土壤环境质量状况调查、土壤污染防治和修复等技术规范。
许可条件与依据
-/
def check_3bab600ae07f_12 : Rule := ⟨.may, none, some "省人民政府", .basis "根据本省经济技术发展水平、土壤环境质量安全的需要", "制定土壤污染风险管控标准，逐步完善土壤污染状况监测、土壤环境质量状况调查、土壤污染防治和修复等技术规范"⟩
theorem rule_3bab600ae07f_12 (e : Evidence) :
    review check_3bab600ae07f_12 e = .allowed ↔ established check_3bab600ae07f_12 e :=
  established_iff check_3bab600ae07f_12 e
example : tests check_3bab600ae07f_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第十四条（节选）　设区的市级以上人民政府可以在土壤污染状况普查基础上组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物和对环境以及农产品质量的影响。
许可条件与完整事项
-/
def check_3bab600ae07f_14 : Rule := ⟨.may, none, some "设区的市级以上人民政府", .none, "在土壤污染状况普查基础上组织开展土壤污染状况详查，查明土壤污染区域、地块分布、面积、主要污染物和对环境以及农产品质量的影响"⟩
theorem rule_3bab600ae07f_14 (e : Evidence) :
    review check_3bab600ae07f_14 e = .allowed ↔ established check_3bab600ae07f_14 e :=
  established_iff check_3bab600ae07f_14 e
example : tests check_3bab600ae07f_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第二十一条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_0a3ad8d73c99_21 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_0a3ad8d73c99_21 (e : Evidence) :
    review check_0a3ad8d73c99_21 e = .allowed ↔ established check_0a3ad8d73c99_21 e :=
  established_iff check_0a3ad8d73c99_21 e
example : tests check_0a3ad8d73c99_21 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十七条（节选）　有关的专门委员会审议地方性法规案时，可以邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_0a3ad8d73c99_37 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请法制委员会和其他有关的专门委员会的成员列席会议，发表意见"⟩
theorem rule_0a3ad8d73c99_37 (e : Evidence) :
    review check_0a3ad8d73c99_37 e = .allowed ↔ established check_0a3ad8d73c99_37 e :=
  established_iff check_0a3ad8d73c99_37 e
example : tests check_0a3ad8d73c99_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第六十八条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会可以向省人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_0a3ad8d73c99_68 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市的人民代表大会常务委员会", .none, "向省人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_0a3ad8d73c99_68 (e : Evidence) :
    review check_0a3ad8d73c99_68 e = .allowed ↔ established check_0a3ad8d73c99_68 e :=
  established_iff check_0a3ad8d73c99_68 e
example : tests check_0a3ad8d73c99_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第九条（节选）　省城乡规划主管部门可以依据省域城镇体系规划，按照区域统筹协调发展的需要，组织编制区域性城镇体系规划，报省人民政府审批。
许可条件与依据
-/
def check_7633544400d9_9 : Rule := ⟨.may, none, some "省城乡规划主管部门", .basis "依据省域城镇体系规划", "按照区域统筹协调发展的需要，组织编制区域性城镇体系规划，报省人民政府审批"⟩
theorem rule_7633544400d9_9 (e : Evidence) :
    review check_7633544400d9_9 e = .allowed ↔ established check_7633544400d9_9 e :=
  established_iff check_7633544400d9_9 e
example : tests check_7633544400d9_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十一条（节选）　用人单位侵害妇女劳动和社会保障权益的，县级以上人民政府人力资源社会保障部门可以联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正。
许可条件与完整事项
-/
def check_4a21d4f72ac0_61 : Rule := ⟨.may, some "用人单位侵害妇女劳动和社会保障权益的", some "县级以上人民政府人力资源社会保障部门", .none, "联合工会、妇女联合会约谈用人单位，依法进行监督并要求其限期纠正"⟩
theorem rule_4a21d4f72ac0_61 (e : Evidence) :
    review check_4a21d4f72ac0_61 e = .allowed ↔ established check_4a21d4f72ac0_61 e :=
  established_iff check_4a21d4f72ac0_61 e
example : tests check_4a21d4f72ac0_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第五十三条（节选）　主任会议可以围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见。
许可条件与完整事项
-/
def check_23bea56af515_53 : Rule := ⟨.may, none, some "主任会议", .none, "围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见"⟩
theorem rule_23bea56af515_53 (e : Evidence) :
    review check_23bea56af515_53 e = .allowed ↔ established check_23bea56af515_53 e :=
  established_iff check_23bea56af515_53 e
example : tests check_23bea56af515_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第二十九条（节选）　居民会议可以将其讨论决定的事项授权居民代表会议讨论决定。
许可条件与完整事项
-/
def check_4af06e34dada_29 : Rule := ⟨.may, none, some "居民会议", .none, "将其讨论决定的事项授权居民代表会议讨论决定"⟩
theorem rule_4af06e34dada_29 (e : Evidence) :
    review check_4af06e34dada_29 e = .allowed ↔ established check_4af06e34dada_29 e :=
  established_iff check_4af06e34dada_29 e
example : tests check_4af06e34dada_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十二条（节选）　工会可以通过建设服务站点、购买社会服务、开展志愿活动等为职工提供普惠性服务。
许可条件与完整事项
-/
def check_b99f33e7e036_32 : Rule := ⟨.may, none, some "工会", .none, "通过建设服务站点、购买社会服务、开展志愿活动等为职工提供普惠性服务"⟩
theorem rule_b99f33e7e036_32 (e : Evidence) :
    review check_b99f33e7e036_32 e = .allowed ↔ established check_b99f33e7e036_32 e :=
  established_iff check_b99f33e7e036_32 e
example : tests check_b99f33e7e036_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第三十五条（节选）　拒不执行支付令的，工会可以依法申请人民法院强制执行。
许可条件与完整事项
-/
def check_b99f33e7e036_35 : Rule := ⟨.may, some "拒不执行支付令的", some "工会", .none, "依法申请人民法院强制执行"⟩
theorem rule_b99f33e7e036_35 (e : Evidence) :
    review check_b99f33e7e036_35 e = .allowed ↔ established check_b99f33e7e036_35 e :=
  established_iff check_b99f33e7e036_35 e
example : tests check_b99f33e7e036_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五十条（节选）　村集体经济困难的，可以由政府财政给予适当补助。
许可条件与完整事项
-/
def check_6b19ac689f38_50 : Rule := ⟨.may, some "村集体经济困难的", none, .none, "由政府财政给予适当补助"⟩
theorem rule_6b19ac689f38_50 (e : Evidence) :
    review check_6b19ac689f38_50 e = .allowed ↔ established check_6b19ac689f38_50 e :=
  established_iff check_6b19ac689f38_50 e
example : tests check_6b19ac689f38_50 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第十七条（节选）　审计机关进行审计监督时，可以依法检查被审计单位相关信息系统的安全性和有效性，确保审计所需数据的可靠性和可用性。
许可条件与完整事项
-/
def check_a35c85e95ada_17 : Rule := ⟨.may, some "审计机关进行审计监督时", none, .none, "依法检查被审计单位相关信息系统的安全性和有效性，确保审计所需数据的可靠性和可用性"⟩
theorem rule_a35c85e95ada_17 (e : Evidence) :
    review check_a35c85e95ada_17 e = .allowed ↔ established check_a35c85e95ada_17 e :=
  established_iff check_a35c85e95ada_17 e
example : tests check_a35c85e95ada_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第十八条（节选）　审计机关可以对国家重大经济政策措施的执行情况、政府投资和以政府投资为主的重点建设项目、重要资源开发与环境保护事项、重大突发性公共事项、社会关注度高的专项资金等，进行跟踪审计。
许可条件与完整事项
-/
def check_a35c85e95ada_18 : Rule := ⟨.may, none, some "审计机关", .none, "对国家重大经济政策措施的执行情况、政府投资和以政府投资为主的重点建设项目、重要资源开发与环境保护事项、重大突发性公共事项、社会关注度高的专项资金等，进行跟踪审计"⟩
theorem rule_a35c85e95ada_18 (e : Evidence) :
    review check_a35c85e95ada_18 e = .allowed ↔ established check_a35c85e95ada_18 e :=
  established_iff check_a35c85e95ada_18 e
example : tests check_a35c85e95ada_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57059f4bee
原文节选
第十九条（节选）　审计机关可以对与国家财政收支有关的特定事项，向有关部门、单位进行专项审计调查，并向本级人民政府和上一级审计机关报告审计调查结果。
许可条件与完整事项
-/
def check_a35c85e95ada_19 : Rule := ⟨.may, none, some "审计机关", .none, "对与国家财政收支有关的特定事项，向有关部门、单位进行专项审计调查，并向本级人民政府和上一级审计机关报告审计调查结果"⟩
theorem rule_a35c85e95ada_19 (e : Evidence) :
    review check_a35c85e95ada_19 e = .allowed ↔ established check_a35c85e95ada_19 e :=
  established_iff check_a35c85e95ada_19 e
example : tests check_a35c85e95ada_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第十一条（节选）　地方总工会、地方产业工会、基层工会可以聘请相关专家学者担任特邀工会劳动法律监督员。
许可条件与完整事项
-/
def check_6d6846166020_11 : Rule := ⟨.may, none, some "地方总工会、地方产业工会、基层工会", .none, "聘请相关专家学者担任特邀工会劳动法律监督员"⟩
theorem rule_6d6846166020_11 (e : Evidence) :
    review check_6d6846166020_11 e = .allowed ↔ established check_6d6846166020_11 e :=
  established_iff check_6d6846166020_11 e
example : tests check_6d6846166020_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第十四条（节选）　工会劳动法律监督委员会可以通过实地检查、网络巡查、风险评估等方式开展劳动用工法治体检活动，排查劳动关系风险隐患；
许可条件与完整事项
-/
def check_6d6846166020_14 : Rule := ⟨.may, none, some "工会劳动法律监督委员会", .none, "通过实地检查、网络巡查、风险评估等方式开展劳动用工法治体检活动，排查劳动关系风险隐患"⟩
theorem rule_6d6846166020_14 (e : Evidence) :
    review check_6d6846166020_14 e = .allowed ↔ established check_6d6846166020_14 e :=
  established_iff check_6d6846166020_14 e
example : tests check_6d6846166020_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十条（节选）　地方总工会可以通过设立法律顾问、聘请律师、购买服务等方式为工会劳动法律监督委员会履行职责提供法律服务。
许可条件与完整事项
-/
def check_6d6846166020_20 : Rule := ⟨.may, none, some "地方总工会", .none, "通过设立法律顾问、聘请律师、购买服务等方式为工会劳动法律监督委员会履行职责提供法律服务"⟩
theorem rule_6d6846166020_20 (e : Evidence) :
    review check_6d6846166020_20 e = .allowed ↔ established check_6d6846166020_20 e :=
  established_iff check_6d6846166020_20 e
example : tests check_6d6846166020_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第十三条（节选）　根据需要，教育督导机构可以与有关部门联合进行教育督导。
许可条件与完整事项
-/
def check_f565d27448f3_13 : Rule := ⟨.may, some "根据需要", some "教育督导机构", .none, "与有关部门联合进行教育督导"⟩
theorem rule_f565d27448f3_13 (e : Evidence) :
    review check_f565d27448f3_13 e = .allowed ↔ established check_f565d27448f3_13 e :=
  established_iff check_f565d27448f3_13 e
example : tests check_f565d27448f3_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十六条（节选）　省人民政府文物行政部门可以会同自然资源部门根据保护文物的实际需要，在全国重点文物保护单位和省级文物保护单位的周围划出一定的建设控制地带，经省人民政府批准后公布。
许可条件与完整事项
-/
def check_bf4fbe9dcf81_16 : Rule := ⟨.may, none, some "省人民政府文物行政部门", .none, "会同自然资源部门根据保护文物的实际需要，在全国重点文物保护单位和省级文物保护单位的周围划出一定的建设控制地带，经省人民政府批准后公布"⟩
theorem rule_bf4fbe9dcf81_16 (e : Evidence) :
    review check_bf4fbe9dcf81_16 e = .allowed ↔ established check_bf4fbe9dcf81_16 e :=
  established_iff check_bf4fbe9dcf81_16 e
example : tests check_bf4fbe9dcf81_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第五十条（节选）　县级以上人民政府可以依托当地的历史建筑、红色资源、行业遗产、文化景观等资源，设立主体多元、类型丰富、特色鲜明的博物馆。
许可条件与完整事项
-/
def check_bf4fbe9dcf81_50 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "依托当地的历史建筑、红色资源、行业遗产、文化景观等资源，设立主体多元、类型丰富、特色鲜明的博物馆"⟩
theorem rule_bf4fbe9dcf81_50 (e : Evidence) :
    review check_bf4fbe9dcf81_50 e = .allowed ↔ established check_bf4fbe9dcf81_50 e :=
  established_iff check_bf4fbe9dcf81_50 e
example : tests check_bf4fbe9dcf81_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第五十七条（节选）　县级以上人民政府可以通过设置文物保护公益性岗位、政府购买服务等方式，开展文物保护相关工作。
许可条件与方式
-/
def check_bf4fbe9dcf81_57 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过设置文物保护公益性岗位、政府购买服务等方式", "开展文物保护相关工作"⟩
theorem rule_bf4fbe9dcf81_57 (e : Evidence) :
    review check_bf4fbe9dcf81_57 e = .allowed ↔ established check_bf4fbe9dcf81_57 e :=
  established_iff check_bf4fbe9dcf81_57 e
example : tests check_bf4fbe9dcf81_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第十四条（节选）　县级以上人民政府可以根据旅游发展规划，依法引导建设旅游度假区和旅游产业园区，引导旅游业集聚发展。
许可条件与依据
-/
def check_09bd5585ebde_14 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据旅游发展规划", "依法引导建设旅游度假区和旅游产业园区，引导旅游业集聚发展"⟩
theorem rule_09bd5585ebde_14 (e : Evidence) :
    review check_09bd5585ebde_14 e = .allowed ↔ established check_09bd5585ebde_14 e :=
  established_iff check_09bd5585ebde_14 e
example : tests check_09bd5585ebde_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第二十八条（节选）　沿海设区的市、县（市、区）人民政府可以发挥滨海优势，加大海洋旅游基础设施投入，推进海洋旅游航线建设和产品开发，发展海洋旅游。
许可条件与完整事项
-/
def check_09bd5585ebde_28 : Rule := ⟨.may, none, some "沿海设区的市、县（市、区）人民政府", .none, "发挥滨海优势，加大海洋旅游基础设施投入，推进海洋旅游航线建设和产品开发，发展海洋旅游"⟩
theorem rule_09bd5585ebde_28 (e : Evidence) :
    review check_09bd5585ebde_28 e = .allowed ↔ established check_09bd5585ebde_28 e :=
  established_iff check_09bd5585ebde_28 e
example : tests check_09bd5585ebde_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第三十六条（节选）　旅游主管部门可以通过政府购买服务等方式，鼓励、引导社会资本和社会力量参与旅游公共服务。
许可条件与方式
-/
def check_09bd5585ebde_36 : Rule := ⟨.may, none, some "旅游主管部门", .method "通过政府购买服务等方式", "鼓励、引导社会资本和社会力量参与旅游公共服务"⟩
theorem rule_09bd5585ebde_36 (e : Evidence) :
    review check_09bd5585ebde_36 e = .allowed ↔ established check_09bd5585ebde_36 e :=
  established_iff check_09bd5585ebde_36 e
example : tests check_09bd5585ebde_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第七十条（节选）　民政部门对收养申请人进行综合评估后，可以依法将长期监护的未成年人交由符合条件的申请人收养，并加强收养后续跟踪评估，动态掌握被收养人成长状况。
许可条件与完整事项
-/
def check_bb709dcc5de3_70 : Rule := ⟨.may, some "民政部门对收养申请人进行综合评估后", none, .none, "依法将长期监护的未成年人交由符合条件的申请人收养，并加强收养后续跟踪评估，动态掌握被收养人成长状况"⟩
theorem rule_bb709dcc5de3_70 (e : Evidence) :
    review check_bb709dcc5de3_70 e = .allowed ↔ established check_bb709dcc5de3_70 e :=
  established_iff check_bb709dcc5de3_70 e
example : tests check_bb709dcc5de3_70 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第六条（节选）　省人民政府可以根据机动车排气污染防治需要，依据国家有关规定，决定对本省新购机动车执行严于国家规定的现阶段机动车排气污染物排放标准；
许可条件与依据
-/
def check_8020718a9deb_6 : Rule := ⟨.may, none, some "省人民政府", .basis "根据机动车排气污染防治需要", "依据国家有关规定，决定对本省新购机动车执行严于国家规定的现阶段机动车排气污染物排放标准"⟩
theorem rule_8020718a9deb_6 (e : Evidence) :
    review check_8020718a9deb_6 e = .allowed ↔ established check_8020718a9deb_6 e :=
  established_iff check_8020718a9deb_6 e
example : tests check_8020718a9deb_6 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第四条（节选）　省、设区的市人民政府可以根据工作需要建立标准化协调机制，统筹协调标准化工作重大事项，研究解决标准制定、实施过程中的突出问题。
许可条件与完整事项
-/
def check_9a2c971c9263_4 : Rule := ⟨.may, none, some "省、设区的市人民政府", .none, "根据工作需要建立标准化协调机制，统筹协调标准化工作重大事项，研究解决标准制定、实施过程中的突出问题"⟩
theorem rule_9a2c971c9263_4 (e : Evidence) :
    review check_9a2c971c9263_4 e = .allowed ↔ established check_9a2c971c9263_4 e :=
  established_iff check_9a2c971c9263_4 e
example : tests check_9a2c971c9263_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第十七条（节选）　民族乡和少数民族人口较多的乡镇人民政府、街道办事处可以根据工作需要，适当配备少数民族工作人员。
许可条件与依据
-/
def check_a9a5c0a9a0a5_17 : Rule := ⟨.may, none, some "民族乡和少数民族人口较多的乡镇人民政府、街道办事处", .basis "根据工作需要", "适当配备少数民族工作人员"⟩
theorem rule_a9a5c0a9a0a5_17 (e : Evidence) :
    review check_a9a5c0a9a0a5_17 e = .allowed ↔ established check_a9a5c0a9a0a5_17 e :=
  established_iff check_a9a5c0a9a0a5_17 e
example : tests check_a9a5c0a9a0a5_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第三十六条（节选）　设区的市人民政府可以根据本地实际，对报考高中阶段学校的少数民族考生适当放宽录取标准和条件。
许可条件与依据
-/
def check_a9a5c0a9a0a5_36 : Rule := ⟨.may, none, some "设区的市人民政府", .basis "根据本地实际", "对报考高中阶段学校的少数民族考生适当放宽录取标准和条件"⟩
theorem rule_a9a5c0a9a0a5_36 (e : Evidence) :
    review check_a9a5c0a9a0a5_36 e = .allowed ↔ established check_a9a5c0a9a0a5_36 e :=
  established_iff check_a9a5c0a9a0a5_36 e
example : tests check_a9a5c0a9a0a5_36 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第十四条（节选）　省人民政府可以根据水生态环境质量改善目标需要，扩大水污染物排放标准中特别排放限值的实施范围。
许可条件与依据
-/
def check_8979e7549857_14 : Rule := ⟨.may, none, some "省人民政府", .basis "根据水生态环境质量改善目标需要", "扩大水污染物排放标准中特别排放限值的实施范围"⟩
theorem rule_8979e7549857_14 (e : Evidence) :
    review check_8979e7549857_14 e = .allowed ↔ established check_8979e7549857_14 e :=
  established_iff check_8979e7549857_14 e
example : tests check_8979e7549857_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第二十五条（节选）　县级以上人民政府以及有关部门可以通过招标、委托等方式，引导各类市场主体开展水污染治理和水环境修复、水污染防治设施建设与运营、水污染防治技术评估等服务业务，以市场化方式推进水污染防治。
许可条件与方式
-/
def check_8979e7549857_25 : Rule := ⟨.may, none, some "县级以上人民政府以及有关部门", .method "通过招标、委托等方式", "引导各类市场主体开展水污染治理和水环境修复、水污染防治设施建设与运营、水污染防治技术评估等服务业务，以市场化方式推进水污染防治"⟩
theorem rule_8979e7549857_25 (e : Evidence) :
    review check_8979e7549857_25 e = .allowed ↔ established check_8979e7549857_25 e :=
  established_iff check_8979e7549857_25 e
example : tests check_8979e7549857_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第二十六条（节选）　各级人民政府和有关部门可以通过政府购买服务的方式，委托社会力量承担法治宣传教育相关工作。
许可条件与方式
-/
def check_4a81bc7ce7e2_26 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .method "通过政府购买服务的方式", "委托社会力量承担法治宣传教育相关工作"⟩
theorem rule_4a81bc7ce7e2_26 (e : Evidence) :
    review check_4a81bc7ce7e2_26 e = .allowed ↔ established check_4a81bc7ce7e2_26 e :=
  established_iff check_4a81bc7ce7e2_26 e
example : tests check_4a81bc7ce7e2_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第十三条（节选）　海上搜救中心根据工作需要，可以对海上搜寻救助应急预案进行修订，按照原审批程序报经批准。
许可条件与完整事项
-/
def check_b778c354ebb3_13 : Rule := ⟨.may, some "海上搜救中心根据工作需要", none, .none, "对海上搜寻救助应急预案进行修订，按照原审批程序报经批准"⟩
theorem rule_b778c354ebb3_13 (e : Evidence) :
    review check_b778c354ebb3_13 e = .allowed ↔ established check_b778c354ebb3_13 e :=
  established_iff check_b778c354ebb3_13 e
example : tests check_b778c354ebb3_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第十三条（节选）　县级以上人民政府林业主管部门可以根据实际需要，会同有关部门编制本行政区域内的湿地保护规划。
许可条件与依据
-/
def check_e416b85a7b66_13 : Rule := ⟨.may, none, some "县级以上人民政府林业主管部门", .basis "根据实际需要", "会同有关部门编制本行政区域内的湿地保护规划"⟩
theorem rule_e416b85a7b66_13 (e : Evidence) :
    review check_e416b85a7b66_13 e = .allowed ↔ established check_e416b85a7b66_13 e :=
  established_iff check_e416b85a7b66_13 e
example : tests check_e416b85a7b66_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十五条（节选）　物业行业自律组织可以依照国家和省有关规定，制定物业服务规范和等级标准，建立和完善物业服务人以及物业服务从业人员的自律制度，配合物业主管部门建立健全信用档案。
许可条件与依据
-/
def check_4a45af942e52_55 : Rule := ⟨.may, none, some "物业行业自律组织", .basis "依照国家和省有关规定", "制定物业服务规范和等级标准，建立和完善物业服务人以及物业服务从业人员的自律制度，配合物业主管部门建立健全信用档案"⟩
theorem rule_4a45af942e52_55 (e : Evidence) :
    review check_4a45af942e52_55 e = .allowed ↔ established check_4a45af942e52_55 e :=
  established_iff check_4a45af942e52_55 e
example : tests check_4a45af942e52_55 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第八十条（节选）　物业服务人可以根据物业服务合同约定，代业主归集专项维修资金。
许可条件与完整事项
-/
def check_4a45af942e52_80 : Rule := ⟨.may, none, some "物业服务人", .none, "根据物业服务合同约定，代业主归集专项维修资金"⟩
theorem rule_4a45af942e52_80 (e : Evidence) :
    review check_4a45af942e52_80 e = .allowed ↔ established check_4a45af942e52_80 e :=
  established_iff check_4a45af942e52_80 e
example : tests check_4a45af942e52_80 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十四条（节选）　学校家长委员会可以根据该校特殊需要儿童、青少年的情况，对关系特殊需要儿童、青少年切身利益的事项提出意见和建议，并对学校保育、教育等工作进行监督。
许可条件与依据
-/
def check_8055cd1bac91_44 : Rule := ⟨.may, none, some "学校家长委员会", .basis "根据该校特殊需要儿童、青少年的情况", "对关系特殊需要儿童、青少年切身利益的事项提出意见和建议，并对学校保育、教育等工作进行监督"⟩
theorem rule_8055cd1bac91_44 (e : Evidence) :
    review check_8055cd1bac91_44 e = .allowed ↔ established check_8055cd1bac91_44 e :=
  established_iff check_8055cd1bac91_44 e
example : tests check_8055cd1bac91_44 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十条（节选）　设区的市、县（市、区）人民政府可以结合当地实际，实行垃圾分类投放责任区制度，明确相关责任人及其职责。
许可条件与依据
-/
def check_199caf521fb5_20 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .basis "结合当地实际", "实行垃圾分类投放责任区制度，明确相关责任人及其职责"⟩
theorem rule_199caf521fb5_20 (e : Evidence) :
    review check_199caf521fb5_20 e = .allowed ↔ established check_199caf521fb5_20 e :=
  established_iff check_199caf521fb5_20 e
example : tests check_199caf521fb5_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十九条（节选）　生活垃圾主管部门、乡镇人民政府、街道办事处可以通过购买服务等方式，引入社会力量参与生活垃圾分类活动。
许可条件与方式
-/
def check_199caf521fb5_39 : Rule := ⟨.may, none, some "生活垃圾主管部门、乡镇人民政府、街道办事处", .method "通过购买服务等方式", "引入社会力量参与生活垃圾分类活动"⟩
theorem rule_199caf521fb5_39 (e : Evidence) :
    review check_199caf521fb5_39 e = .allowed ↔ established check_199caf521fb5_39 e :=
  established_iff check_199caf521fb5_39 e
example : tests check_199caf521fb5_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第三十七条（节选）　各级人民政府和司法行政等部门可以通过政府购买服务等方式，组织社会力量开展调查了解、实地查访、心理矫治、社会关系修复等社区矫正相关活动。
许可条件与方式
-/
def check_510e976a94a3_37 : Rule := ⟨.may, none, some "各级人民政府和司法行政等部门", .method "通过政府购买服务等方式", "组织社会力量开展调查了解、实地查访、心理矫治、社会关系修复等社区矫正相关活动"⟩
theorem rule_510e976a94a3_37 (e : Evidence) :
    review check_510e976a94a3_37 e = .allowed ↔ established check_510e976a94a3_37 e :=
  established_iff check_510e976a94a3_37 e
example : tests check_510e976a94a3_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第五十条（节选）　各级人民政府和有关部门可以通过政府购买服务的方式，委托社会组织和社会工作者提供禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。
许可条件与方式
-/
def check_6858842852fa_50 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .method "通过政府购买服务的方式", "委托社会组织和社会工作者提供禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务"⟩
theorem rule_6858842852fa_50 (e : Evidence) :
    review check_6858842852fa_50 e = .allowed ↔ established check_6858842852fa_50 e :=
  established_iff check_6858842852fa_50 e
example : tests check_6858842852fa_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第三十一条（节选）　科学技术研究开发机构、高等学校以及其他事业单位和社会组织可以根据工作需要按照规定设置创新型岗位，采取直接考察的方式引进高层次急需紧缺科学技术人才；
许可条件与完整事项
-/
def check_4b91f803c4ce_31 : Rule := ⟨.may, none, some "科学技术研究开发机构、高等学校以及其他事业单位和社会组织", .none, "根据工作需要按照规定设置创新型岗位，采取直接考察的方式引进高层次急需紧缺科学技术人才"⟩
theorem rule_4b91f803c4ce_31 (e : Evidence) :
    review check_4b91f803c4ce_31 e = .allowed ↔ established check_4b91f803c4ce_31 e :=
  established_iff check_4b91f803c4ce_31 e
example : tests check_4b91f803c4ce_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第五十条（节选）　县级以上人民政府可以根据当地经济社会发展需要，遵循科学研究、技术创新和成果转化规律，设立本级科学技术计划，重点支持基础研究、社会公益性技术研究、产业共性技术研究开发和转化应用等公共科学技术活动。
许可条件与依据
-/
def check_4b91f803c4ce_50 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据当地经济社会发展需要", "遵循科学研究、技术创新和成果转化规律，设立本级科学技术计划，重点支持基础研究、社会公益性技术研究、产业共性技术研究开发和转化应用等公共科学技术活动"⟩
theorem rule_4b91f803c4ce_50 (e : Evidence) :
    review check_4b91f803c4ce_50 e = .allowed ↔ established check_4b91f803c4ce_50 e :=
  established_iff check_4b91f803c4ce_50 e
example : tests check_4b91f803c4ce_50 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第三十三条（节选）　病情稳定的人员经功能评估合格并且具有就业能力的，社区康复机构可以推荐其就业，并协助做好辅导工作。
许可条件与完整事项
-/
def check_2ea357cf28ea_33 : Rule := ⟨.may, some "病情稳定的人员经功能评估合格并且具有就业能力的", some "社区康复机构", .none, "推荐其就业，并协助做好辅导工作"⟩
theorem rule_2ea357cf28ea_33 (e : Evidence) :
    review check_2ea357cf28ea_33 e = .allowed ↔ established check_2ea357cf28ea_33 e :=
  established_iff check_2ea357cf28ea_33 e
example : tests check_2ea357cf28ea_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十一条（节选）　因自然灾害、突发事件等原因影响正常供水的，县级以上人民政府可以采取限制用水措施，临时压减用水计划，优先保障居民生活用水。
许可条件与方式
-/
def check_227739402b9a_11 : Rule := ⟨.may, some "因自然灾害、突发事件等原因影响正常供水的", some "县级以上人民政府", .method "采取限制用水措施", "临时压减用水计划，优先保障居民生活用水"⟩
theorem rule_227739402b9a_11 (e : Evidence) :
    review check_227739402b9a_11 e = .allowed ↔ established check_227739402b9a_11 e :=
  established_iff check_227739402b9a_11 e
example : tests check_227739402b9a_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第四十二条（节选）　省人民政府发布临震预报的同时，可以宣布地震危险区域进入临震应急期。
许可条件与完整事项
-/
def check_b9015641e74c_42 : Rule := ⟨.may, some "省人民政府发布临震预报的同时", none, .none, "宣布地震危险区域进入临震应急期"⟩
theorem rule_b9015641e74c_42 (e : Evidence) :
    review check_b9015641e74c_42 e = .allowed ↔ established check_b9015641e74c_42 e :=
  established_iff check_b9015641e74c_42 e
example : tests check_b9015641e74c_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第六条（节选）　按程序报经省级公务员主管部门批准，可以对专业性较强的职位和辅助性职位实行聘任制。
许可条件与完整事项
-/
def check_39e54b726faf_6 : Rule := ⟨.may, some "按程序报经省级公务员主管部门批准", none, .none, "对专业性较强的职位和辅助性职位实行聘任制"⟩
theorem rule_39e54b726faf_6 (e : Evidence) :
    review check_39e54b726faf_6 e = .allowed ↔ established check_39e54b726faf_6 e :=
  established_iff check_39e54b726faf_6 e
example : tests check_39e54b726faf_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第九条（节选）　保税港区管委会可以根据经批准的保税港区总体规划，编制控制性详细规划，按法定程序报经批准后组织实施。
许可条件与依据
-/
def check_39e54b726faf_9 : Rule := ⟨.may, none, some "保税港区管委会", .basis "根据经批准的保税港区总体规划", "编制控制性详细规划，按法定程序报经批准后组织实施"⟩
theorem rule_39e54b726faf_9 (e : Evidence) :
    review check_39e54b726faf_9 e = .allowed ↔ established check_39e54b726faf_9 e :=
  established_iff check_39e54b726faf_9 e
example : tests check_39e54b726faf_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第二十九条（节选）　金融、保险机构经批准，可以在保税港区设立营业机构，从事金融、保险业务。
许可条件与完整事项
-/
def check_39e54b726faf_29 : Rule := ⟨.may, some "金融、保险机构经批准", none, .none, "在保税港区设立营业机构，从事金融、保险业务"⟩
theorem rule_39e54b726faf_29 (e : Evidence) :
    review check_39e54b726faf_29 e = .allowed ↔ established check_39e54b726faf_29 e :=
  established_iff check_39e54b726faf_29 e
example : tests check_39e54b726faf_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第三十一条（节选）　居民委员会、村民委员会可以组织社会组织、志愿者等社会力量，对有不良行为的未成年人进行教育帮扶。
许可条件与完整事项
-/
def check_0384efc776c0_31 : Rule := ⟨.may, none, some "居民委员会、村民委员会", .none, "组织社会组织、志愿者等社会力量，对有不良行为的未成年人进行教育帮扶"⟩
theorem rule_0384efc776c0_31 (e : Evidence) :
    review check_0384efc776c0_31 e = .allowed ↔ established check_0384efc776c0_31 e :=
  established_iff check_0384efc776c0_31 e
example : tests check_0384efc776c0_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十一条（节选）　设区的市、县（市、区）人民政府可以通过资金资助、场地租金优惠、就业服务等措施，鼓励和支持食品小作坊、小餐饮和食品摊点改进生产经营条件和工艺技术，创建品牌。
许可条件与方式
-/
def check_9ca261700e48_31 : Rule := ⟨.may, none, some "设区的市、县（市、区）人民政府", .method "通过资金资助、场地租金优惠、就业服务等措施", "鼓励和支持食品小作坊、小餐饮和食品摊点改进生产经营条件和工艺技术，创建品牌"⟩
theorem rule_9ca261700e48_31 (e : Evidence) :
    review check_9ca261700e48_31 e = .allowed ↔ established check_9ca261700e48_31 e :=
  established_iff check_9ca261700e48_31 e
example : tests check_9ca261700e48_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四十一条（节选）　风险投资机构可以依法通过企业购并、股权转让、股票上市等方式收回投资，获得收益。
许可条件与完整事项
-/
def check_320154dd1bad_41 : Rule := ⟨.may, none, some "风险投资机构", .none, "依法通过企业购并、股权转让、股票上市等方式收回投资，获得收益"⟩
theorem rule_320154dd1bad_41 (e : Evidence) :
    review check_320154dd1bad_41 e = .allowed ↔ established check_320154dd1bad_41 e :=
  established_iff check_320154dd1bad_41 e
example : tests check_320154dd1bad_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
