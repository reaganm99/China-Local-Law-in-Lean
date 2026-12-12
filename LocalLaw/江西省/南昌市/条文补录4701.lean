import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十一条（节选）　市、县（区）人民政府自然资源主管部门应当对农贸市场用地规划、土地供应与不动产登记等进行监督管理。
层级履行核对
-/
def check_738bdd90df0a_41 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "自然资源主管部门"), false, .duty, "对农贸市场用地规划、土地供应与不动产登记等进行监督管理"⟩
theorem rule_738bdd90df0a_41 (e : Evidence) :
    review check_738bdd90df0a_41 e = .differentLevel ↔
    (e check_738bdd90df0a_41).area = .yes ∧ ∃ k, (e check_738bdd90df0a_41).category = some k ∧
      k ∉ check_738bdd90df0a_41.named := other_level_iff check_738bdd90df0a_41 e
example : tests check_738bdd90df0a_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十二条（节选）　市、县（区）人民政府城市管理主管部门应当对农贸市场开办者落实农贸市场市容和环境卫生责任情况，以及农贸市场周边市容和环境卫生进行监督管理。
层级履行核对
-/
def check_738bdd90df0a_42 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "城市管理主管部门"), false, .duty, "对农贸市场开办者落实农贸市场市容和环境卫生责任情况，以及农贸市场周边市容和环境卫生进行监督管理"⟩
theorem rule_738bdd90df0a_42 (e : Evidence) :
    review check_738bdd90df0a_42 e = .differentLevel ↔
    (e check_738bdd90df0a_42).area = .yes ∧ ∃ k, (e check_738bdd90df0a_42).category = some k ∧
      k ∉ check_738bdd90df0a_42.named := other_level_iff check_738bdd90df0a_42 e
example : tests check_738bdd90df0a_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第四十六条（节选）　市、县（区）人民政府应急管理部门应当对农贸市场遵守安全生产等法律、法规情况进行监督检查。
层级履行核对
-/
def check_738bdd90df0a_46 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "应急管理部门"), false, .duty, "对农贸市场遵守安全生产等法律、法规情况进行监督检查"⟩
theorem rule_738bdd90df0a_46 (e : Evidence) :
    review check_738bdd90df0a_46 e = .differentLevel ↔
    (e check_738bdd90df0a_46).area = .yes ∧ ∃ k, (e check_738bdd90df0a_46).category = some k ∧
      k ∉ check_738bdd90df0a_46.named := other_level_iff check_738bdd90df0a_46 e
example : tests check_738bdd90df0a_46 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十一条（节选）　市人民政府应当依据主体功能区定位，对限制开发区域和禁止开发区域实行财政转移支付政策，促进生态环境修复。
层级履行核对
-/
def check_ee196aaff2f9_41 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "依据主体功能区定位，对限制开发区域和禁止开发区域实行财政转移支付政策，促进生态环境修复"⟩
theorem rule_ee196aaff2f9_41 (e : Evidence) :
    review check_ee196aaff2f9_41 e = .differentLevel ↔
    (e check_ee196aaff2f9_41).area = .yes ∧ ∃ k, (e check_ee196aaff2f9_41).category = some k ∧
      k ∉ check_ee196aaff2f9_41.named := other_level_iff check_ee196aaff2f9_41 e
example : tests check_ee196aaff2f9_41 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十二条（节选）　市、县（区）人民政府应当将温室气体排放监测、空气质量监测、土壤污染监测等经费纳入各级财政预算予以保障。
层级履行核对
-/
def check_ee196aaff2f9_42 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将温室气体排放监测、空气质量监测、土壤污染监测等经费纳入各级财政预算予以保障"⟩
theorem rule_ee196aaff2f9_42 (e : Evidence) :
    review check_ee196aaff2f9_42 e = .differentLevel ↔
    (e check_ee196aaff2f9_42).area = .yes ∧ ∃ k, (e check_ee196aaff2f9_42).category = some k ∧
      k ∉ check_ee196aaff2f9_42.named := other_level_iff check_ee196aaff2f9_42 e
example : tests check_ee196aaff2f9_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第四十三条（节选）　市、县（区）人民政府应当逐步扩大取得低碳认证产品的采购比例，优先使用节能、节水、节材和有利于保护环境的产品。
层级履行核对
-/
def check_ee196aaff2f9_43 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "逐步扩大取得低碳认证产品的采购比例，优先使用节能、节水、节材和有利于保护环境的产品"⟩
theorem rule_ee196aaff2f9_43 (e : Evidence) :
    review check_ee196aaff2f9_43 e = .differentLevel ↔
    (e check_ee196aaff2f9_43).area = .yes ∧ ∃ k, (e check_ee196aaff2f9_43).category = some k ∧
      k ∉ check_ee196aaff2f9_43.named := other_level_iff check_ee196aaff2f9_43 e
example : tests check_ee196aaff2f9_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第三十一条（节选）　市、区（县）人民政府可以在重大节日或者举办大型活动期间划定临时禁止携带犬只进入的区域，并设立标志。
层级权限核对
-/
def check_9646b249413f_31 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .power, "在重大节日或者举办大型活动期间划定临时禁止携带犬只进入的区域，并设立标志"⟩
theorem rule_9646b249413f_31 (e : Evidence) :
    review check_9646b249413f_31 e = .differentLevel ↔
    (e check_9646b249413f_31).area = .yes ∧ ∃ k, (e check_9646b249413f_31).category = some k ∧
      k ∉ check_9646b249413f_31.named := other_level_iff check_9646b249413f_31 e
example : tests check_9646b249413f_31 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《南昌市国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281853a15907
原文节选
第十二条（节选）　市人民政府应当于市人民代表大会举行会议的10日前，向市人民代表大会常务委员会提交上期计划执行情况和本期计划草案的报告；
层级履行核对
-/
def check_16199372f0d1_12 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "于市人民代表大会举行会议的10日前，向市人民代表大会常务委员会提交上期计划执行情况和本期计划草案的报告"⟩
theorem rule_16199372f0d1_12 (e : Evidence) :
    review check_16199372f0d1_12 e = .differentLevel ↔
    (e check_16199372f0d1_12).area = .yes ∧ ∃ k, (e check_16199372f0d1_12).category = some k ∧
      k ∉ check_16199372f0d1_12.named := other_level_iff check_16199372f0d1_12 e
example : tests check_16199372f0d1_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第十二条（节选）　市、区人民政府及其有关部门应当利用报纸、电视、广播、互联网等媒体加强对城市管理工作的宣传教育，增强公众文明意识，提高城市文明程度。
层级履行核对
-/
def check_9618c25b6bd6_12 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "利用报纸、电视、广播、互联网等媒体加强对城市管理工作的宣传教育，增强公众文明意识，提高城市文明程度"⟩
theorem rule_9618c25b6bd6_12 (e : Evidence) :
    review check_9618c25b6bd6_12 e = .differentLevel ↔
    (e check_9618c25b6bd6_12).area = .yes ∧ ∃ k, (e check_9618c25b6bd6_12).category = some k ∧
      k ∉ check_9618c25b6bd6_12.named := other_level_iff check_9618c25b6bd6_12 e
example : tests check_9618c25b6bd6_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第四十五条（节选）　市、区人民政府应当为公众提供文化、休闲场所和其他设施。
层级履行核对
-/
def check_9618c25b6bd6_45 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "为公众提供文化、休闲场所和其他设施"⟩
theorem rule_9618c25b6bd6_45 (e : Evidence) :
    review check_9618c25b6bd6_45 e = .differentLevel ↔
    (e check_9618c25b6bd6_45).area = .yes ∧ ∃ k, (e check_9618c25b6bd6_45).category = some k ∧
      k ∉ check_9618c25b6bd6_45.named := other_level_iff check_9618c25b6bd6_45 e
example : tests check_9618c25b6bd6_45 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170f0b27dce526f
原文节选
第三十八条（节选）　市、县（区）人民政府行政审批主管部门应当对居家养老服务机构涉及的行政审批实行一站式服务，精简审批环节，提高审批效率。
层级履行核对
-/
def check_4883b5fc2504_38 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "行政审批主管部门"), false, .duty, "对居家养老服务机构涉及的行政审批实行一站式服务，精简审批环节，提高审批效率"⟩
theorem rule_4883b5fc2504_38 (e : Evidence) :
    review check_4883b5fc2504_38 e = .differentLevel ↔
    (e check_4883b5fc2504_38).area = .yes ∧ ∃ k, (e check_4883b5fc2504_38).category = some k ∧
      k ∉ check_4883b5fc2504_38.named := other_level_iff check_4883b5fc2504_38 e
example : tests check_4883b5fc2504_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南昌市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd5a99d1626d
原文节选
第八条（节选）　市、区（县）人民政府房产主管部门应当建立健全举报和投诉机制，向社会公布举报和投诉的受理方式，依法处理有关房屋使用安全方面的举报、投诉。
层级履行核对
-/
def check_b95c3b1f5bf4_8 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], (some "房产主管部门"), false, .duty, "建立健全举报和投诉机制，向社会公布举报和投诉的受理方式，依法处理有关房屋使用安全方面的举报、投诉"⟩
theorem rule_b95c3b1f5bf4_8 (e : Evidence) :
    review check_b95c3b1f5bf4_8 e = .differentLevel ↔
    (e check_b95c3b1f5bf4_8).area = .yes ∧ ∃ k, (e check_b95c3b1f5bf4_8).category = some k ∧
      k ∉ check_b95c3b1f5bf4_8.named := other_level_iff check_b95c3b1f5bf4_8 e
example : tests check_b95c3b1f5bf4_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十一条（节选）　市、县（区）人民政府应当在本级财政预算中安排资金支持数字经济发展，统筹运用财政性资金、各类产业基金、国有资产和资源加大对数字经济发展重点领域、重大平台及试点示范的支持力度，依法落实数字经济领域的税收和收费优惠政策。
层级履行核对
-/
def check_807617607413_51 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在本级财政预算中安排资金支持数字经济发展，统筹运用财政性资金、各类产业基金、国有资产和资源加大对数字经济发展重点领域、重大平台及试点示范的支持力度，依法落实数字经济领域的税收和收费优惠政策"⟩
theorem rule_807617607413_51 (e : Evidence) :
    review check_807617607413_51 e = .differentLevel ↔
    (e check_807617607413_51).area = .yes ∧ ∃ k, (e check_807617607413_51).category = some k ∧
      k ∉ check_807617607413_51.named := other_level_iff check_807617607413_51 e
example : tests check_807617607413_51 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第五十三条（节选）　市、县（区）人民政府地方金融工作部门应当鼓励和引导金融机构、地方金融组织对符合国家和省数字经济产业政策的项目、企业、平台和创新人才，在贷款、上市、政策性融资担保以及其他金融服务等方面给予支持。
层级履行核对
-/
def check_807617607413_53 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "地方金融工作部门"), false, .duty, "鼓励和引导金融机构、地方金融组织对符合国家和省数字经济产业政策的项目、企业、平台和创新人才，在贷款、上市、政策性融资担保以及其他金融服务等方面给予支持"⟩
theorem rule_807617607413_53 (e : Evidence) :
    review check_807617607413_53 e = .differentLevel ↔
    (e check_807617607413_53).area = .yes ∧ ∃ k, (e check_807617607413_53).category = some k ∧
      k ∉ check_807617607413_53.named := other_level_iff check_807617607413_53 e
example : tests check_807617607413_53 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南昌市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f77485b25e99
原文节选
第六十六条（节选）　市、县（区）人民政府相关部门应当对数字经济领域的新技术、新产业、新业态、新模式实行包容审慎监管。
层级履行核对
-/
def check_807617607413_66 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "相关部门"), false, .duty, "对数字经济领域的新技术、新产业、新业态、新模式实行包容审慎监管"⟩
theorem rule_807617607413_66 (e : Evidence) :
    review check_807617607413_66 e = .differentLevel ↔
    (e check_807617607413_66).area = .yes ∧ ∃ k, (e check_807617607413_66).category = some k ∧
      k ∉ check_807617607413_66.named := other_level_iff check_807617607413_66 e
example : tests check_807617607413_66 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第三十条（节选）　市、县（区）人民政府应当在公园、广场、图书馆、博物馆等公共场所，通过设立宣传栏、荣誉墙、碑刻等设施，表彰和纪念道德模范、身边好人、见义勇为人员等文明行为模范人物。
层级履行核对
-/
def check_ba6bf778f9ca_30 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在公园、广场、图书馆、博物馆等公共场所，通过设立宣传栏、荣誉墙、碑刻等设施，表彰和纪念道德模范、身边好人、见义勇为人员等文明行为模范人物"⟩
theorem rule_ba6bf778f9ca_30 (e : Evidence) :
    review check_ba6bf778f9ca_30 e = .differentLevel ↔
    (e check_ba6bf778f9ca_30).area = .yes ∧ ∃ k, (e check_ba6bf778f9ca_30).category = some k ∧
      k ∉ check_ba6bf778f9ca_30.named := other_level_iff check_ba6bf778f9ca_30 e
example : tests check_ba6bf778f9ca_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三条（节选）　市、县（区）人民政府应当严格水资源管理，建立水资源决策协调机制，落实用水总量控制、用水效率控制和水功能区限制排污制度，按照有利于保护水资源、改善水生态环境的原则，制定国民经济和社会发展规划，确定城市发展规模，调整产业结构和布局。
层级履行核对
-/
def check_05eb593f5e0d_3 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "严格水资源管理，建立水资源决策协调机制，落实用水总量控制、用水效率控制和水功能区限制排污制度，按照有利于保护水资源、改善水生态环境的原则，制定国民经济和社会发展规划，确定城市发展规模，调整产业结构和布局"⟩
theorem rule_05eb593f5e0d_3 (e : Evidence) :
    review check_05eb593f5e0d_3 e = .differentLevel ↔
    (e check_05eb593f5e0d_3).area = .yes ∧ ∃ k, (e check_05eb593f5e0d_3).category = some k ∧
      k ∉ check_05eb593f5e0d_3.named := other_level_iff check_05eb593f5e0d_3 e
example : tests check_05eb593f5e0d_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第十七条（节选）　市、县（区）人民政府应当大力推行节约用水措施，推广节约用水新技术、新工艺，建立节约用水技术开发推广体系，鼓励单位或者个人使用节水器具，采取措施降低漏损率，提高用水效率。
层级履行核对
-/
def check_05eb593f5e0d_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "大力推行节约用水措施，推广节约用水新技术、新工艺，建立节约用水技术开发推广体系，鼓励单位或者个人使用节水器具，采取措施降低漏损率，提高用水效率"⟩
theorem rule_05eb593f5e0d_17 (e : Evidence) :
    review check_05eb593f5e0d_17 e = .differentLevel ↔
    (e check_05eb593f5e0d_17).area = .yes ∧ ∃ k, (e check_05eb593f5e0d_17).category = some k ∧
      k ∉ check_05eb593f5e0d_17.named := other_level_iff check_05eb593f5e0d_17 e
example : tests check_05eb593f5e0d_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817defc587c
原文节选
第十二条（节选）　市、县（区）人民政府应当建设功能完善、设施配套的公共职业教育实训基地。
层级履行核对
-/
def check_d4e08f31507b_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建设功能完善、设施配套的公共职业教育实训基地"⟩
theorem rule_d4e08f31507b_12 (e : Evidence) :
    review check_d4e08f31507b_12 e = .differentLevel ↔
    (e check_d4e08f31507b_12).area = .yes ∧ ∃ k, (e check_d4e08f31507b_12).category = some k ∧
      k ∉ check_d4e08f31507b_12.named := other_level_iff check_d4e08f31507b_12 e
example : tests check_d4e08f31507b_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十三条（节选）　市、县（区）人民政府应当根据经济社会发展需要和水资源开发利用现状，优先保障城乡居民饮用水，合理规划配置地表水水源和地下水水源，优先利用水质良好、水量稳定的江河、湖泊、水库等地表水水源，合理控制地下水开采规模。
层级履行核对
-/
def check_acf80030145a_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据经济社会发展需要和水资源开发利用现状，优先保障城乡居民饮用水，合理规划配置地表水水源和地下水水源，优先利用水质良好、水量稳定的江河、湖泊、水库等地表水水源，合理控制地下水开采规模"⟩
theorem rule_acf80030145a_13 (e : Evidence) :
    review check_acf80030145a_13 e = .differentLevel ↔
    (e check_acf80030145a_13).area = .yes ∧ ∃ k, (e check_acf80030145a_13).category = some k ∧
      k ∉ check_acf80030145a_13.named := other_level_iff check_acf80030145a_13 e
example : tests check_acf80030145a_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《南昌市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d2fa2c2ff0f43
原文节选
第十五条（节选）　市、县（区）人民政府应当因地制宜推进城乡一体化供水进程，优化取水口位置、数量，采取城镇供水管网延伸或者建设跨村、跨乡（镇）联片集中供水工程等方式，开展规模集中供水、区域联网供水。
层级履行核对
-/
def check_acf80030145a_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "因地制宜推进城乡一体化供水进程，优化取水口位置、数量，采取城镇供水管网延伸或者建设跨村、跨乡（镇）联片集中供水工程等方式，开展规模集中供水、区域联网供水"⟩
theorem rule_acf80030145a_15 (e : Evidence) :
    review check_acf80030145a_15 e = .differentLevel ↔
    (e check_acf80030145a_15).area = .yes ∧ ∃ k, (e check_acf80030145a_15).category = some k ∧
      k ∉ check_acf80030145a_15.named := other_level_iff check_acf80030145a_15 e
example : tests check_acf80030145a_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
