import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三条（节选）　自贸试验区应当以制度创新为核心，探索可复制可推广经验，立足内陆、承东启西，服务全国、面向世界，建设成为西部门户城市开发开放引领区、内陆开放战略支撑带先导区、国际开放通道枢纽区、内陆开放型经济新高地、内陆与沿海沿边沿江协同开放示范区。
主语或事项与履行记录
-/
def check_ad3144615eaa_3 : Rule :=
  ⟨"自贸试验区", .subject, "应当以制度创新为核心，探索可复制可推广经验，立足内陆、承东启西，服务全国、面向世界，建设成为西部门户城市开发开放引领区、内陆开放战略支撑带先导区、国际开放通道枢纽区、内陆开放型经济新高地、内陆与沿海沿边沿江协同开放示范区"⟩
theorem rule_ad3144615eaa_3 (e : Evidence) :
    review check_ad3144615eaa_3 e = .supports ↔ e.scope check_ad3144615eaa_3.lead = .yes ∧
      e.subject check_ad3144615eaa_3.lead = .yes ∧ frameMatches check_ad3144615eaa_3 e = .yes ∧ e.excepted = .no ∧
      found check_ad3144615eaa_3 e true = true ∧ found check_ad3144615eaa_3 e false = false :=
  support_iff check_ad3144615eaa_3 e
set_option maxRecDepth 4096 in
example : tests check_ad3144615eaa_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十条（节选）　自贸试验区应当探索人与自然和谐发展有效模式，全面推动资源节约、生态环境保护治理工作。
主语或事项与履行记录
-/
def check_ad3144615eaa_20 : Rule :=
  ⟨"自贸试验区", .subject, "应当探索人与自然和谐发展有效模式，全面推动资源节约、生态环境保护治理工作"⟩
theorem rule_ad3144615eaa_20 (e : Evidence) :
    review check_ad3144615eaa_20 e = .supports ↔ e.scope check_ad3144615eaa_20.lead = .yes ∧
      e.subject check_ad3144615eaa_20.lead = .yes ∧ frameMatches check_ad3144615eaa_20 e = .yes ∧ e.excepted = .no ∧
      found check_ad3144615eaa_20 e true = true ∧ found check_ad3144615eaa_20 e false = false :=
  support_iff check_ad3144615eaa_20 e
example : tests check_ad3144615eaa_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十三条（节选）　自贸试验区应当参考国际通行的营商环境评价指标，建立同国际投资和贸易通行规则相衔接的制度体系，构建稳定、透明、可预期和公平竞争的营商环境。
主语或事项与履行记录
-/
def check_ad3144615eaa_43 : Rule :=
  ⟨"自贸试验区", .subject, "应当参考国际通行的营商环境评价指标，建立同国际投资和贸易通行规则相衔接的制度体系，构建稳定、透明、可预期和公平竞争的营商环境"⟩
theorem rule_ad3144615eaa_43 (e : Evidence) :
    review check_ad3144615eaa_43 e = .supports ↔ e.scope check_ad3144615eaa_43.lead = .yes ∧
      e.subject check_ad3144615eaa_43.lead = .yes ∧ frameMatches check_ad3144615eaa_43 e = .yes ∧ e.excepted = .no ∧
      found check_ad3144615eaa_43 e true = true ∧ found check_ad3144615eaa_43 e false = false :=
  support_iff check_ad3144615eaa_43 e
example : tests check_ad3144615eaa_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第六条（节选）　四川省、成都市、眉山市应当建立与天府新区高质量发展要求相适应，有利于鼓励改革创新的考核、评价、激励和容错纠错机制。
主语或事项与履行记录
-/
def check_58ca21d3338a_6 : Rule :=
  ⟨"四川省、成都市、眉山市", .subject, "应当建立与天府新区高质量发展要求相适应，有利于鼓励改革创新的考核、评价、激励和容错纠错机制"⟩
theorem rule_58ca21d3338a_6 (e : Evidence) :
    review check_58ca21d3338a_6 e = .supports ↔ e.scope check_58ca21d3338a_6.lead = .yes ∧
      e.subject check_58ca21d3338a_6.lead = .yes ∧ frameMatches check_58ca21d3338a_6 e = .yes ∧ e.excepted = .no ∧
      found check_58ca21d3338a_6 e true = true ∧ found check_58ca21d3338a_6 e false = false :=
  support_iff check_58ca21d3338a_6 e
example : tests check_58ca21d3338a_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十二条（节选）　天府新区规划建设应当根据国家和省确定的发展规划与功能定位，严格保护耕地和永久基本农田，严守生态保护红线，严格控制城镇开发边界，构建集约高效的国土空间开发保护格局，建设山水人城和谐相融的公园城市。
主语或事项与履行记录
-/
def check_58ca21d3338a_12 : Rule :=
  ⟨"天府新区规划建设", .subject, "应当根据国家和省确定的发展规划与功能定位，严格保护耕地和永久基本农田，严守生态保护红线，严格控制城镇开发边界，构建集约高效的国土空间开发保护格局，建设山水人城和谐相融的公园城市"⟩
theorem rule_58ca21d3338a_12 (e : Evidence) :
    review check_58ca21d3338a_12 e = .supports ↔ e.scope check_58ca21d3338a_12.lead = .yes ∧
      e.subject check_58ca21d3338a_12.lead = .yes ∧ frameMatches check_58ca21d3338a_12 e = .yes ∧ e.excepted = .no ∧
      found check_58ca21d3338a_12 e true = true ∧ found check_58ca21d3338a_12 e false = false :=
  support_iff check_58ca21d3338a_12 e
example : tests check_58ca21d3338a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十四条（节选）　天府新区应当建立与经济社会发展相适应的政务服务体制机制，跨层级深化简政放权、放管结合、优化服务改革，提升政务服务水平，为企业和群众提供公平、高效、优质的政务服务，建设一流的市场化、法治化、国际化营商环境。
主语或事项与履行记录
-/
def check_58ca21d3338a_44 : Rule :=
  ⟨"天府新区", .subject, "应当建立与经济社会发展相适应的政务服务体制机制，跨层级深化简政放权、放管结合、优化服务改革，提升政务服务水平，为企业和群众提供公平、高效、优质的政务服务，建设一流的市场化、法治化、国际化营商环境"⟩
theorem rule_58ca21d3338a_44 (e : Evidence) :
    review check_58ca21d3338a_44 e = .supports ↔ e.scope check_58ca21d3338a_44.lead = .yes ∧
      e.subject check_58ca21d3338a_44.lead = .yes ∧ frameMatches check_58ca21d3338a_44 e = .yes ∧ e.excepted = .no ∧
      found check_58ca21d3338a_44 e true = true ∧ found check_58ca21d3338a_44 e false = false :=
  support_iff check_58ca21d3338a_44 e
example : tests check_58ca21d3338a_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十八条（节选）　天府新区应当繁荣发展文化事业和文化产业，鼓励社会主体多元参与，构建现代化、智慧化的高品质公共服务体系。
主语或事项与履行记录
-/
def check_58ca21d3338a_48 : Rule :=
  ⟨"天府新区", .subject, "应当繁荣发展文化事业和文化产业，鼓励社会主体多元参与，构建现代化、智慧化的高品质公共服务体系"⟩
theorem rule_58ca21d3338a_48 (e : Evidence) :
    review check_58ca21d3338a_48 e = .supports ↔ e.scope check_58ca21d3338a_48.lead = .yes ∧
      e.subject check_58ca21d3338a_48.lead = .yes ∧ frameMatches check_58ca21d3338a_48 e = .yes ∧ e.excepted = .no ∧
      found check_58ca21d3338a_48 e true = true ∧ found check_58ca21d3338a_48 e false = false :=
  support_iff check_58ca21d3338a_48 e
example : tests check_58ca21d3338a_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十二条（节选）　代表视察、调研活动、执法检查、履职学习、代表小组活动、列席会议以及其他代表履职活动所需经费和无固定工资收入代表的误工补贴，应当由本级人民代表大会常务委员会办事机构或者乡、民族乡、镇的人民代表大会主席团编制年度计划，列入本级年度财政预算予以保障，专款专用。
主语或事项与履行记录
-/
def check_2b47bed82cb9_42 : Rule :=
  ⟨"代表视察、调研活动、执法检查、履职学习、代表小组活动、列席会议以及其他代表履职活动所需经费和无固定工资收入代表的误工补贴，", .subject, "应当由本级人民代表大会常务委员会办事机构或者乡、民族乡、镇的人民代表大会主席团编制年度计划，列入本级年度财政预算予以保障，专款专用"⟩
theorem rule_2b47bed82cb9_42 (e : Evidence) :
    review check_2b47bed82cb9_42 e = .supports ↔ e.scope check_2b47bed82cb9_42.lead = .yes ∧
      e.subject check_2b47bed82cb9_42.lead = .yes ∧ frameMatches check_2b47bed82cb9_42 e = .yes ∧ e.excepted = .no ∧
      found check_2b47bed82cb9_42 e true = true ∧ found check_2b47bed82cb9_42 e false = false :=
  support_iff check_2b47bed82cb9_42 e
example : tests check_2b47bed82cb9_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十三条（节选）　地方各级人民代表大会代表实行差额选举，代表候选人的人数，应当多于应选代表的名额。
主语或事项与履行记录
-/
def check_9dd5f7b353fc_33 : Rule :=
  ⟨"地方各级人民代表大会代表实行差额选举，代表候选人的人数，", .subject, "应当多于应选代表的名额"⟩
theorem rule_9dd5f7b353fc_33 (e : Evidence) :
    review check_9dd5f7b353fc_33 e = .supports ↔ e.scope check_9dd5f7b353fc_33.lead = .yes ∧
      e.subject check_9dd5f7b353fc_33.lead = .yes ∧ frameMatches check_9dd5f7b353fc_33 e = .yes ∧ e.excepted = .no ∧
      found check_9dd5f7b353fc_33 e true = true ∧ found check_9dd5f7b353fc_33 e false = false :=
  support_iff check_9dd5f7b353fc_33 e
example : tests check_9dd5f7b353fc_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第十六条（节选）　新建公路的附属设施、公路客运站点应当与公路同步规划、同步设计、同步建设。
主语或事项与履行记录
-/
def check_2767d51d3de0_16 : Rule :=
  ⟨"新建公路的附属设施、公路客运站点", .subject, "应当与公路同步规划、同步设计、同步建设"⟩
theorem rule_2767d51d3de0_16 (e : Evidence) :
    review check_2767d51d3de0_16 e = .supports ↔ e.scope check_2767d51d3de0_16.lead = .yes ∧
      e.subject check_2767d51d3de0_16.lead = .yes ∧ frameMatches check_2767d51d3de0_16 e = .yes ∧ e.excepted = .no ∧
      found check_2767d51d3de0_16 e true = true ∧ found check_2767d51d3de0_16 e false = false :=
  support_iff check_2767d51d3de0_16 e
example : tests check_2767d51d3de0_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三十三条（节选）　以家庭承包方式承包的土地经营权流转的，受让方应当具备农业经营能力或者资质。
前件与履行记录
-/
def check_80fe59cdfa5f_33 : Rule :=
  ⟨"以家庭承包方式承包的土地经营权流转的，受让方", .condition, "应当具备农业经营能力或者资质"⟩
theorem rule_80fe59cdfa5f_33 (e : Evidence) :
    review check_80fe59cdfa5f_33 e = .supports ↔ e.scope check_80fe59cdfa5f_33.lead = .yes ∧
      e.subject check_80fe59cdfa5f_33.lead = .yes ∧ frameMatches check_80fe59cdfa5f_33 e = .yes ∧ e.excepted = .no ∧
      found check_80fe59cdfa5f_33 e true = true ∧ found check_80fe59cdfa5f_33 e false = false :=
  support_iff check_80fe59cdfa5f_33 e
example : tests check_80fe59cdfa5f_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十一条（节选）　耕地开垦、补充耕地指标交易等补充耕地所需费用，应当作为建设成本列入建设项目总投资或者生产成本。
主语或事项与履行记录
-/
def check_151546df6503_21 : Rule :=
  ⟨"耕地开垦、补充耕地指标交易等补充耕地所需费用，", .subject, "应当作为建设成本列入建设项目总投资或者生产成本"⟩
theorem rule_151546df6503_21 (e : Evidence) :
    review check_151546df6503_21 e = .supports ↔ e.scope check_151546df6503_21.lead = .yes ∧
      e.subject check_151546df6503_21.lead = .yes ∧ frameMatches check_151546df6503_21 e = .yes ∧ e.excepted = .no ∧
      found check_151546df6503_21 e true = true ∧ found check_151546df6503_21 e false = false :=
  support_iff check_151546df6503_21 e
example : tests check_151546df6503_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十九条（节选）　县（市、区）人民政府有关部门需要居民委员会或者它的下属委员会协助进行的工作，应当经县（市、区）人民政府或街道办事处同意并统一安排。
主语或事项与履行记录
-/
def check_28a1b24ab163_19 : Rule :=
  ⟨"县（市、区）人民政府有关部门需要居民委员会或者它的下属委员会协助进行的工作，", .subject, "应当经县（市、区）人民政府或街道办事处同意并统一安排"⟩
theorem rule_28a1b24ab163_19 (e : Evidence) :
    review check_28a1b24ab163_19 e = .supports ↔ e.scope check_28a1b24ab163_19.lead = .yes ∧
      e.subject check_28a1b24ab163_19.lead = .yes ∧ frameMatches check_28a1b24ab163_19 e = .yes ∧ e.excepted = .no ∧
      found check_28a1b24ab163_19 e true = true ∧ found check_28a1b24ab163_19 e false = false :=
  support_iff check_28a1b24ab163_19 e
example : tests check_28a1b24ab163_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第十二条（节选）　村民委员会和城镇居民委员会成员中，妇女应当有适当的名额。
主语或事项与履行记录
-/
def check_b7a8eaecd83d_12 : Rule :=
  ⟨"村民委员会和城镇居民委员会成员中，妇女", .subject, "应当有适当的名额"⟩
theorem rule_b7a8eaecd83d_12 (e : Evidence) :
    review check_b7a8eaecd83d_12 e = .supports ↔ e.scope check_b7a8eaecd83d_12.lead = .yes ∧
      e.subject check_b7a8eaecd83d_12.lead = .yes ∧ frameMatches check_b7a8eaecd83d_12 e = .yes ∧ e.excepted = .no ∧
      found check_b7a8eaecd83d_12 e true = true ∧ found check_b7a8eaecd83d_12 e false = false :=
  support_iff check_b7a8eaecd83d_12 e
example : tests check_b7a8eaecd83d_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第十三条（节选）　各级妇女联合会及其团体会员，应当有计划地推荐妇女干部。
主语或事项与履行记录
-/
def check_b7a8eaecd83d_13 : Rule :=
  ⟨"各级妇女联合会及其团体会员，", .subject, "应当有计划地推荐妇女干部"⟩
theorem rule_b7a8eaecd83d_13 (e : Evidence) :
    review check_b7a8eaecd83d_13 e = .supports ↔ e.scope check_b7a8eaecd83d_13.lead = .yes ∧
      e.subject check_b7a8eaecd83d_13.lead = .yes ∧ frameMatches check_b7a8eaecd83d_13 e = .yes ∧ e.excepted = .no ∧
      found check_b7a8eaecd83d_13 e true = true ∧ found check_b7a8eaecd83d_13 e false = false :=
  support_iff check_b7a8eaecd83d_13 e
example : tests check_b7a8eaecd83d_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十六条（节选）　对失业的归侨、侨眷职工，当地人民政府及其有关部门、企业、事业单位、各类职业培训和中介机构，应当在就业培训、推荐、招（聘）用等方面提供服务，积极帮助其实现再就业。
主语或事项与履行记录
-/
def check_140b3322df49_16 : Rule :=
  ⟨"对失业的归侨、侨眷职工，当地人民政府及其有关部门、企业、事业单位、各类职业培训和中介机构，", .subject, "应当在就业培训、推荐、招（聘）用等方面提供服务，积极帮助其实现再就业"⟩
theorem rule_140b3322df49_16 (e : Evidence) :
    review check_140b3322df49_16 e = .supports ↔ e.scope check_140b3322df49_16.lead = .yes ∧
      e.subject check_140b3322df49_16.lead = .yes ∧ frameMatches check_140b3322df49_16 e = .yes ∧ e.excepted = .no ∧
      found check_140b3322df49_16 e true = true ∧ found check_140b3322df49_16 e false = false :=
  support_iff check_140b3322df49_16 e
example : tests check_140b3322df49_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第三十六条（节选）　村卫生站应当有兼职的负责母婴保健工作的乡村医生，有条件的可配备负责母婴保健工作的专职乡村医生。
主语或事项与履行记录
-/
def check_9d360930a176_36 : Rule :=
  ⟨"村卫生站", .subject, "应当有兼职的负责母婴保健工作的乡村医生，有条件的可配备负责母婴保健工作的专职乡村医生"⟩
theorem rule_9d360930a176_36 (e : Evidence) :
    review check_9d360930a176_36 e = .supports ↔ e.scope check_9d360930a176_36.lead = .yes ∧
      e.subject check_9d360930a176_36.lead = .yes ∧ frameMatches check_9d360930a176_36 e = .yes ∧ e.excepted = .no ∧
      found check_9d360930a176_36 e true = true ∧ found check_9d360930a176_36 e false = false :=
  support_iff check_9d360930a176_36 e
example : tests check_9d360930a176_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十一条（节选）　采掘（剥）作业必须编制和实施保证作业人员安全的技术措施和组织措施。
主语或事项与履行记录
-/
def check_c96271d04ce1_21 : Rule :=
  ⟨"采掘（剥）作业", .subject, "必须编制和实施保证作业人员安全的技术措施和组织措施"⟩
theorem rule_c96271d04ce1_21 (e : Evidence) :
    review check_c96271d04ce1_21 e = .supports ↔ e.scope check_c96271d04ce1_21.lead = .yes ∧
      e.subject check_c96271d04ce1_21.lead = .yes ∧ frameMatches check_c96271d04ce1_21 e = .yes ∧ e.excepted = .no ∧
      found check_c96271d04ce1_21 e true = true ∧ found check_c96271d04ce1_21 e false = false :=
  support_iff check_c96271d04ce1_21 e
example : tests check_c96271d04ce1_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第六条（节选）　草原承包方或者使用方应当合理利用和保护草原，保护草原公共设施，并接受林业草原主管部门及其监督管理机构的监督检查。
主语或事项与履行记录
-/
def check_ab01a316147c_6 : Rule :=
  ⟨"草原承包方或者使用方", .subject, "应当合理利用和保护草原，保护草原公共设施，并接受林业草原主管部门及其监督管理机构的监督检查"⟩
theorem rule_ab01a316147c_6 (e : Evidence) :
    review check_ab01a316147c_6 e = .supports ↔ e.scope check_ab01a316147c_6.lead = .yes ∧
      e.subject check_ab01a316147c_6.lead = .yes ∧ frameMatches check_ab01a316147c_6 e = .yes ∧ e.excepted = .no ∧
      found check_ab01a316147c_6 e true = true ∧ found check_ab01a316147c_6 e false = false :=
  support_iff check_ab01a316147c_6 e
example : tests check_ab01a316147c_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第四十条（节选）　左转弯的车辆在有方向指示信号灯并设待行区的交叉路口，应当根据提示信号依次进入待行区停车等候。
主语或事项与履行记录
-/
def check_89eb25c392be_40 : Rule :=
  ⟨"左转弯的车辆在有方向指示信号灯并设待行区的交叉路口，", .subject, "应当根据提示信号依次进入待行区停车等候"⟩
theorem rule_89eb25c392be_40 (e : Evidence) :
    review check_89eb25c392be_40 e = .supports ↔ e.scope check_89eb25c392be_40.lead = .yes ∧
      e.subject check_89eb25c392be_40.lead = .yes ∧ frameMatches check_89eb25c392be_40 e = .yes ∧ e.excepted = .no ∧
      found check_89eb25c392be_40 e true = true ∧ found check_89eb25c392be_40 e false = false :=
  support_iff check_89eb25c392be_40 e
example : tests check_89eb25c392be_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第九条（节选）　对暂不具备治理条件的连片沙化土地，应当规划为沙化土地封禁保护区。
主语或事项与履行记录
-/
def check_5b0557a60770_9 : Rule :=
  ⟨"对暂不具备治理条件的连片沙化土地，", .subject, "应当规划为沙化土地封禁保护区"⟩
theorem rule_5b0557a60770_9 (e : Evidence) :
    review check_5b0557a60770_9 e = .supports ↔ e.scope check_5b0557a60770_9.lead = .yes ∧
      e.subject check_5b0557a60770_9.lead = .yes ∧ frameMatches check_5b0557a60770_9 e = .yes ∧ e.excepted = .no ∧
      found check_5b0557a60770_9 e true = true ∧ found check_5b0557a60770_9 e false = false :=
  support_iff check_5b0557a60770_9 e
example : tests check_5b0557a60770_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第十一条（节选）　认定和考核高新技术企业和创新型企业等，应当将专利权的拥有数量与质量作为重要指标。
主语或事项与履行记录
-/
def check_f1f6318e690d_11 : Rule :=
  ⟨"认定和考核高新技术企业和创新型企业等，", .subject, "应当将专利权的拥有数量与质量作为重要指标"⟩
theorem rule_f1f6318e690d_11 (e : Evidence) :
    review check_f1f6318e690d_11 e = .supports ↔ e.scope check_f1f6318e690d_11.lead = .yes ∧
      e.subject check_f1f6318e690d_11.lead = .yes ∧ frameMatches check_f1f6318e690d_11 e = .yes ∧ e.excepted = .no ∧
      found check_f1f6318e690d_11 e true = true ∧ found check_f1f6318e690d_11 e false = false :=
  support_iff check_f1f6318e690d_11 e
example : tests check_f1f6318e690d_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三条（节选）　跨行政区域的世界遗产，应当共同保护、共同编制规划、共同管理、共享资源、共同发展。
主语或事项与履行记录
-/
def check_bd567fc22f64_3 : Rule :=
  ⟨"跨行政区域的世界遗产，", .subject, "应当共同保护、共同编制规划、共同管理、共享资源、共同发展"⟩
theorem rule_bd567fc22f64_3 (e : Evidence) :
    review check_bd567fc22f64_3 e = .supports ↔ e.scope check_bd567fc22f64_3.lead = .yes ∧
      e.subject check_bd567fc22f64_3.lead = .yes ∧ frameMatches check_bd567fc22f64_3 e = .yes ∧ e.excepted = .no ∧
      found check_bd567fc22f64_3 e true = true ∧ found check_bd567fc22f64_3 e false = false :=
  support_iff check_bd567fc22f64_3 e
example : tests check_bd567fc22f64_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十五条（节选）　编制世界遗产保护管理规划，应当在充分开展世界遗产突出普遍价值评估和社会经济调查的基础上，广泛征求有关部门、专家、社会公众和利益相关者的意见，并与已依法批准的国土空间规划、历史文化保护规划以及自然保护地保护规划、文物保护单位保护规划等相衔接。
主语或事项与履行记录
-/
def check_bd567fc22f64_15 : Rule :=
  ⟨"编制世界遗产保护管理规划，", .subject, "应当在充分开展世界遗产突出普遍价值评估和社会经济调查的基础上，广泛征求有关部门、专家、社会公众和利益相关者的意见，并与已依法批准的国土空间规划、历史文化保护规划以及自然保护地保护规划、文物保护单位保护规划等相衔接"⟩
theorem rule_bd567fc22f64_15 (e : Evidence) :
    review check_bd567fc22f64_15 e = .supports ↔ e.scope check_bd567fc22f64_15.lead = .yes ∧
      e.subject check_bd567fc22f64_15.lead = .yes ∧ frameMatches check_bd567fc22f64_15 e = .yes ∧ e.excepted = .no ∧
      found check_bd567fc22f64_15 e true = true ∧ found check_bd567fc22f64_15 e false = false :=
  support_iff check_bd567fc22f64_15 e
example : tests check_bd567fc22f64_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四条（节选）　常务委员会审议议案、决定事项，应当坚持民主集中制原则，充分发扬民主，集体行使职权。
主语或事项与履行记录
-/
def check_ccd1be703674_4 : Rule :=
  ⟨"常务委员会审议议案、决定事项，", .subject, "应当坚持民主集中制原则，充分发扬民主，集体行使职权"⟩
theorem rule_ccd1be703674_4 (e : Evidence) :
    review check_ccd1be703674_4 e = .supports ↔ e.scope check_ccd1be703674_4.lead = .yes ∧
      e.subject check_ccd1be703674_4.lead = .yes ∧ frameMatches check_ccd1be703674_4 e = .yes ∧ e.excepted = .no ∧
      found check_ccd1be703674_4 e true = true ∧ found check_ccd1be703674_4 e false = false :=
  support_iff check_ccd1be703674_4 e
example : tests check_ccd1be703674_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十一条（节选）　提出议案的机关，有关的专门委员会，常务委员会的有关办事机构和工作机构，应当对列入常务委员会会议议程的议案，提供有关的资料。
主语或事项与履行记录
-/
def check_ccd1be703674_21 : Rule :=
  ⟨"提出议案的机关，有关的专门委员会，常务委员会的有关办事机构和工作机构，", .subject, "应当对列入常务委员会会议议程的议案，提供有关的资料"⟩
theorem rule_ccd1be703674_21 (e : Evidence) :
    review check_ccd1be703674_21 e = .supports ↔ e.scope check_ccd1be703674_21.lead = .yes ∧
      e.subject check_ccd1be703674_21.lead = .yes ∧ frameMatches check_ccd1be703674_21 e = .yes ∧ e.excepted = .no ∧
      found check_ccd1be703674_21 e true = true ∧ found check_ccd1be703674_21 e false = false :=
  support_iff check_ccd1be703674_21 e
example : tests check_ccd1be703674_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十六条（节选）　代表在省人民代表大会各种会议上的发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_9e9f764b8b56_66 : Rule :=
  ⟨"代表在省人民代表大会各种会议上的发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_9e9f764b8b56_66 (e : Evidence) :
    review check_9e9f764b8b56_66 e = .supports ↔ e.scope check_9e9f764b8b56_66.lead = .yes ∧
      e.subject check_9e9f764b8b56_66.lead = .yes ∧ frameMatches check_9e9f764b8b56_66 e = .yes ∧ e.excepted = .no ∧
      found check_9e9f764b8b56_66 e true = true ∧ found check_9e9f764b8b56_66 e false = false :=
  support_iff check_9e9f764b8b56_66 e
example : tests check_9e9f764b8b56_66 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十条（节选）　设置行政性、事业性收费项目，必须以法律、法规、国务院或省人民政府的规定为依据，严格履行申报、审批手续。
主语或事项与履行记录
-/
def check_b18bf3acba7a_20 : Rule :=
  ⟨"设置行政性、事业性收费项目，", .subject, "必须以法律、法规、国务院或省人民政府的规定为依据，严格履行申报、审批手续"⟩
theorem rule_b18bf3acba7a_20 (e : Evidence) :
    review check_b18bf3acba7a_20 e = .supports ↔ e.scope check_b18bf3acba7a_20.lead = .yes ∧
      e.subject check_b18bf3acba7a_20.lead = .yes ∧ frameMatches check_b18bf3acba7a_20 e = .yes ∧ e.excepted = .no ∧
      found check_b18bf3acba7a_20 e true = true ∧ found check_b18bf3acba7a_20 e false = false :=
  support_iff check_b18bf3acba7a_20 e
example : tests check_b18bf3acba7a_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第七条（节选）　供销合作社联合社应当加强与成员社的联合合作，为成员社服务、为基层供销合作社服务，建立成员社对联合社的工作评价机制，完善联合社对成员社的工作考核机制。
主语或事项与履行记录
-/
def check_cb02cc99a150_7 : Rule :=
  ⟨"供销合作社联合社", .subject, "应当加强与成员社的联合合作，为成员社服务、为基层供销合作社服务，建立成员社对联合社的工作评价机制，完善联合社对成员社的工作考核机制"⟩
theorem rule_cb02cc99a150_7 (e : Evidence) :
    review check_cb02cc99a150_7 e = .supports ↔ e.scope check_cb02cc99a150_7.lead = .yes ∧
      e.subject check_cb02cc99a150_7.lead = .yes ∧ frameMatches check_cb02cc99a150_7 e = .yes ∧ e.excepted = .no ∧
      found check_cb02cc99a150_7 e true = true ∧ found check_cb02cc99a150_7 e false = false :=
  support_iff check_cb02cc99a150_7 e
example : tests check_cb02cc99a150_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十五条（节选）　供销合作社应当结合实际发展生产合作、供销合作、消费合作、信用合作，充分发挥综合服务平台作用，加强与农村集体经济组织、农民专业合作社以及基层农技推广机构等合作，形成服务农民生产生活的合力。
主语或事项与履行记录
-/
def check_cb02cc99a150_25 : Rule :=
  ⟨"供销合作社", .subject, "应当结合实际发展生产合作、供销合作、消费合作、信用合作，充分发挥综合服务平台作用，加强与农村集体经济组织、农民专业合作社以及基层农技推广机构等合作，形成服务农民生产生活的合力"⟩
theorem rule_cb02cc99a150_25 (e : Evidence) :
    review check_cb02cc99a150_25 e = .supports ↔ e.scope check_cb02cc99a150_25.lead = .yes ∧
      e.subject check_cb02cc99a150_25.lead = .yes ∧ frameMatches check_cb02cc99a150_25 e = .yes ∧ e.excepted = .no ∧
      found check_cb02cc99a150_25 e true = true ∧ found check_cb02cc99a150_25 e false = false :=
  support_iff check_cb02cc99a150_25 e
example : tests check_cb02cc99a150_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十三条（节选）　政府设立的公共图书馆选址应当位于人口相对集中、环境安静、交通便利、符合安全卫生和环保标准、市政配套设施良好的区域。
主语或事项与履行记录
-/
def check_34b61cae5968_23 : Rule :=
  ⟨"政府设立的公共图书馆选址", .subject, "应当位于人口相对集中、环境安静、交通便利、符合安全卫生和环保标准、市政配套设施良好的区域"⟩
theorem rule_34b61cae5968_23 (e : Evidence) :
    review check_34b61cae5968_23 e = .supports ↔ e.scope check_34b61cae5968_23.lead = .yes ∧
      e.subject check_34b61cae5968_23.lead = .yes ∧ frameMatches check_34b61cae5968_23 e = .yes ∧ e.excepted = .no ∧
      found check_34b61cae5968_23 e true = true ∧ found check_34b61cae5968_23 e false = false :=
  support_iff check_34b61cae5968_23 e
example : tests check_34b61cae5968_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十八条（节选）　政府设立的公共图书馆应当通过流动服务设施、自助服务设施等形式，向村（社区）和偏远地区社会公众提供便捷服务。
主语或事项与履行记录
-/
def check_34b61cae5968_48 : Rule :=
  ⟨"政府设立的公共图书馆", .subject, "应当通过流动服务设施、自助服务设施等形式，向村（社区）和偏远地区社会公众提供便捷服务"⟩
theorem rule_34b61cae5968_48 (e : Evidence) :
    review check_34b61cae5968_48 e = .supports ↔ e.scope check_34b61cae5968_48.lead = .yes ∧
      e.subject check_34b61cae5968_48.lead = .yes ∧ frameMatches check_34b61cae5968_48 e = .yes ∧ e.excepted = .no ∧
      found check_34b61cae5968_48 e true = true ∧ found check_34b61cae5968_48 e false = false :=
  support_iff check_34b61cae5968_48 e
example : tests check_34b61cae5968_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第七条（节选）　社会各界应当广泛开展敬老、养老、助老宣传教育，加强养老服务公益性宣传，倡导健康养老理念，传播适合老年人的健身、医养、康养、安全等知识，营造尊重、关心、帮助老年人的老年友好型社会氛围。
主语或事项与履行记录
-/
def check_45cf83735c66_7 : Rule :=
  ⟨"社会各界", .subject, "应当广泛开展敬老、养老、助老宣传教育，加强养老服务公益性宣传，倡导健康养老理念，传播适合老年人的健身、医养、康养、安全等知识，营造尊重、关心、帮助老年人的老年友好型社会氛围"⟩
theorem rule_45cf83735c66_7 (e : Evidence) :
    review check_45cf83735c66_7 e = .supports ↔ e.scope check_45cf83735c66_7.lead = .yes ∧
      e.subject check_45cf83735c66_7.lead = .yes ∧ frameMatches check_45cf83735c66_7 e = .yes ∧ e.excepted = .no ∧
      found check_45cf83735c66_7 e true = true ∧ found check_45cf83735c66_7 e false = false :=
  support_iff check_45cf83735c66_7 e
example : tests check_45cf83735c66_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十条（节选）　农村公路运营应当满足城乡一体、客货并举、运邮结合、资源融合等需要，拓展综合服务功能，提升农村客运和物流服务水平，促进交通运输基本公共服务均等化，推进乡村运输高质量发展。
主语或事项与履行记录
-/
def check_a98e25c936a4_50 : Rule :=
  ⟨"农村公路运营", .subject, "应当满足城乡一体、客货并举、运邮结合、资源融合等需要，拓展综合服务功能，提升农村客运和物流服务水平，促进交通运输基本公共服务均等化，推进乡村运输高质量发展"⟩
theorem rule_a98e25c936a4_50 (e : Evidence) :
    review check_a98e25c936a4_50 e = .supports ↔ e.scope check_a98e25c936a4_50.lead = .yes ∧
      e.subject check_a98e25c936a4_50.lead = .yes ∧ frameMatches check_a98e25c936a4_50 e = .yes ∧ e.excepted = .no ∧
      found check_a98e25c936a4_50 e true = true ∧ found check_a98e25c936a4_50 e false = false :=
  support_iff check_a98e25c936a4_50 e
example : tests check_a98e25c936a4_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第九十条（节选）　省、嘉陵江流域设区的市制定涉及嘉陵江流域保护的地方性法规、政府规章，应当加强与相邻省、直辖市以及相关设区的市在立项、起草、调研、论证和实施等各个环节的沟通与协作，为嘉陵江流域协同保护提供法治保障。
主语或事项与履行记录
-/
def check_2776517efd7d_90 : Rule :=
  ⟨"省、嘉陵江流域设区的市制定涉及嘉陵江流域保护的地方性法规、政府规章，", .subject, "应当加强与相邻省、直辖市以及相关设区的市在立项、起草、调研、论证和实施等各个环节的沟通与协作，为嘉陵江流域协同保护提供法治保障"⟩
theorem rule_2776517efd7d_90 (e : Evidence) :
    review check_2776517efd7d_90 e = .supports ↔ e.scope check_2776517efd7d_90.lead = .yes ∧
      e.subject check_2776517efd7d_90.lead = .yes ∧ frameMatches check_2776517efd7d_90 e = .yes ∧ e.excepted = .no ∧
      found check_2776517efd7d_90 e true = true ∧ found check_2776517efd7d_90 e false = false :=
  support_iff check_2776517efd7d_90 e
example : tests check_2776517efd7d_90 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第十条（节选）　地方各级人民政府及其有关部门、基层群众性自治组织和新闻媒体应当加强土壤污染防治的宣传教育和科学普及，传播生态文明理念，增强公众土壤污染防治意识，提高全民生态文明素养，引导公众依法参与土壤污染防治工作，推动形成绿色低碳发展方式和生活方式。
主语或事项与履行记录
-/
def check_bc2c28dcaf05_10 : Rule :=
  ⟨"地方各级人民政府及其有关部门、基层群众性自治组织和新闻媒体", .subject, "应当加强土壤污染防治的宣传教育和科学普及，传播生态文明理念，增强公众土壤污染防治意识，提高全民生态文明素养，引导公众依法参与土壤污染防治工作，推动形成绿色低碳发展方式和生活方式"⟩
theorem rule_bc2c28dcaf05_10 (e : Evidence) :
    review check_bc2c28dcaf05_10 e = .supports ↔ e.scope check_bc2c28dcaf05_10.lead = .yes ∧
      e.subject check_bc2c28dcaf05_10.lead = .yes ∧ frameMatches check_bc2c28dcaf05_10 e = .yes ∧ e.excepted = .no ∧
      found check_bc2c28dcaf05_10 e true = true ∧ found check_bc2c28dcaf05_10 e false = false :=
  support_iff check_bc2c28dcaf05_10 e
example : tests check_bc2c28dcaf05_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第三十一条（节选）　省人民政府地方金融主管部门和市（州）、县（市、区）人民政府确定的负责地方金融工作的机构应当加强与所在地中央金融管理部门派出机构的信息沟通和协调，提高金融风险防范处置能力。
主语或事项与履行记录
-/
def check_11fdf6b33132_31 : Rule :=
  ⟨"省人民政府地方金融主管部门和市（州）、县（市、区）人民政府确定的负责地方金融工作的机构", .subject, "应当加强与所在地中央金融管理部门派出机构的信息沟通和协调，提高金融风险防范处置能力"⟩
theorem rule_11fdf6b33132_31 (e : Evidence) :
    review check_11fdf6b33132_31 e = .supports ↔ e.scope check_11fdf6b33132_31.lead = .yes ∧
      e.subject check_11fdf6b33132_31.lead = .yes ∧ frameMatches check_11fdf6b33132_31 e = .yes ∧ e.excepted = .no ∧
      found check_11fdf6b33132_31 e true = true ∧ found check_11fdf6b33132_31 e false = false :=
  support_iff check_11fdf6b33132_31 e
example : tests check_11fdf6b33132_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三十二条（节选）　城市、县、镇、乡人民政府制定近期建设规划，应当与国民经济和社会发展规划同步编制，以重要基础设施、公共服务设施和居民保障性住房建设及生态环境保护为重点内容，明确近期建设的时序、发展方向和空间布局，报总体规划审批机关备案。
主语或事项与履行记录
-/
def check_8797dac80494_32 : Rule :=
  ⟨"城市、县、镇、乡人民政府制定近期建设规划，", .subject, "应当与国民经济和社会发展规划同步编制，以重要基础设施、公共服务设施和居民保障性住房建设及生态环境保护为重点内容，明确近期建设的时序、发展方向和空间布局，报总体规划审批机关备案"⟩
theorem rule_8797dac80494_32 (e : Evidence) :
    review check_8797dac80494_32 e = .supports ↔ e.scope check_8797dac80494_32.lead = .yes ∧
      e.subject check_8797dac80494_32.lead = .yes ∧ frameMatches check_8797dac80494_32 e = .yes ∧ e.excepted = .no ∧
      found check_8797dac80494_32 e true = true ∧ found check_8797dac80494_32 e false = false :=
  support_iff check_8797dac80494_32 e
example : tests check_8797dac80494_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十七条（节选）　建设单位或者个人申请办理建设工程规划许可证，应当提交国有建设用地使用权证或者县级以上地方人民政府土地行政主管部门出具的使用土地的证明文件和经依法审定的建设工程设计方案等材料。
主语或事项与履行记录
-/
def check_8797dac80494_47 : Rule :=
  ⟨"建设单位或者个人申请办理建设工程规划许可证，", .subject, "应当提交国有建设用地使用权证或者县级以上地方人民政府土地行政主管部门出具的使用土地的证明文件和经依法审定的建设工程设计方案等材料"⟩
theorem rule_8797dac80494_47 (e : Evidence) :
    review check_8797dac80494_47 e = .supports ↔ e.scope check_8797dac80494_47.lead = .yes ∧
      e.subject check_8797dac80494_47.lead = .yes ∧ frameMatches check_8797dac80494_47 e = .yes ∧ e.excepted = .no ∧
      found check_8797dac80494_47 e true = true ∧ found check_8797dac80494_47 e false = false :=
  support_iff check_8797dac80494_47 e
example : tests check_8797dac80494_47 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十一条（节选）　城市供水工程及供水设施建设，应当依据城市供水专项规划，按照统一管网、合理布局、协调发展的原则组织实施。
主语或事项与履行记录
-/
def check_c9d1e62c7bd2_21 : Rule :=
  ⟨"城市供水工程及供水设施建设，", .subject, "应当依据城市供水专项规划，按照统一管网、合理布局、协调发展的原则组织实施"⟩
theorem rule_c9d1e62c7bd2_21 (e : Evidence) :
    review check_c9d1e62c7bd2_21 e = .supports ↔ e.scope check_c9d1e62c7bd2_21.lead = .yes ∧
      e.subject check_c9d1e62c7bd2_21.lead = .yes ∧ frameMatches check_c9d1e62c7bd2_21 e = .yes ∧ e.excepted = .no ∧
      found check_c9d1e62c7bd2_21 e true = true ∧ found check_c9d1e62c7bd2_21 e false = false :=
  support_iff check_c9d1e62c7bd2_21 e
example : tests check_c9d1e62c7bd2_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三十条（节选）　废票应当计入选票总数。
主语或事项与履行记录
-/
def check_460ad363fe79_30 : Rule :=
  ⟨"废票", .subject, "应当计入选票总数"⟩
theorem rule_460ad363fe79_30 (e : Evidence) :
    review check_460ad363fe79_30 e = .supports ↔ e.scope check_460ad363fe79_30.lead = .yes ∧
      e.subject check_460ad363fe79_30.lead = .yes ∧ frameMatches check_460ad363fe79_30 e = .yes ∧ e.excepted = .no ∧
      found check_460ad363fe79_30 e true = true ∧ found check_460ad363fe79_30 e false = false :=
  support_iff check_460ad363fe79_30 e
example : tests check_460ad363fe79_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第四十三条（节选）　补选居民委员会成员，应当按照本条例规定的选举程序和方法进行。
主语或事项与履行记录
-/
def check_460ad363fe79_43 : Rule :=
  ⟨"补选居民委员会成员，", .subject, "应当按照本条例规定的选举程序和方法进行"⟩
theorem rule_460ad363fe79_43 (e : Evidence) :
    review check_460ad363fe79_43 e = .supports ↔ e.scope check_460ad363fe79_43.lead = .yes ∧
      e.subject check_460ad363fe79_43.lead = .yes ∧ frameMatches check_460ad363fe79_43 e = .yes ∧ e.excepted = .no ∧
      found check_460ad363fe79_43 e true = true ∧ found check_460ad363fe79_43 e false = false :=
  support_iff check_460ad363fe79_43 e
example : tests check_460ad363fe79_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十五条（节选）　有条件的城市，河湖景观、城镇园林绿化、环卫和车辆冲洗等行业应当使用中水。
主语或事项与履行记录
-/
def check_54a1352e089c_35 : Rule :=
  ⟨"有条件的城市，河湖景观、城镇园林绿化、环卫和车辆冲洗等行业", .subject, "应当使用中水"⟩
theorem rule_54a1352e089c_35 (e : Evidence) :
    review check_54a1352e089c_35 e = .supports ↔ e.scope check_54a1352e089c_35.lead = .yes ∧
      e.subject check_54a1352e089c_35.lead = .yes ∧ frameMatches check_54a1352e089c_35 e = .yes ∧ e.excepted = .no ∧
      found check_54a1352e089c_35 e true = true ∧ found check_54a1352e089c_35 e false = false :=
  support_iff check_54a1352e089c_35 e
example : tests check_54a1352e089c_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十八条（节选）　在天然林保护范围内设立木材加工厂，必须经省林业主管部门审查批准，依法办理登记注册手续。
主语或事项与履行记录
-/
def check_0b15e21c1158_28 : Rule :=
  ⟨"在天然林保护范围内设立木材加工厂，", .subject, "必须经省林业主管部门审查批准，依法办理登记注册手续"⟩
theorem rule_0b15e21c1158_28 (e : Evidence) :
    review check_0b15e21c1158_28 e = .supports ↔ e.scope check_0b15e21c1158_28.lead = .yes ∧
      e.subject check_0b15e21c1158_28.lead = .yes ∧ frameMatches check_0b15e21c1158_28 e = .yes ∧ e.excepted = .no ∧
      found check_0b15e21c1158_28 e true = true ∧ found check_0b15e21c1158_28 e false = false :=
  support_iff check_0b15e21c1158_28 e
example : tests check_0b15e21c1158_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十九条（节选）　建设工程承包方应当加强安全技术管理，落实安全技术措施，加强安全技术培训、考核，严格安全纪律和安全教育。
主语或事项与履行记录
-/
def check_c7d575a98049_49 : Rule :=
  ⟨"建设工程承包方", .subject, "应当加强安全技术管理，落实安全技术措施，加强安全技术培训、考核，严格安全纪律和安全教育"⟩
theorem rule_c7d575a98049_49 (e : Evidence) :
    review check_c7d575a98049_49 e = .supports ↔ e.scope check_c7d575a98049_49.lead = .yes ∧
      e.subject check_c7d575a98049_49.lead = .yes ∧ frameMatches check_c7d575a98049_49 e = .yes ∧ e.excepted = .no ∧
      found check_c7d575a98049_49 e true = true ∧ found check_c7d575a98049_49 e false = false :=
  support_iff check_c7d575a98049_49 e
example : tests check_c7d575a98049_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第九条（节选）　志愿者应当具有与其所从事的志愿服务活动相适应的民事行为能力。
主语或事项与履行记录
-/
def check_1daca8618902_9 : Rule :=
  ⟨"志愿者", .subject, "应当具有与其所从事的志愿服务活动相适应的民事行为能力"⟩
theorem rule_1daca8618902_9 (e : Evidence) :
    review check_1daca8618902_9 e = .supports ↔ e.scope check_1daca8618902_9.lead = .yes ∧
      e.subject check_1daca8618902_9.lead = .yes ∧ frameMatches check_1daca8618902_9 e = .yes ∧ e.excepted = .no ∧
      found check_1daca8618902_9 e true = true ∧ found check_1daca8618902_9 e false = false :=
  support_iff check_1daca8618902_9 e
example : tests check_1daca8618902_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三十三条（节选）　旅游业发展应当立足把文化和旅游资源优势转化为发展优势，因地制宜推进全省旅游发展，提升文化影响力和旅游吸引力，建设高品质生活宜居地、休闲旅游胜地和重要旅游目的地。
主语或事项与履行记录
-/
def check_c49cfdfca5ba_33 : Rule :=
  ⟨"旅游业发展", .subject, "应当立足把文化和旅游资源优势转化为发展优势，因地制宜推进全省旅游发展，提升文化影响力和旅游吸引力，建设高品质生活宜居地、休闲旅游胜地和重要旅游目的地"⟩
theorem rule_c49cfdfca5ba_33 (e : Evidence) :
    review check_c49cfdfca5ba_33 e = .supports ↔ e.scope check_c49cfdfca5ba_33.lead = .yes ∧
      e.subject check_c49cfdfca5ba_33.lead = .yes ∧ frameMatches check_c49cfdfca5ba_33 e = .yes ∧ e.excepted = .no ∧
      found check_c49cfdfca5ba_33 e true = true ∧ found check_c49cfdfca5ba_33 e false = false :=
  support_iff check_c49cfdfca5ba_33 e
example : tests check_c49cfdfca5ba_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第三十四条（节选）　旅游业发展应当对接国际标准，体现中国特色，凸显巴蜀文化，丰富国际旅游产品和服务供给，增强四川旅游和巴蜀文化国际影响力，打造世界重要旅游目的地。
主语或事项与履行记录
-/
def check_c49cfdfca5ba_34 : Rule :=
  ⟨"旅游业发展", .subject, "应当对接国际标准，体现中国特色，凸显巴蜀文化，丰富国际旅游产品和服务供给，增强四川旅游和巴蜀文化国际影响力，打造世界重要旅游目的地"⟩
theorem rule_c49cfdfca5ba_34 (e : Evidence) :
    review check_c49cfdfca5ba_34 e = .supports ↔ e.scope check_c49cfdfca5ba_34.lead = .yes ∧
      e.subject check_c49cfdfca5ba_34.lead = .yes ∧ frameMatches check_c49cfdfca5ba_34 e = .yes ∧ e.excepted = .no ∧
      found check_c49cfdfca5ba_34 e true = true ∧ found check_c49cfdfca5ba_34 e false = false :=
  support_iff check_c49cfdfca5ba_34 e
example : tests check_c49cfdfca5ba_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第十四条（节选）　村民委员会研究村务公开工作，村务公开监督小组成员应当列席会议。
主语或事项与履行记录
-/
def check_818dbe345820_14 : Rule :=
  ⟨"村民委员会研究村务公开工作，村务公开监督小组成员", .subject, "应当列席会议"⟩
theorem rule_818dbe345820_14 (e : Evidence) :
    review check_818dbe345820_14 e = .supports ↔ e.scope check_818dbe345820_14.lead = .yes ∧
      e.subject check_818dbe345820_14.lead = .yes ∧ frameMatches check_818dbe345820_14 e = .yes ∧ e.excepted = .no ∧
      found check_818dbe345820_14 e true = true ∧ found check_818dbe345820_14 e false = false :=
  support_iff check_818dbe345820_14 e
example : tests check_818dbe345820_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十一条（节选）　村民委员会换届选举前，由县级人民政府农业农村部门、财政部门或者乡、民族乡、镇人民政府负责组织开展村民委员会成员离任经济责任审计，审计结果应当在推选村民选举委员会之前张榜公布。
主语或事项与履行记录
-/
def check_68b2532774be_11 : Rule :=
  ⟨"村民委员会换届选举前，由县级人民政府农业农村部门、财政部门或者乡、民族乡、镇人民政府负责组织开展村民委员会成员离任经济责任审计，审计结果", .subject, "应当在推选村民选举委员会之前张榜公布"⟩
theorem rule_68b2532774be_11 (e : Evidence) :
    review check_68b2532774be_11 e = .supports ↔ e.scope check_68b2532774be_11.lead = .yes ∧
      e.subject check_68b2532774be_11.lead = .yes ∧ frameMatches check_68b2532774be_11 e = .yes ∧ e.excepted = .no ∧
      found check_68b2532774be_11 e true = true ∧ found check_68b2532774be_11 e false = false :=
  support_iff check_68b2532774be_11 e
example : tests check_68b2532774be_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三十二条（节选）　废票应当计入选票总数。
主语或事项与履行记录
-/
def check_68b2532774be_32 : Rule :=
  ⟨"废票", .subject, "应当计入选票总数"⟩
theorem rule_68b2532774be_32 (e : Evidence) :
    review check_68b2532774be_32 e = .supports ↔ e.scope check_68b2532774be_32.lead = .yes ∧
      e.subject check_68b2532774be_32.lead = .yes ∧ frameMatches check_68b2532774be_32 e = .yes ∧ e.excepted = .no ∧
      found check_68b2532774be_32 e true = true ∧ found check_68b2532774be_32 e false = false :=
  support_iff check_68b2532774be_32 e
example : tests check_68b2532774be_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第四十五条（节选）　补选村民委员会成员，应当按照本条例规定的选举程序和方法进行。
主语或事项与履行记录
-/
def check_68b2532774be_45 : Rule :=
  ⟨"补选村民委员会成员，", .subject, "应当按照本条例规定的选举程序和方法进行"⟩
theorem rule_68b2532774be_45 (e : Evidence) :
    review check_68b2532774be_45 e = .supports ↔ e.scope check_68b2532774be_45.lead = .yes ∧
      e.subject check_68b2532774be_45.lead = .yes ∧ frameMatches check_68b2532774be_45 e = .yes ∧ e.excepted = .no ∧
      found check_68b2532774be_45 e true = true ∧ found check_68b2532774be_45 e false = false :=
  support_iff check_68b2532774be_45 e
example : tests check_68b2532774be_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第三十六条（节选）　地方各级人民政府及其有关部门（单位）应当创新方式方法，在青少年中广泛开展民族团结进步教育实践活动，团结、凝聚、带领青少年积极投身民族团结进步事业，促进各民族青少年在相互帮助、相互学习中共同成长。
主语或事项与履行记录
-/
def check_3442ad3a94db_36 : Rule :=
  ⟨"地方各级人民政府及其有关部门（单位）", .subject, "应当创新方式方法，在青少年中广泛开展民族团结进步教育实践活动，团结、凝聚、带领青少年积极投身民族团结进步事业，促进各民族青少年在相互帮助、相互学习中共同成长"⟩
theorem rule_3442ad3a94db_36 (e : Evidence) :
    review check_3442ad3a94db_36 e = .supports ↔ e.scope check_3442ad3a94db_36.lead = .yes ∧
      e.subject check_3442ad3a94db_36.lead = .yes ∧ frameMatches check_3442ad3a94db_36 e = .yes ∧ e.excepted = .no ∧
      found check_3442ad3a94db_36 e true = true ∧ found check_3442ad3a94db_36 e false = false :=
  support_iff check_3442ad3a94db_36 e
example : tests check_3442ad3a94db_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第六十二条（节选）　省、自治州制定涉及泸沽湖保护的地方性法规、政府规章等，应当在立项、起草、调研、论证和实施等各个环节加强与云南省、丽江市的沟通与协作，为协同保护泸沽湖提供法治保障。
主语或事项与履行记录
-/
def check_1c156a77d699_62 : Rule :=
  ⟨"省、自治州制定涉及泸沽湖保护的地方性法规、政府规章等，", .subject, "应当在立项、起草、调研、论证和实施等各个环节加强与云南省、丽江市的沟通与协作，为协同保护泸沽湖提供法治保障"⟩
theorem rule_1c156a77d699_62 (e : Evidence) :
    review check_1c156a77d699_62 e = .supports ↔ e.scope check_1c156a77d699_62.lead = .yes ∧
      e.subject check_1c156a77d699_62.lead = .yes ∧ frameMatches check_1c156a77d699_62 e = .yes ∧ e.excepted = .no ∧
      found check_1c156a77d699_62 e true = true ∧ found check_1c156a77d699_62 e false = false :=
  support_iff check_1c156a77d699_62 e
example : tests check_1c156a77d699_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十一条（节选）　消费者进行投诉、申诉，应当真实、客观，依法行使各项权利。
主语或事项与履行记录
-/
def check_4ba3cd5029e6_11 : Rule :=
  ⟨"消费者进行投诉、申诉，", .subject, "应当真实、客观，依法行使各项权利"⟩
theorem rule_4ba3cd5029e6_11 (e : Evidence) :
    review check_4ba3cd5029e6_11 e = .supports ↔ e.scope check_4ba3cd5029e6_11.lead = .yes ∧
      e.subject check_4ba3cd5029e6_11.lead = .yes ∧ frameMatches check_4ba3cd5029e6_11 e = .yes ∧ e.excepted = .no ∧
      found check_4ba3cd5029e6_11 e true = true ∧ found check_4ba3cd5029e6_11 e false = false :=
  support_iff check_4ba3cd5029e6_11 e
example : tests check_4ba3cd5029e6_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第十二条（节选）　新建、改建、扩建新型基础设施重大工程以及机场、车站、出入境口岸、港口、邮政枢纽、电信枢纽、海关等国家规定的其他涉及国家安全事项的建设项目，省、市（州）人民政府发展改革、自然资源、住房城乡建设等部门应当充分考虑国家安全因素，按规定征求国家安全机关的意见。
主语或事项与履行记录
-/
def check_728a3ac85c09_12 : Rule :=
  ⟨"新建、改建、扩建新型基础设施重大工程以及机场、车站、出入境口岸、港口、邮政枢纽、电信枢纽、海关等国家规定的其他涉及国家安全事项的建设项目，省、市（州）人民政府发展改革、自然资源、住房城乡建设等部门", .subject, "应当充分考虑国家安全因素，按规定征求国家安全机关的意见"⟩
theorem rule_728a3ac85c09_12 (e : Evidence) :
    review check_728a3ac85c09_12 e = .supports ↔ e.scope check_728a3ac85c09_12.lead = .yes ∧
      e.subject check_728a3ac85c09_12.lead = .yes ∧ frameMatches check_728a3ac85c09_12 e = .yes ∧ e.excepted = .no ∧
      found check_728a3ac85c09_12 e true = true ∧ found check_728a3ac85c09_12 e false = false :=
  support_iff check_728a3ac85c09_12 e
example : tests check_728a3ac85c09_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第二十四条（节选）　依法设立的新区、开发区等特定区域管理机构，应当按照其管理权限，加强与其所在地市（州）国家安全机关的协作，做好涉及国家安全事项的建设项目管理工作。
主语或事项与履行记录
-/
def check_728a3ac85c09_24 : Rule :=
  ⟨"依法设立的新区、开发区等特定区域管理机构，", .subject, "应当按照其管理权限，加强与其所在地市（州）国家安全机关的协作，做好涉及国家安全事项的建设项目管理工作"⟩
theorem rule_728a3ac85c09_24 (e : Evidence) :
    review check_728a3ac85c09_24 e = .supports ↔ e.scope check_728a3ac85c09_24.lead = .yes ∧
      e.subject check_728a3ac85c09_24.lead = .yes ∧ frameMatches check_728a3ac85c09_24 e = .yes ∧ e.excepted = .no ∧
      found check_728a3ac85c09_24 e true = true ∧ found check_728a3ac85c09_24 e false = false :=
  support_iff check_728a3ac85c09_24 e
example : tests check_728a3ac85c09_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十四条（节选）　物业服务收费标准应当保持相对稳定。
主语或事项与履行记录
-/
def check_c3961b007c34_64 : Rule :=
  ⟨"物业服务收费标准", .subject, "应当保持相对稳定"⟩
theorem rule_c3961b007c34_64 (e : Evidence) :
    review check_c3961b007c34_64 e = .supports ↔ e.scope check_c3961b007c34_64.lead = .yes ∧
      e.subject check_c3961b007c34_64.lead = .yes ∧ frameMatches check_c3961b007c34_64 e = .yes ∧ e.excepted = .no ∧
      found check_c3961b007c34_64 e true = true ∧ found check_c3961b007c34_64 e false = false :=
  support_iff check_c3961b007c34_64 e
example : tests check_c3961b007c34_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第三十条（节选）　地方各级人民政府及其有关部门在行政许可、资质等级评定、政府采购、政府投资工程招投标、财政资金补助、日常监督管理、表彰奖励、国家工作人员招录等工作中，应当按照法律、法规和国家有关规定查询使用社会信用信息。
主语或事项与履行记录
-/
def check_cce8bf4aba01_30 : Rule :=
  ⟨"地方各级人民政府及其有关部门在行政许可、资质等级评定、政府采购、政府投资工程招投标、财政资金补助、日常监督管理、表彰奖励、国家工作人员招录等工作中，", .subject, "应当按照法律、法规和国家有关规定查询使用社会信用信息"⟩
theorem rule_cce8bf4aba01_30 (e : Evidence) :
    review check_cce8bf4aba01_30 e = .supports ↔ e.scope check_cce8bf4aba01_30.lead = .yes ∧
      e.subject check_cce8bf4aba01_30.lead = .yes ∧ frameMatches check_cce8bf4aba01_30 e = .yes ∧ e.excepted = .no ∧
      found check_cce8bf4aba01_30 e true = true ∧ found check_cce8bf4aba01_30 e false = false :=
  support_iff check_cce8bf4aba01_30 e
example : tests check_cce8bf4aba01_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三条（节选）　纠纷多元化解工作，应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，完善和解、调解、仲裁、行政裁决、行政复议、诉讼等纠纷解决途径相互衔接、协调联动的工作机制，及时有效预防和化解各类纠纷。
主语或事项与履行记录
-/
def check_626c251a338b_3 : Rule :=
  ⟨"纠纷多元化解工作，", .subject, "应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，完善和解、调解、仲裁、行政裁决、行政复议、诉讼等纠纷解决途径相互衔接、协调联动的工作机制，及时有效预防和化解各类纠纷"⟩
theorem rule_626c251a338b_3 (e : Evidence) :
    review check_626c251a338b_3 e = .supports ↔ e.scope check_626c251a338b_3.lead = .yes ∧
      e.subject check_626c251a338b_3.lead = .yes ∧ frameMatches check_626c251a338b_3 e = .yes ∧ e.excepted = .no ∧
      found check_626c251a338b_3 e true = true ∧ found check_626c251a338b_3 e false = false :=
  support_iff check_626c251a338b_3 e
example : tests check_626c251a338b_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第二十条（节选）　在建设控制地带内进行工程建设，应当确保建设的规模、体量、风格、色调与红色资源的历史风貌相协调。
主语或事项与履行记录
-/
def check_0896c3aaf8a9_20 : Rule :=
  ⟨"在建设控制地带内进行工程建设，", .subject, "应当确保建设的规模、体量、风格、色调与红色资源的历史风貌相协调"⟩
theorem rule_0896c3aaf8a9_20 (e : Evidence) :
    review check_0896c3aaf8a9_20 e = .supports ↔ e.scope check_0896c3aaf8a9_20.lead = .yes ∧
      e.subject check_0896c3aaf8a9_20.lead = .yes ∧ frameMatches check_0896c3aaf8a9_20 e = .yes ∧ e.excepted = .no ∧
      found check_0896c3aaf8a9_20 e true = true ∧ found check_0896c3aaf8a9_20 e false = false :=
  support_iff check_0896c3aaf8a9_20 e
example : tests check_0896c3aaf8a9_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第十四条（节选）　搜集、整理统计资料，应当以周期性普查为基础，以经常性抽样调查为主体，综合运用全面调查、重点调查等方法，并充分利用行政记录等资料。
主语或事项与履行记录
-/
def check_931a7814ace7_14 : Rule :=
  ⟨"搜集、整理统计资料，", .subject, "应当以周期性普查为基础，以经常性抽样调查为主体，综合运用全面调查、重点调查等方法，并充分利用行政记录等资料"⟩
theorem rule_931a7814ace7_14 (e : Evidence) :
    review check_931a7814ace7_14 e = .supports ↔ e.scope check_931a7814ace7_14.lead = .yes ∧
      e.subject check_931a7814ace7_14.lead = .yes ∧ frameMatches check_931a7814ace7_14 e = .yes ∧ e.excepted = .no ∧
      found check_931a7814ace7_14 e true = true ∧ found check_931a7814ace7_14 e false = false :=
  support_iff check_931a7814ace7_14 e
example : tests check_931a7814ace7_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十一条（节选）　老年人应当自尊、自立、自强，遵纪守法，履行法定义务。
主语或事项与履行记录
-/
def check_8a406e4094cf_11 : Rule :=
  ⟨"老年人", .subject, "应当自尊、自立、自强，遵纪守法，履行法定义务"⟩
theorem rule_8a406e4094cf_11 (e : Evidence) :
    review check_8a406e4094cf_11 e = .supports ↔ e.scope check_8a406e4094cf_11.lead = .yes ∧
      e.subject check_8a406e4094cf_11.lead = .yes ∧ frameMatches check_8a406e4094cf_11 e = .yes ∧ e.excepted = .no ∧
      found check_8a406e4094cf_11 e true = true ∧ found check_8a406e4094cf_11 e false = false :=
  support_iff check_8a406e4094cf_11 e
example : tests check_8a406e4094cf_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十二条（节选）　老年人养老以居家为基础，家庭成员应当尊重、关心和照料老年人。
主语或事项与履行记录
-/
def check_8a406e4094cf_12 : Rule :=
  ⟨"老年人养老以居家为基础，家庭成员", .subject, "应当尊重、关心和照料老年人"⟩
theorem rule_8a406e4094cf_12 (e : Evidence) :
    review check_8a406e4094cf_12 e = .supports ↔ e.scope check_8a406e4094cf_12.lead = .yes ∧
      e.subject check_8a406e4094cf_12.lead = .yes ∧ frameMatches check_8a406e4094cf_12 e = .yes ∧ e.excepted = .no ∧
      found check_8a406e4094cf_12 e true = true ∧ found check_8a406e4094cf_12 e false = false :=
  support_iff check_8a406e4094cf_12 e
example : tests check_8a406e4094cf_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十五条（节选）　赡养人应当保障老年人的衣、食、住、医、行等基本生活需求。
主语或事项与履行记录
-/
def check_8a406e4094cf_15 : Rule :=
  ⟨"赡养人", .subject, "应当保障老年人的衣、食、住、医、行等基本生活需求"⟩
theorem rule_8a406e4094cf_15 (e : Evidence) :
    review check_8a406e4094cf_15 e = .supports ↔ e.scope check_8a406e4094cf_15.lead = .yes ∧
      e.subject check_8a406e4094cf_15.lead = .yes ∧ frameMatches check_8a406e4094cf_15 e = .yes ∧ e.excepted = .no ∧
      found check_8a406e4094cf_15 e true = true ∧ found check_8a406e4094cf_15 e false = false :=
  support_iff check_8a406e4094cf_15 e
example : tests check_8a406e4094cf_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十二条（节选）　成都市、资阳市以及水源所在地的县（市、区）、乡（镇）人民政府应当把改善农村人居环境作为城乡环境综合治理的重要内容，加强农村垃圾治理、污水治理、厕所改造、农业废弃物处理和资源化利用以及村容村貌提升等农村环境整治工作，组织农业农村、生态环境、水行政等有关主管部门按照职责对农村人居环境进行规划、建设、治理、管护和监督。
主语或事项与履行记录
-/
def check_e9444439b58a_22 : Rule :=
  ⟨"成都市、资阳市以及水源所在地的县（市、区）、乡（镇）人民政府", .subject, "应当把改善农村人居环境作为城乡环境综合治理的重要内容，加强农村垃圾治理、污水治理、厕所改造、农业废弃物处理和资源化利用以及村容村貌提升等农村环境整治工作，组织农业农村、生态环境、水行政等有关主管部门按照职责对农村人居环境进行规划、建设、治理、管护和监督"⟩
theorem rule_e9444439b58a_22 (e : Evidence) :
    review check_e9444439b58a_22 e = .supports ↔ e.scope check_e9444439b58a_22.lead = .yes ∧
      e.subject check_e9444439b58a_22.lead = .yes ∧ frameMatches check_e9444439b58a_22 e = .yes ∧ e.excepted = .no ∧
      found check_e9444439b58a_22 e true = true ∧ found check_e9444439b58a_22 e false = false :=
  support_iff check_e9444439b58a_22 e
set_option maxRecDepth 4096 in
example : tests check_e9444439b58a_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十四条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府应当在保护区的库岸岸线和溪流入库口等重要区域组织建设生态治理工程，采取治理措施，拦截陆域面源污染，净化入库溪流水质。
主语或事项与履行记录
-/
def check_e9444439b58a_24 : Rule :=
  ⟨"成都市、资阳市以及水源所在地的县（市、区）人民政府", .subject, "应当在保护区的库岸岸线和溪流入库口等重要区域组织建设生态治理工程，采取治理措施，拦截陆域面源污染，净化入库溪流水质"⟩
theorem rule_e9444439b58a_24 (e : Evidence) :
    review check_e9444439b58a_24 e = .supports ↔ e.scope check_e9444439b58a_24.lead = .yes ∧
      e.subject check_e9444439b58a_24.lead = .yes ∧ frameMatches check_e9444439b58a_24 e = .yes ∧ e.excepted = .no ∧
      found check_e9444439b58a_24 e true = true ∧ found check_e9444439b58a_24 e false = false :=
  support_iff check_e9444439b58a_24 e
example : tests check_e9444439b58a_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第十二条（节选）　自然保护区的撤销及其性质、类型、范围、界线等的调整或者改变，应当报经原批准建立自然保护区的人民政府批准。
主语或事项与履行记录
-/
def check_b90efb018fd0_12 : Rule :=
  ⟨"自然保护区的撤销及其性质、类型、范围、界线等的调整或者改变，", .subject, "应当报经原批准建立自然保护区的人民政府批准"⟩
theorem rule_b90efb018fd0_12 (e : Evidence) :
    review check_b90efb018fd0_12 e = .supports ↔ e.scope check_b90efb018fd0_12.lead = .yes ∧
      e.subject check_b90efb018fd0_12.lead = .yes ∧ frameMatches check_b90efb018fd0_12 e = .yes ∧ e.excepted = .no ∧
      found check_b90efb018fd0_12 e true = true ∧ found check_b90efb018fd0_12 e false = false :=
  support_iff check_b90efb018fd0_12 e
example : tests check_b90efb018fd0_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第十二条（节选）　各单位建立的最高计量标准器具，应当依法持有计量行政部门颁发的考核合格证。
主语或事项与履行记录
-/
def check_1cb93e0d50bb_12 : Rule :=
  ⟨"各单位建立的最高计量标准器具，", .subject, "应当依法持有计量行政部门颁发的考核合格证"⟩
theorem rule_1cb93e0d50bb_12 (e : Evidence) :
    review check_1cb93e0d50bb_12 e = .supports ↔ e.scope check_1cb93e0d50bb_12.lead = .yes ∧
      e.subject check_1cb93e0d50bb_12.lead = .yes ∧ frameMatches check_1cb93e0d50bb_12 e = .yes ∧ e.excepted = .no ∧
      found check_1cb93e0d50bb_12 e true = true ∧ found check_1cb93e0d50bb_12 e false = false :=
  support_iff check_1cb93e0d50bb_12 e
example : tests check_1cb93e0d50bb_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第十八条（节选）　民用运输机场应当拓展通用航空服务功能，建设通用航空功能区。
主语或事项与履行记录
-/
def check_1cce285f864f_18 : Rule :=
  ⟨"民用运输机场", .subject, "应当拓展通用航空服务功能，建设通用航空功能区"⟩
theorem rule_1cce285f864f_18 (e : Evidence) :
    review check_1cce285f864f_18 e = .supports ↔ e.scope check_1cce285f864f_18.lead = .yes ∧
      e.subject check_1cce285f864f_18.lead = .yes ∧ frameMatches check_1cce285f864f_18 e = .yes ∧ e.excepted = .no ∧
      found check_1cce285f864f_18 e true = true ∧ found check_1cce285f864f_18 e false = false :=
  support_iff check_1cce285f864f_18 e
example : tests check_1cce285f864f_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第二十六条（节选）　用户交寄邮件，应当清楚、准确填写收件人姓名、地址和邮政编码。
主语或事项与履行记录
-/
def check_128215ca4c03_26 : Rule :=
  ⟨"用户交寄邮件，", .subject, "应当清楚、准确填写收件人姓名、地址和邮政编码"⟩
theorem rule_128215ca4c03_26 (e : Evidence) :
    review check_128215ca4c03_26 e = .supports ↔ e.scope check_128215ca4c03_26.lead = .yes ∧
      e.subject check_128215ca4c03_26.lead = .yes ∧ frameMatches check_128215ca4c03_26 e = .yes ∧ e.excepted = .no ∧
      found check_128215ca4c03_26 e true = true ∧ found check_128215ca4c03_26 e false = false :=
  support_iff check_128215ca4c03_26 e
example : tests check_128215ca4c03_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第十三条（节选）　铁路建设工程与道路、水利、电力、通信、石油、燃气等建设工程相遇的，建设工程双方应当协商签订安全管理协议，确定施工作业方案，指派专门人员现场监督、指导对方施工。
前件与履行记录
-/
def check_48c372b2187b_13 : Rule :=
  ⟨"铁路建设工程与道路、水利、电力、通信、石油、燃气等建设工程相遇的，建设工程双方", .condition, "应当协商签订安全管理协议，确定施工作业方案，指派专门人员现场监督、指导对方施工"⟩
theorem rule_48c372b2187b_13 (e : Evidence) :
    review check_48c372b2187b_13 e = .supports ↔ e.scope check_48c372b2187b_13.lead = .yes ∧
      e.subject check_48c372b2187b_13.lead = .yes ∧ frameMatches check_48c372b2187b_13 e = .yes ∧ e.excepted = .no ∧
      found check_48c372b2187b_13 e true = true ∧ found check_48c372b2187b_13 e false = false :=
  support_iff check_48c372b2187b_13 e
example : tests check_48c372b2187b_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十三条（节选）　在国家级风景名胜区内修建符合风景名胜区规划要求的索道、缆车等重大建设项目的选址方案，应当报省人民政府林业草原主管部门核准。
主语或事项与履行记录
-/
def check_176ca4b79cef_33 : Rule :=
  ⟨"在国家级风景名胜区内修建符合风景名胜区规划要求的索道、缆车等重大建设项目的选址方案，", .subject, "应当报省人民政府林业草原主管部门核准"⟩
theorem rule_176ca4b79cef_33 (e : Evidence) :
    review check_176ca4b79cef_33 e = .supports ↔ e.scope check_176ca4b79cef_33.lead = .yes ∧
      e.subject check_176ca4b79cef_33.lead = .yes ∧ frameMatches check_176ca4b79cef_33 e = .yes ∧ e.excepted = .no ∧
      found check_176ca4b79cef_33 e true = true ∧ found check_176ca4b79cef_33 e false = false :=
  support_iff check_176ca4b79cef_33 e
example : tests check_176ca4b79cef_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第三条（节选）　食品安全工作坚持人民至上、生命至上，应当把人民群众的生命安全和身体健康放在首位，实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度。
主语或事项与履行记录
-/
def check_d040942681ff_3 : Rule :=
  ⟨"食品安全工作坚持人民至上、生命至上，", .subject, "应当把人民群众的生命安全和身体健康放在首位，实行预防为主、风险管理、全程控制、社会共治，建立科学、严格的监督管理制度"⟩
theorem rule_d040942681ff_3 (e : Evidence) :
    review check_d040942681ff_3 e = .supports ↔ e.scope check_d040942681ff_3.lead = .yes ∧
      e.subject check_d040942681ff_3.lead = .yes ∧ frameMatches check_d040942681ff_3 e = .yes ∧ e.excepted = .no ∧
      found check_d040942681ff_3 e true = true ∧ found check_d040942681ff_3 e false = false :=
  support_iff check_d040942681ff_3 e
example : tests check_d040942681ff_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第四十一条（节选）　从事食品生产的小作坊应当取得食品小作坊生产许可。
主语或事项与履行记录
-/
def check_d040942681ff_41 : Rule :=
  ⟨"从事食品生产的小作坊", .subject, "应当取得食品小作坊生产许可"⟩
theorem rule_d040942681ff_41 (e : Evidence) :
    review check_d040942681ff_41 e = .supports ↔ e.scope check_d040942681ff_41.lead = .yes ∧
      e.subject check_d040942681ff_41.lead = .yes ∧ frameMatches check_d040942681ff_41 e = .yes ∧ e.excepted = .no ∧
      found check_d040942681ff_41 e true = true ∧ found check_d040942681ff_41 e false = false :=
  support_iff check_d040942681ff_41 e
example : tests check_d040942681ff_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第五十三条（节选）　食品小作坊生产加工的食品应当有包装和标签，标明食品名称、成分表或者配料表、生产日期、保质期、贮存条件以及小作坊的名称、生产地址、联系方式、许可证编号等信息。
主语或事项与履行记录
-/
def check_d040942681ff_53 : Rule :=
  ⟨"食品小作坊生产加工的食品", .subject, "应当有包装和标签，标明食品名称、成分表或者配料表、生产日期、保质期、贮存条件以及小作坊的名称、生产地址、联系方式、许可证编号等信息"⟩
theorem rule_d040942681ff_53 (e : Evidence) :
    review check_d040942681ff_53 e = .supports ↔ e.scope check_d040942681ff_53.lead = .yes ∧
      e.subject check_d040942681ff_53.lead = .yes ∧ frameMatches check_d040942681ff_53 e = .yes ∧ e.excepted = .no ∧
      found check_d040942681ff_53 e true = true ∧ found check_d040942681ff_53 e false = false :=
  support_iff check_d040942681ff_53 e
example : tests check_d040942681ff_53 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十九条（节选）　三江新区应当创新科技投入机制，加大对科技研究与开发的经费投入，支持设立创新型企业和企业技术创新，引导企业加大研发投入、建立研发机构，开展研发活动。
主语或事项与履行记录
-/
def check_0f9fd624a703_19 : Rule :=
  ⟨"三江新区", .subject, "应当创新科技投入机制，加大对科技研究与开发的经费投入，支持设立创新型企业和企业技术创新，引导企业加大研发投入、建立研发机构，开展研发活动"⟩
theorem rule_0f9fd624a703_19 (e : Evidence) :
    review check_0f9fd624a703_19 e = .supports ↔ e.scope check_0f9fd624a703_19.lead = .yes ∧
      e.subject check_0f9fd624a703_19.lead = .yes ∧ frameMatches check_0f9fd624a703_19 e = .yes ∧ e.excepted = .no ∧
      found check_0f9fd624a703_19 e true = true ∧ found check_0f9fd624a703_19 e false = false :=
  support_iff check_0f9fd624a703_19 e
example : tests check_0f9fd624a703_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十三条（节选）　三江新区应当发挥宜宾临港经济技术开发区、宜宾综合保税区、国家临时开放水运口岸（宜宾港）等开放平台优势，深化对外开放合作，发展外向型产业园区，培育开放型企业，发展开放型经济。
主语或事项与履行记录
-/
def check_0f9fd624a703_33 : Rule :=
  ⟨"三江新区", .subject, "应当发挥宜宾临港经济技术开发区、宜宾综合保税区、国家临时开放水运口岸（宜宾港）等开放平台优势，深化对外开放合作，发展外向型产业园区，培育开放型企业，发展开放型经济"⟩
theorem rule_0f9fd624a703_33 (e : Evidence) :
    review check_0f9fd624a703_33 e = .supports ↔ e.scope check_0f9fd624a703_33.lead = .yes ∧
      e.subject check_0f9fd624a703_33.lead = .yes ∧ frameMatches check_0f9fd624a703_33 e = .yes ∧ e.excepted = .no ∧
      found check_0f9fd624a703_33 e true = true ∧ found check_0f9fd624a703_33 e false = false :=
  support_iff check_0f9fd624a703_33 e
example : tests check_0f9fd624a703_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十四条（节选）　东部新区规划建设应当根据省和成都市确定的发展规划与功能定位，严格保护耕地和永久基本农田，严守生态保护红线，严格控制城镇开发边界，统筹布局生产、生活、生态空间，构建集约高效的国土空间开发保护格局，建设彰显公园城市特质的现代化新城。
主语或事项与履行记录
-/
def check_422eb1c415b2_14 : Rule :=
  ⟨"东部新区规划建设", .subject, "应当根据省和成都市确定的发展规划与功能定位，严格保护耕地和永久基本农田，严守生态保护红线，严格控制城镇开发边界，统筹布局生产、生活、生态空间，构建集约高效的国土空间开发保护格局，建设彰显公园城市特质的现代化新城"⟩
theorem rule_422eb1c415b2_14 (e : Evidence) :
    review check_422eb1c415b2_14 e = .supports ↔ e.scope check_422eb1c415b2_14.lead = .yes ∧
      e.subject check_422eb1c415b2_14.lead = .yes ∧ frameMatches check_422eb1c415b2_14 e = .yes ∧ e.excepted = .no ∧
      found check_422eb1c415b2_14 e true = true ∧ found check_422eb1c415b2_14 e false = false :=
  support_iff check_422eb1c415b2_14 e
example : tests check_422eb1c415b2_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十九条（节选）　东部新区应当依托成都天府国际机场，建设国家级国际航空枢纽和国际门户枢纽城市核心支点，构建空铁公水一体化综合交通体系。
主语或事项与履行记录
-/
def check_422eb1c415b2_19 : Rule :=
  ⟨"东部新区", .subject, "应当依托成都天府国际机场，建设国家级国际航空枢纽和国际门户枢纽城市核心支点，构建空铁公水一体化综合交通体系"⟩
theorem rule_422eb1c415b2_19 (e : Evidence) :
    review check_422eb1c415b2_19 e = .supports ↔ e.scope check_422eb1c415b2_19.lead = .yes ∧
      e.subject check_422eb1c415b2_19.lead = .yes ∧ frameMatches check_422eb1c415b2_19 e = .yes ∧ e.excepted = .no ∧
      found check_422eb1c415b2_19 e true = true ∧ found check_422eb1c415b2_19 e false = false :=
  support_iff check_422eb1c415b2_19 e
example : tests check_422eb1c415b2_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十条（节选）　东部新区应当依托成都天府国际机场，重点发展航空物流、航空维修制造、临空商贸消费等产业，打造高效集成、集群成链、国际影响力广泛的临空产业创新发展高地。
主语或事项与履行记录
-/
def check_422eb1c415b2_30 : Rule :=
  ⟨"东部新区", .subject, "应当依托成都天府国际机场，重点发展航空物流、航空维修制造、临空商贸消费等产业，打造高效集成、集群成链、国际影响力广泛的临空产业创新发展高地"⟩
theorem rule_422eb1c415b2_30 (e : Evidence) :
    review check_422eb1c415b2_30 e = .supports ↔ e.scope check_422eb1c415b2_30.lead = .yes ∧
      e.subject check_422eb1c415b2_30.lead = .yes ∧ frameMatches check_422eb1c415b2_30 e = .yes ∧ e.excepted = .no ∧
      found check_422eb1c415b2_30 e true = true ∧ found check_422eb1c415b2_30 e false = false :=
  support_iff check_422eb1c415b2_30 e
example : tests check_422eb1c415b2_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十七条（节选）　东部新区应当加快构建更高水平的全民健身公共服务体系，推动公共体育场馆、全民健身活动中心、体育公园、社区体育场地等建设，探索推进体教融合、体卫融合、体旅融合协同发展。
主语或事项与履行记录
-/
def check_422eb1c415b2_57 : Rule :=
  ⟨"东部新区", .subject, "应当加快构建更高水平的全民健身公共服务体系，推动公共体育场馆、全民健身活动中心、体育公园、社区体育场地等建设，探索推进体教融合、体卫融合、体旅融合协同发展"⟩
theorem rule_422eb1c415b2_57 (e : Evidence) :
    review check_422eb1c415b2_57 e = .supports ↔ e.scope check_422eb1c415b2_57.lead = .yes ∧
      e.subject check_422eb1c415b2_57.lead = .yes ∧ frameMatches check_422eb1c415b2_57 e = .yes ∧ e.excepted = .no ∧
      found check_422eb1c415b2_57 e true = true ∧ found check_422eb1c415b2_57 e false = false :=
  support_iff check_422eb1c415b2_57 e
example : tests check_422eb1c415b2_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
