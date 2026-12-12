import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十条（节选）　省、片区所在地设区的市人民政府应当制定政策，
同一记录办理事项核对
-/
def check_908c937e56f6_30 : Rule :=
  ⟨"省、片区所在地设区的市人民政府应当", false, .actMake, "政策"⟩
theorem rule_908c937e56f6_30 (e : Evidence) :
    review check_908c937e56f6_30 e = .matched ↔ backed check_908c937e56f6_30 e :=
  matched_iff check_908c937e56f6_30 e
example : tests check_908c937e56f6_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第二十七条（节选）　教师应当遵守职业道德规范，
同一记录办理事项核对
-/
def check_741d521c1464_27 : Rule :=
  ⟨"教师应当", false, .actObserve, "职业道德规范"⟩
theorem rule_741d521c1464_27 (e : Evidence) :
    review check_741d521c1464_27 e = .matched ↔ backed check_741d521c1464_27 e :=
  matched_iff check_741d521c1464_27 e
example : tests check_741d521c1464_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第三十一条（节选）　教师应当履行教育教学职责，
同一记录办理事项核对
-/
def check_741d521c1464_31 : Rule :=
  ⟨"教师应当", false, .actFulfill, "教育教学职责"⟩
theorem rule_741d521c1464_31 (e : Evidence) :
    review check_741d521c1464_31 e = .matched ↔ backed check_741d521c1464_31 e :=
  matched_iff check_741d521c1464_31 e
example : tests check_741d521c1464_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第三条（节选）　各级人民政府应当采取宣传教育、技术服务、建立健全奖励和社会保障制度等综合措施，
同一记录办理事项核对
-/
def check_d62b7261030a_3 : Rule :=
  ⟨"各级人民政府应当", false, .actTake, "宣传教育、技术服务、建立健全奖励和社会保障制度等综合措施"⟩
theorem rule_d62b7261030a_3 (e : Evidence) :
    review check_d62b7261030a_3 e = .matched ↔ backed check_d62b7261030a_3 e :=
  matched_iff check_d62b7261030a_3 e
example : tests check_d62b7261030a_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第四十三条（节选）　省人民代表大会常务委员会、省人民政府应当建立健全代表建议、批评和意见办理工作考核机制，
同一记录办理事项核对
-/
def check_79caa0aa885c_43 : Rule :=
  ⟨"省人民代表大会常务委员会、省人民政府应当", false, .actBuildAndImprove, "代表建议、批评和意见办理工作考核机制"⟩
theorem rule_79caa0aa885c_43 (e : Evidence) :
    review check_79caa0aa885c_43 e = .matched ↔ backed check_79caa0aa885c_43 e :=
  matched_iff check_79caa0aa885c_43 e
example : tests check_79caa0aa885c_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第八十三条（节选）　各级人民政府应当建立健全涉企政策跟踪落实制度，
同一记录办理事项核对
-/
def check_fd3f4ddfd8a6_83 : Rule :=
  ⟨"各级人民政府应当", false, .actBuildAndImprove, "涉企政策跟踪落实制度"⟩
theorem rule_fd3f4ddfd8a6_83 (e : Evidence) :
    review check_fd3f4ddfd8a6_83 e = .matched ↔ backed check_fd3f4ddfd8a6_83 e :=
  matched_iff check_fd3f4ddfd8a6_83 e
example : tests check_fd3f4ddfd8a6_83 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第九条（节选）　广播、电视、报刊、网络等媒体应当开展公共法律服务公益宣传，
同一记录办理事项核对
-/
def check_27f7e175cdb4_9 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "公共法律服务公益宣传"⟩
theorem rule_27f7e175cdb4_9 (e : Evidence) :
    review check_27f7e175cdb4_9 e = .matched ↔ backed check_27f7e175cdb4_9 e :=
  matched_iff check_27f7e175cdb4_9 e
example : tests check_27f7e175cdb4_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第三条（节选）　解决劳动人事争议案件应当遵循着重调解的原则，
同一记录办理事项核对
-/
def check_ab03911eb670_3 : Rule :=
  ⟨"解决劳动人事争议案件应当", false, .actFollow, "着重调解的原则"⟩
theorem rule_ab03911eb670_3 (e : Evidence) :
    review check_ab03911eb670_3 e = .matched ↔ backed check_ab03911eb670_3 e :=
  matched_iff check_ab03911eb670_3 e
example : tests check_ab03911eb670_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二条（节选）　在本省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当遵循自愿、平等、公平、诚信的原则，
同一记录办理事项核对
-/
def check_72fef06329bb_2 : Rule :=
  ⟨"在本省行政区域内从事商品生产、经营或者提供服务（以下所称商品包括服务）的自然人、法人和非法人组织（以下统称经营者）在生产经营活动中，应当", false, .actFollow, "自愿、平等、公平、诚信的原则"⟩
theorem rule_72fef06329bb_2 (e : Evidence) :
    review check_72fef06329bb_2 e = .matched ↔ backed check_72fef06329bb_2 e :=
  matched_iff check_72fef06329bb_2 e
example : tests check_72fef06329bb_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018267e95c7d5538
原文节选
第二十条（节选）　监督检查部门和有关部门应当建立反不正当竞争协作机制，
同一记录办理事项核对
-/
def check_72fef06329bb_20 : Rule :=
  ⟨"监督检查部门和有关部门应当", false, .actBuild, "反不正当竞争协作机制"⟩
theorem rule_72fef06329bb_20 (e : Evidence) :
    review check_72fef06329bb_20 e = .matched ↔ backed check_72fef06329bb_20 e :=
  matched_iff check_72fef06329bb_20 e
example : tests check_72fef06329bb_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第二十七条（节选）　征收住宅的，房屋征收部门应当支付搬迁费，
同一记录办理事项核对
-/
def check_384a6841e707_27 : Rule :=
  ⟨"征收住宅的，房屋征收部门应当", false, .actRemit, "搬迁费"⟩
theorem rule_384a6841e707_27 (e : Evidence) :
    review check_384a6841e707_27 e = .matched ↔ backed check_384a6841e707_27 e :=
  matched_iff check_384a6841e707_27 e
example : tests check_384a6841e707_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第五十三条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_c36d7bfedabb_53 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_c36d7bfedabb_53 (e : Evidence) :
    review check_c36d7bfedabb_53 e = .matched ↔ backed check_c36d7bfedabb_53 e :=
  matched_iff check_c36d7bfedabb_53 e
example : tests check_c36d7bfedabb_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省城市景观风貌条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c82f9000e5
原文节选
第十二条（节选）　详细规划应当落实总体城市设计和详细城市设计的控制和引导要求。
同一记录办理事项核对
-/
def check_13650b78b3d6_12 : Rule :=
  ⟨"详细规划应当", false, .actImplement, "总体城市设计和详细城市设计的控制和引导要求"⟩
theorem rule_13650b78b3d6_12 (e : Evidence) :
    review check_13650b78b3d6_12 e = .matched ↔ backed check_13650b78b3d6_12 e :=
  matched_iff check_13650b78b3d6_12 e
example : tests check_13650b78b3d6_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第四十九条（节选）　省人民政府根据国土空间规划、区域大气环境质量状况和大气污染传输扩散规律，可以划定本省的大气污染防治重点区域。
同一记录可选事项核对
-/
def check_54f0da2e9810_49 : Rule :=
  ⟨"省人民政府根据国土空间规划、区域大气环境质量状况和大气污染传输扩散规律，可以", true, .actDemarcate, "本省的大气污染防治重点区域"⟩
theorem rule_54f0da2e9810_49 (e : Evidence) :
    review check_54f0da2e9810_49 e = .matched ↔ backed check_54f0da2e9810_49 e :=
  matched_iff check_54f0da2e9810_49 e
example : tests check_54f0da2e9810_49 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第三条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_476f77a6b93b_3 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_476f77a6b93b_3 (e : Evidence) :
    review check_476f77a6b93b_3 e = .matched ↔ backed check_476f77a6b93b_3 e :=
  matched_iff check_476f77a6b93b_3 e
example : tests check_476f77a6b93b_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第四十四条（节选）　县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，可以组织代表开展对建议、批评和意见的办理情况进行视察，
同一记录可选事项核对
-/
def check_476f77a6b93b_44 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会和乡、民族乡、镇的人民代表大会主席团，可以", true, .actOrganize, "代表开展对建议、批评和意见的办理情况进行视察"⟩
theorem rule_476f77a6b93b_44 (e : Evidence) :
    review check_476f77a6b93b_44 e = .matched ↔ backed check_476f77a6b93b_44 e :=
  matched_iff check_476f77a6b93b_44 e
example : tests check_476f77a6b93b_44 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第十一条（节选）　村集体经济组织或者村民委员会应当建立村农业技术推广服务组织，
同一记录办理事项核对
-/
def check_f05d2daff2d5_11 : Rule :=
  ⟨"村集体经济组织或者村民委员会应当", false, .actBuild, "村农业技术推广服务组织"⟩
theorem rule_f05d2daff2d5_11 (e : Evidence) :
    review check_f05d2daff2d5_11 e = .matched ↔ backed check_f05d2daff2d5_11 e :=
  matched_iff check_f05d2daff2d5_11 e
example : tests check_f05d2daff2d5_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128559be31500
原文节选
第四十九条（节选）　发包方可以组织代耕，
同一记录可选事项核对
-/
def check_368ae3638870_49 : Rule :=
  ⟨"发包方可以", true, .actOrganize, "代耕"⟩
theorem rule_368ae3638870_49 (e : Evidence) :
    review check_368ae3638870_49 e = .matched ↔ backed check_368ae3638870_49 e :=
  matched_iff check_368ae3638870_49 e
example : tests check_368ae3638870_49 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十六条（节选）　电信业务经营者、互联网服务提供者应当履行互联网涉诈风险提示义务，
同一记录办理事项核对
-/
def check_45d0e196758b_26 : Rule :=
  ⟨"电信业务经营者、互联网服务提供者应当", false, .actFulfill, "互联网涉诈风险提示义务"⟩
theorem rule_45d0e196758b_26 (e : Evidence) :
    review check_45d0e196758b_26 e = .matched ↔ backed check_45d0e196758b_26 e :=
  matched_iff check_45d0e196758b_26 e
example : tests check_45d0e196758b_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第九条（节选）　基层工会组织具备民法典规定的法人条件的，应当申请办理社会团体法人资格登记，
同一记录办理事项核对
-/
def check_685ed0246023_9 : Rule :=
  ⟨"基层工会组织具备民法典规定的法人条件的，应当", false, .actApplyFor, "办理社会团体法人资格登记"⟩
theorem rule_685ed0246023_9 (e : Evidence) :
    review check_685ed0246023_9 e = .matched ↔ backed check_685ed0246023_9 e :=
  matched_iff check_685ed0246023_9 e
example : tests check_685ed0246023_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第二十三条（节选）　金融机构依法销售自有金融产品或者代理销售金融产品的，应当建立产品信息查询服务平台，
同一记录办理事项核对
-/
def check_6e24f15f4f76_23 : Rule :=
  ⟨"金融机构依法销售自有金融产品或者代理销售金融产品的，应当", false, .actBuild, "产品信息查询服务平台"⟩
theorem rule_6e24f15f4f76_23 (e : Evidence) :
    review check_6e24f15f4f76_23 e = .matched ↔ backed check_6e24f15f4f76_23 e :=
  matched_iff check_6e24f15f4f76_23 e
example : tests check_6e24f15f4f76_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第三十五条（节选）　大型商场、大型超市、商品交易市场、网络交易平台、电视购物平台、公共服务企业、旅游景区等消费集中的场所，应当建立快速处理消费争议的绿色通道，
同一记录办理事项核对
-/
def check_6e24f15f4f76_35 : Rule :=
  ⟨"大型商场、大型超市、商品交易市场、网络交易平台、电视购物平台、公共服务企业、旅游景区等消费集中的场所，应当", false, .actBuild, "快速处理消费争议的绿色通道"⟩
theorem rule_6e24f15f4f76_35 (e : Evidence) :
    review check_6e24f15f4f76_35 e = .matched ↔ backed check_6e24f15f4f76_35 e :=
  matched_iff check_6e24f15f4f76_35 e
example : tests check_6e24f15f4f76_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第七条（节选）　报纸、广播、电视、网络等新闻媒体应当开展献血的社会公益宣传教育，
同一记录办理事项核对
-/
def check_652dc64df345_7 : Rule :=
  ⟨"报纸、广播、电视、网络等新闻媒体应当", false, .actCarryOut, "献血的社会公益宣传教育"⟩
theorem rule_652dc64df345_7 (e : Evidence) :
    review check_652dc64df345_7 e = .matched ↔ backed check_652dc64df345_7 e :=
  matched_iff check_652dc64df345_7 e
example : tests check_652dc64df345_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第十七条（节选）　提供居家式家政服务或者在一定时期内定时提供家政服务的，家政服务机构应当建立健全需求评估、服务质量跟踪等制度，
同一记录办理事项核对
-/
def check_78ffd45f68da_17 : Rule :=
  ⟨"提供居家式家政服务或者在一定时期内定时提供家政服务的，家政服务机构应当", false, .actBuildAndImprove, "需求评估、服务质量跟踪等制度"⟩
theorem rule_78ffd45f68da_17 (e : Evidence) :
    review check_78ffd45f68da_17 e = .matched ↔ backed check_78ffd45f68da_17 e :=
  matched_iff check_78ffd45f68da_17 e
example : tests check_78ffd45f68da_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第四条（节选）　工程勘察设计应当遵守国家有关法律、法规，
同一记录办理事项核对
-/
def check_9a4dde59e5ff_4 : Rule :=
  ⟨"工程勘察设计应当", false, .actObserve, "国家有关法律、法规"⟩
theorem rule_9a4dde59e5ff_4 (e : Evidence) :
    review check_9a4dde59e5ff_4 e = .matched ↔ backed check_9a4dde59e5ff_4 e :=
  matched_iff check_9a4dde59e5ff_4 e
example : tests check_9a4dde59e5ff_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1bbe6697822
原文节选
第十二条（节选）　技术交易活动可以采取举办技术成果交易会、洽谈会、信息发布会、科技集市等多种渠道进行，
同一记录可选事项核对
-/
def check_ab5d506e1e08_12 : Rule :=
  ⟨"技术交易活动可以", true, .actTake, "举办技术成果交易会、洽谈会、信息发布会、科技集市等多种渠道进行"⟩
theorem rule_ab5d506e1e08_12 (e : Evidence) :
    review check_ab5d506e1e08_12 e = .matched ↔ backed check_ab5d506e1e08_12 e :=
  matched_iff check_ab5d506e1e08_12 e
example : tests check_ab5d506e1e08_12 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第十六条（节选）　学校、幼儿园应当建立健全家庭教育指导制度和家访制度，
同一记录办理事项核对
-/
def check_ccccba7c81f0_16 : Rule :=
  ⟨"学校、幼儿园应当", false, .actBuildAndImprove, "家庭教育指导制度和家访制度"⟩
theorem rule_ccccba7c81f0_16 (e : Evidence) :
    review check_ccccba7c81f0_16 e = .matched ↔ backed check_ccccba7c81f0_16 e :=
  matched_iff check_ccccba7c81f0_16 e
example : tests check_ccccba7c81f0_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第二十五条（节选）　清理病死松树应当采取科学合理的措施，
同一记录办理事项核对
-/
def check_8c7969bfd8c5_25 : Rule :=
  ⟨"清理病死松树应当", false, .actTake, "科学合理的措施"⟩
theorem rule_8c7969bfd8c5_25 (e : Evidence) :
    review check_8c7969bfd8c5_25 e = .matched ↔ backed check_8c7969bfd8c5_25 e :=
  matched_iff check_8c7969bfd8c5_25 e
example : tests check_8c7969bfd8c5_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第十五条（节选）　涉及人身健康和生命财产安全、生态环境安全的地方标准，存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，省、设区的市标准化主管部门应当召开听证会，
同一记录办理事项核对
-/
def check_93dc882ded32_15 : Rule :=
  ⟨"涉及人身健康和生命财产安全、生态环境安全的地方标准，存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，省、设区的市标准化主管部门应当", false, .actConvene, "听证会"⟩
theorem rule_93dc882ded32_15 (e : Evidence) :
    review check_93dc882ded32_15 e = .matched ↔ backed check_93dc882ded32_15 e :=
  matched_iff check_93dc882ded32_15 e
example : tests check_93dc882ded32_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第十七条（节选）　机关、群团组织、国有企业、事业单位应当明确本单位的归档范围和档案保管期限，
同一记录办理事项核对
-/
def check_d499ecdbddb1_17 : Rule :=
  ⟨"机关、群团组织、国有企业、事业单位应当", false, .actSpecify, "本单位的归档范围和档案保管期限"⟩
theorem rule_d499ecdbddb1_17 (e : Evidence) :
    review check_d499ecdbddb1_17 e = .matched ↔ backed check_d499ecdbddb1_17 e :=
  matched_iff check_d499ecdbddb1_17 e
example : tests check_d499ecdbddb1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第三十五条（节选）　机关、团体、企业事业单位以及其他组织应当落实档案信息化建设要求，
同一记录办理事项核对
-/
def check_d499ecdbddb1_35 : Rule :=
  ⟨"机关、团体、企业事业单位以及其他组织应当", false, .actImplement, "档案信息化建设要求"⟩
theorem rule_d499ecdbddb1_35 (e : Evidence) :
    review check_d499ecdbddb1_35 e = .matched ↔ backed check_d499ecdbddb1_35 e :=
  matched_iff check_d499ecdbddb1_35 e
example : tests check_d499ecdbddb1_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十八条（节选）　计量认证评审应当遵守国家和省规定的计量认证基本规范、评审准则，
同一记录办理事项核对
-/
def check_07db8d648960_18 : Rule :=
  ⟨"计量认证评审应当", false, .actObserve, "国家和省规定的计量认证基本规范、评审准则"⟩
theorem rule_07db8d648960_18 (e : Evidence) :
    review check_07db8d648960_18 e = .matched ↔ backed check_07db8d648960_18 e :=
  matched_iff check_07db8d648960_18 e
example : tests check_07db8d648960_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十三条（节选）　对无行为能力人和限制行为能力人负有监护责任的单位和个人，应当履行监护职责，
同一记录办理事项核对
-/
def check_d5c92af4539d_23 : Rule :=
  ⟨"对无行为能力人和限制行为能力人负有监护责任的单位和个人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_d5c92af4539d_23 (e : Evidence) :
    review check_d5c92af4539d_23 e = .matched ↔ backed check_d5c92af4539d_23 e :=
  matched_iff check_d5c92af4539d_23 e
example : tests check_d5c92af4539d_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第四条（节选）　城乡社区和残疾人较多的企业事业单位应当建立残疾人组织，
同一记录办理事项核对
-/
def check_b8ea50ba8504_4 : Rule :=
  ⟨"城乡社区和残疾人较多的企业事业单位应当", false, .actBuild, "残疾人组织"⟩
theorem rule_b8ea50ba8504_4 (e : Evidence) :
    review check_b8ea50ba8504_4 e = .matched ↔ backed check_b8ea50ba8504_4 e :=
  matched_iff check_b8ea50ba8504_4 e
example : tests check_b8ea50ba8504_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第七条（节选）　编制海洋功能区划应当遵循海域使用管理法规定的原则，
同一记录办理事项核对
-/
def check_9f30a973ea2c_7 : Rule :=
  ⟨"编制海洋功能区划应当", false, .actFollow, "海域使用管理法规定的原则"⟩
theorem rule_9f30a973ea2c_7 (e : Evidence) :
    review check_9f30a973ea2c_7 e = .matched ↔ backed check_9f30a973ea2c_7 e :=
  matched_iff check_9f30a973ea2c_7 e
example : tests check_9f30a973ea2c_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第九条（节选）　海洋经济发展专项规划应当落实海洋强国、长三角区域一体化发展等国家战略，
同一记录办理事项核对
-/
def check_b83d6c81f783_9 : Rule :=
  ⟨"海洋经济发展专项规划应当", false, .actImplement, "海洋强国、长三角区域一体化发展等国家战略"⟩
theorem rule_b83d6c81f783_9 (e : Evidence) :
    review check_b83d6c81f783_9 e = .matched ↔ backed check_b83d6c81f783_9 e :=
  matched_iff check_b83d6c81f783_9 e
example : tests check_b83d6c81f783_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第六条（节选）　渔业生产者应当遵守水产品质量安全和安全生产等有关法律、法规，
同一记录办理事项核对
-/
def check_1ff1733f35b3_6 : Rule :=
  ⟨"渔业生产者应当", false, .actObserve, "水产品质量安全和安全生产等有关法律、法规"⟩
theorem rule_1ff1733f35b3_6 (e : Evidence) :
    review check_1ff1733f35b3_6 e = .matched ↔ backed check_1ff1733f35b3_6 e :=
  matched_iff check_1ff1733f35b3_6 e
example : tests check_1ff1733f35b3_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三十五条（节选）　渔业船舶的航行和作业应当遵守我国政府加入的国际条约和签订的双边协定。
同一记录办理事项核对
-/
def check_2b02537c1054_35 : Rule :=
  ⟨"渔业船舶的航行和作业应当", false, .actObserve, "我国政府加入的国际条约和签订的双边协定"⟩
theorem rule_2b02537c1054_35 (e : Evidence) :
    review check_2b02537c1054_35 e = .matched ↔ backed check_2b02537c1054_35 e :=
  matched_iff check_2b02537c1054_35 e
example : tests check_2b02537c1054_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十八条（节选）　非居民燃气用户应当落实燃气安全管理制度和安全责任人，
同一记录办理事项核对
-/
def check_f8c3d578aea2_38 : Rule :=
  ⟨"非居民燃气用户应当", false, .actImplement, "燃气安全管理制度和安全责任人"⟩
theorem rule_f8c3d578aea2_38 (e : Evidence) :
    review check_f8c3d578aea2_38 e = .matched ↔ backed check_f8c3d578aea2_38 e :=
  matched_iff check_f8c3d578aea2_38 e
example : tests check_f8c3d578aea2_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第五条（节选）　业主在物业管理活动中，享有国务院《物业管理条例》规定的权利，并应当履行国务院《物业管理条例》规定的义务。
同一记录办理事项核对
-/
def check_5c9164b4ade8_5 : Rule :=
  ⟨"业主在物业管理活动中，享有国务院《物业管理条例》规定的权利，并应当", false, .actFulfill, "国务院《物业管理条例》规定的义务"⟩
theorem rule_5c9164b4ade8_5 (e : Evidence) :
    review check_5c9164b4ade8_5 e = .matched ↔ backed check_5c9164b4ade8_5 e :=
  matched_iff check_5c9164b4ade8_5 e
example : tests check_5c9164b4ade8_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第二十九条（节选）　餐饮服务场所和农贸市场、农产品批发市场、冷链仓储物流企业应当设置易腐垃圾、其他垃圾收集容器；
同一记录办理事项核对
-/
def check_8356279fe0f8_29 : Rule :=
  ⟨"餐饮服务场所和农贸市场、农产品批发市场、冷链仓储物流企业应当", false, .actSetUp, "易腐垃圾、其他垃圾收集容器"⟩
theorem rule_8356279fe0f8_29 (e : Evidence) :
    review check_8356279fe0f8_29 e = .matched ↔ backed check_8356279fe0f8_29 e :=
  matched_iff check_8356279fe0f8_29 e
example : tests check_8356279fe0f8_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第二十五条（节选）　负有知识产权保护职责的部门应当建立健全知识产权违法案件协调联动和线上线下快速协查机制，
同一记录办理事项核对
-/
def check_d649c9985651_25 : Rule :=
  ⟨"负有知识产权保护职责的部门应当", false, .actBuildAndImprove, "知识产权违法案件协调联动和线上线下快速协查机制"⟩
theorem rule_d649c9985651_25 (e : Evidence) :
    review check_d649c9985651_25 e = .matched ↔ backed check_d649c9985651_25 e :=
  matched_iff check_d649c9985651_25 e
example : tests check_d649c9985651_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三十七条（节选）　重大体育、文化活动的主办方、承办方应当遵守特殊标志保护有关规定，
同一记录办理事项核对
-/
def check_d649c9985651_37 : Rule :=
  ⟨"重大体育、文化活动的主办方、承办方应当", false, .actObserve, "特殊标志保护有关规定"⟩
theorem rule_d649c9985651_37 (e : Evidence) :
    review check_d649c9985651_37 e = .matched ↔ backed check_d649c9985651_37 e :=
  matched_iff check_d649c9985651_37 e
example : tests check_d649c9985651_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十二条（节选）　有条件的地方应当实施家庭无障碍改造。
同一记录办理事项核对
-/
def check_f99aa438d81a_32 : Rule :=
  ⟨"有条件的地方应当", false, .actApply, "家庭无障碍改造"⟩
theorem rule_f99aa438d81a_32 (e : Evidence) :
    review check_f99aa438d81a_32 e = .matched ↔ backed check_f99aa438d81a_32 e :=
  matched_iff check_f99aa438d81a_32 e
example : tests check_f99aa438d81a_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第三十六条（节选）　最低生活保障家庭中法定劳动年龄内有劳动能力但未就业的成员，应当接受人力资源社会保障等有关部门介绍的工作。
同一记录办理事项核对
-/
def check_f99aa438d81a_36 : Rule :=
  ⟨"最低生活保障家庭中法定劳动年龄内有劳动能力但未就业的成员，应当", false, .actUndergo, "人力资源社会保障等有关部门介绍的工作"⟩
theorem rule_f99aa438d81a_36 (e : Evidence) :
    review check_f99aa438d81a_36 e = .matched ↔ backed check_f99aa438d81a_36 e :=
  matched_iff check_f99aa438d81a_36 e
example : tests check_f99aa438d81a_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第四十五条（节选）　中小学校、青少年科技活动中心等单位应当配备科技辅导员，
同一记录办理事项核对
-/
def check_3d9c7892e2ec_45 : Rule :=
  ⟨"中小学校、青少年科技活动中心等单位应当", false, .actEquip, "科技辅导员"⟩
theorem rule_3d9c7892e2ec_45 (e : Evidence) :
    review check_3d9c7892e2ec_45 e = .matched ↔ backed check_3d9c7892e2ec_45 e :=
  matched_iff check_3d9c7892e2ec_45 e
example : tests check_3d9c7892e2ec_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第八条（节选）　各级人民政府应当执行最严格的耕地保护制度，
同一记录办理事项核对
-/
def check_eb63b04da706_8 : Rule :=
  ⟨"各级人民政府应当", false, .actExecute, "最严格的耕地保护制度"⟩
theorem rule_eb63b04da706_8 (e : Evidence) :
    review check_eb63b04da706_8 e = .matched ↔ backed check_eb63b04da706_8 e :=
  matched_iff check_eb63b04da706_8 e
example : tests check_eb63b04da706_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十六条（节选）　县级以上人民政府应当安排资金，
同一记录办理事项核对
-/
def check_1084ab218d70_36 : Rule :=
  ⟨"县级以上人民政府应当", false, .actArrange, "资金"⟩
theorem rule_1084ab218d70_36 (e : Evidence) :
    review check_1084ab218d70_36 e = .matched ↔ backed check_1084ab218d70_36 e :=
  matched_iff check_1084ab218d70_36 e
example : tests check_1084ab218d70_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第二十条（节选）　同一航道上相邻通航建筑物需要停航检修和大修的，一般应当安排在同一时间内作业。
同一记录办理事项核对
-/
def check_ca370df2a79b_20 : Rule :=
  ⟨"同一航道上相邻通航建筑物需要停航检修和大修的，一般应当", false, .actArrange, "在同一时间内作业"⟩
theorem rule_ca370df2a79b_20 (e : Evidence) :
    review check_ca370df2a79b_20 e = .matched ↔ backed check_ca370df2a79b_20 e :=
  matched_iff check_ca370df2a79b_20 e
example : tests check_ca370df2a79b_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa0b4652b69
原文节选
第十九条（节选）　街道居民议事组织成员参加人大街道工委组织的有关工作，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_ce53aa3e66e1_19 : Rule :=
  ⟨"街道居民议事组织成员参加人大街道工委组织的有关工作，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_ce53aa3e66e1_19 (e : Evidence) :
    review check_ce53aa3e66e1_19 e = .matched ↔ backed check_ce53aa3e66e1_19 e :=
  matched_iff check_ce53aa3e66e1_19 e
example : tests check_ce53aa3e66e1_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第六十二条（节选）　道路运输监督检查专用车辆，应当设置统一、便于识别的交通运输行政执法标识和示警灯。
同一记录办理事项核对
-/
def check_d5b278273081_62 : Rule :=
  ⟨"道路运输监督检查专用车辆，应当", false, .actSetUp, "统一、便于识别的交通运输行政执法标识和示警灯"⟩
theorem rule_d5b278273081_62 (e : Evidence) :
    review check_d5b278273081_62 e = .matched ↔ backed check_d5b278273081_62 e :=
  matched_iff check_d5b278273081_62 e
example : tests check_d5b278273081_62 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第三十一条（节选）　地震灾害发生后，地震灾区各级人民政府应当组织有关部门和单位，
同一记录办理事项核对
-/
def check_3c5f1e60fb23_31 : Rule :=
  ⟨"地震灾害发生后，地震灾区各级人民政府应当", false, .actOrganize, "有关部门和单位"⟩
theorem rule_3c5f1e60fb23_31 (e : Evidence) :
    review check_3c5f1e60fb23_31 e = .matched ↔ backed check_3c5f1e60fb23_31 e :=
  matched_iff check_3c5f1e60fb23_31 e
example : tests check_3c5f1e60fb23_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第三十四条（节选）　广播、电视、报刊、网络等媒体应当开展急救知识公益宣传，
同一记录办理事项核对
-/
def check_eadb481e1c82_34 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", false, .actCarryOut, "急救知识公益宣传"⟩
theorem rule_eadb481e1c82_34 (e : Evidence) :
    review check_eadb481e1c82_34 e = .matched ↔ backed check_eadb481e1c82_34 e :=
  matched_iff check_eadb481e1c82_34 e
example : tests check_eadb481e1c82_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第二十七条（节选）　对与非物质文化遗产密切相关的天然原材料，县级以上人民政府及有关部门应当采取限量开采、提高利用率等措施予以保护。
同一记录办理事项核对
-/
def check_27d97e437ab1_27 : Rule :=
  ⟨"对与非物质文化遗产密切相关的天然原材料，县级以上人民政府及有关部门应当", false, .actTake, "限量开采、提高利用率等措施予以保护"⟩
theorem rule_27d97e437ab1_27 (e : Evidence) :
    review check_27d97e437ab1_27 e = .matched ↔ backed check_27d97e437ab1_27 e :=
  matched_iff check_27d97e437ab1_27 e
example : tests check_27d97e437ab1_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第七条（节选）　县级以上人民代表大会财政经济委员会、常务委员会预算工作机构和乡（镇）人民代表大会主席团开展预算审查监督相关工作时，应当邀请本级人民代表大会代表参加，
同一记录办理事项核对
-/
def check_010f64d20836_7 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会、常务委员会预算工作机构和乡（镇）人民代表大会主席团开展预算审查监督相关工作时，应当", false, .actInvite, "本级人民代表大会代表参加"⟩
theorem rule_010f64d20836_7 (e : Evidence) :
    review check_010f64d20836_7 e = .matched ↔ backed check_010f64d20836_7 e :=
  matched_iff check_010f64d20836_7 e
example : tests check_010f64d20836_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第三十五条（节选）　对决算草案的初步审查或者研究，应当听取本级人民代表大会代表及专家的意见。
同一记录办理事项核对
-/
def check_010f64d20836_35 : Rule :=
  ⟨"对决算草案的初步审查或者研究，应当", false, .actHear, "本级人民代表大会代表及专家的意见"⟩
theorem rule_010f64d20836_35 (e : Evidence) :
    review check_010f64d20836_35 e = .matched ↔ backed check_010f64d20836_35 e :=
  matched_iff check_010f64d20836_35 e
example : tests check_010f64d20836_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第十八条（节选）　示范区建设应当实施湾区建设、都市区和中心城市能级提升、新型城镇化建设等部署，
同一记录办理事项核对
-/
def check_968e59c30dc9_18 : Rule :=
  ⟨"示范区建设应当", false, .actApply, "湾区建设、都市区和中心城市能级提升、新型城镇化建设等部署"⟩
theorem rule_968e59c30dc9_18 (e : Evidence) :
    review check_968e59c30dc9_18 e = .matched ↔ backed check_968e59c30dc9_18 e :=
  matched_iff check_968e59c30dc9_18 e
example : tests check_968e59c30dc9_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第八条（节选）　民间融资公共服务机构可以接受地方金融管理部门委托，
同一记录可选事项核对
-/
def check_4dca232a2ed6_8 : Rule :=
  ⟨"民间融资公共服务机构可以", true, .actUndergo, "地方金融管理部门委托"⟩
theorem rule_4dca232a2ed6_8 (e : Evidence) :
    review check_4dca232a2ed6_8 e = .matched ↔ backed check_4dca232a2ed6_8 e :=
  matched_iff check_4dca232a2ed6_8 e
example : tests check_4dca232a2ed6_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第三十条（节选）　民间融资行业协会应当接受地方金融管理部门的指导，
同一记录办理事项核对
-/
def check_4dca232a2ed6_30 : Rule :=
  ⟨"民间融资行业协会应当", false, .actUndergo, "地方金融管理部门的指导"⟩
theorem rule_4dca232a2ed6_30 (e : Evidence) :
    review check_4dca232a2ed6_30 e = .matched ↔ backed check_4dca232a2ed6_30 e :=
  matched_iff check_4dca232a2ed6_30 e
example : tests check_4dca232a2ed6_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
