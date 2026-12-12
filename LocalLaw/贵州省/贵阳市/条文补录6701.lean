import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第二十九条（节选）　平时使用的人防工程应当采取平战功能转换措施，
同一记录办理事项核对
-/
def check_c198bf5948d9_29 : Rule :=
  ⟨"平时使用的人防工程应当", false, .actTake, "平战功能转换措施"⟩
theorem rule_c198bf5948d9_29 (e : Evidence) :
    review check_c198bf5948d9_29 e = .matched ↔ backed check_c198bf5948d9_29 e :=
  matched_iff check_c198bf5948d9_29 e
example : tests check_c198bf5948d9_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第四条（节选）　农村公路养护管理应当遵循以县为主、分级负责、群众参与、保证质量、安全畅通的原则。
同一记录办理事项核对
-/
def check_a64842f22181_4 : Rule :=
  ⟨"农村公路养护管理应当", false, .actFollow, "以县为主、分级负责、群众参与、保证质量、安全畅通的原则"⟩
theorem rule_a64842f22181_4 (e : Evidence) :
    review check_a64842f22181_4 e = .matched ↔ backed check_a64842f22181_4 e :=
  matched_iff check_a64842f22181_4 e
example : tests check_a64842f22181_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第二十三条（节选）　建设单位在施工期间应当采取有效保护措施，
同一记录办理事项核对
-/
def check_a64842f22181_23 : Rule :=
  ⟨"建设单位在施工期间应当", false, .actTake, "有效保护措施"⟩
theorem rule_a64842f22181_23 (e : Evidence) :
    review check_a64842f22181_23 e = .matched ↔ backed check_a64842f22181_23 e :=
  matched_iff check_a64842f22181_23 e
example : tests check_a64842f22181_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第三条（节选）　农村生活垃圾治理应当遵循政府主导、公众参与、因地制宜、监督管理与村民自治相结合的原则，
同一记录办理事项核对
-/
def check_5d5472d2cef0_3 : Rule :=
  ⟨"农村生活垃圾治理应当", false, .actFollow, "政府主导、公众参与、因地制宜、监督管理与村民自治相结合的原则"⟩
theorem rule_5d5472d2cef0_3 (e : Evidence) :
    review check_5d5472d2cef0_3 e = .matched ↔ backed check_5d5472d2cef0_3 e :=
  matched_iff check_5d5472d2cef0_3 e
example : tests check_5d5472d2cef0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第三十一条（节选）　法制委员会统一审议法规案，应当召开全体会议，
同一记录办理事项核对
-/
def check_01f462d4213f_31 : Rule :=
  ⟨"法制委员会统一审议法规案，应当", false, .actConvene, "全体会议"⟩
theorem rule_01f462d4213f_31 (e : Evidence) :
    review check_01f462d4213f_31 e = .matched ↔ backed check_01f462d4213f_31 e :=
  matched_iff check_01f462d4213f_31 e
example : tests check_01f462d4213f_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第五十九条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_01f462d4213f_59 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_01f462d4213f_59 (e : Evidence) :
    review check_01f462d4213f_59 e = .matched ↔ backed check_01f462d4213f_59 e :=
  matched_iff check_01f462d4213f_59 e
example : tests check_01f462d4213f_59 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第四十条（节选）　建设单位或者个人应当配合城乡规划执法监督检查，
同一记录办理事项核对
-/
def check_134f0ac6503e_40 : Rule :=
  ⟨"建设单位或者个人应当", false, .actAssist, "城乡规划执法监督检查"⟩
theorem rule_134f0ac6503e_40 (e : Evidence) :
    review check_134f0ac6503e_40 e = .matched ↔ backed check_134f0ac6503e_40 e :=
  matched_iff check_134f0ac6503e_40 e
example : tests check_134f0ac6503e_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第二十六条（节选）　施工单位，码头、矿山、填埋场、消纳场、砂石土加工场以及堆放煤炭、水泥、砂土等易产生扬尘污染物料的生产经营者，应当建立相应的扬尘污染防治责任制度和作业记录台帐，
同一记录办理事项核对
-/
def check_660c78b131a2_26 : Rule :=
  ⟨"施工单位，码头、矿山、填埋场、消纳场、砂石土加工场以及堆放煤炭、水泥、砂土等易产生扬尘污染物料的生产经营者，应当", false, .actBuild, "相应的扬尘污染防治责任制度和作业记录台帐"⟩
theorem rule_660c78b131a2_26 (e : Evidence) :
    review check_660c78b131a2_26 e = .matched ↔ backed check_660c78b131a2_26 e :=
  matched_iff check_660c78b131a2_26 e
example : tests check_660c78b131a2_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第三十四条（节选）　在学校、托幼机构、医院、居民住宅区、商场以及其他公共场所周边区域，建设小规模畜禽养殖场，或者露天进行喷漆、喷塑等产生含挥发性有机物废气的经营活动，应当设置合理的防护距离，
同一记录办理事项核对
-/
def check_660c78b131a2_34 : Rule :=
  ⟨"在学校、托幼机构、医院、居民住宅区、商场以及其他公共场所周边区域，建设小规模畜禽养殖场，或者露天进行喷漆、喷塑等产生含挥发性有机物废气的经营活动，应当", false, .actSetUp, "合理的防护距离"⟩
theorem rule_660c78b131a2_34 (e : Evidence) :
    review check_660c78b131a2_34 e = .matched ↔ backed check_660c78b131a2_34 e :=
  matched_iff check_660c78b131a2_34 e
example : tests check_660c78b131a2_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第十六条（节选）　市政设施的养护、维修作业现场，应当设置明显标志和安全防护设施。
同一记录办理事项核对
-/
def check_4af20b95db40_16 : Rule :=
  ⟨"市政设施的养护、维修作业现场，应当", false, .actSetUp, "明显标志和安全防护设施"⟩
theorem rule_4af20b95db40_16 (e : Evidence) :
    review check_4af20b95db40_16 e = .matched ↔ backed check_4af20b95db40_16 e :=
  matched_iff check_4af20b95db40_16 e
example : tests check_4af20b95db40_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第十五条（节选）　建设工程施工现场入口处应当设置工程公示牌，
同一记录办理事项核对
-/
def check_922c6e07c633_15 : Rule :=
  ⟨"建设工程施工现场入口处应当", false, .actSetUp, "工程公示牌"⟩
theorem rule_922c6e07c633_15 (e : Evidence) :
    review check_922c6e07c633_15 e = .matched ↔ backed check_922c6e07c633_15 e :=
  matched_iff check_922c6e07c633_15 e
example : tests check_922c6e07c633_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第十五条（节选）　磷、铝、煤等资源型产业，应当遵循开发与保护并重的原则，
同一记录办理事项核对
-/
def check_870b444ca203_15 : Rule :=
  ⟨"磷、铝、煤等资源型产业，应当", false, .actFollow, "开发与保护并重的原则"⟩
theorem rule_870b444ca203_15 (e : Evidence) :
    review check_870b444ca203_15 e = .matched ↔ backed check_870b444ca203_15 e :=
  matched_iff check_870b444ca203_15 e
example : tests check_870b444ca203_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第十四条（节选）　无条件共享的政府数据，应当提供给所有行政机关共享使用；
同一记录办理事项核对
-/
def check_d1a988b059d1_14 : Rule :=
  ⟨"无条件共享的政府数据，应当", false, .actSupply, "给所有行政机关共享使用"⟩
theorem rule_d1a988b059d1_14 (e : Evidence) :
    review check_d1a988b059d1_14 e = .matched ↔ backed check_d1a988b059d1_14 e :=
  matched_iff check_d1a988b059d1_14 e
example : tests check_d1a988b059d1_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第六条（节选）　档案中介机构从事以上业务，应当遵守法律、法规和接受档案管理部门的监督。
同一记录办理事项核对
-/
def check_aeb66d2ed47f_6 : Rule :=
  ⟨"档案中介机构从事以上业务，应当", false, .actObserve, "法律、法规和接受档案管理部门的监督"⟩
theorem rule_aeb66d2ed47f_6 (e : Evidence) :
    review check_aeb66d2ed47f_6 e = .matched ↔ backed check_aeb66d2ed47f_6 e :=
  matched_iff check_aeb66d2ed47f_6 e
example : tests check_aeb66d2ed47f_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第七条（节选）　水库建设应当遵守基本建设程序，
同一记录办理事项核对
-/
def check_b13b2f2ff1ec_7 : Rule :=
  ⟨"水库建设应当", false, .actObserve, "基本建设程序"⟩
theorem rule_b13b2f2ff1ec_7 (e : Evidence) :
    review check_b13b2f2ff1ec_7 e = .matched ↔ backed check_b13b2f2ff1ec_7 e :=
  matched_iff check_b13b2f2ff1ec_7 e
example : tests check_b13b2f2ff1ec_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十五条（节选）　综合经营的建设项目必须执行环境影响、地质灾害评价制度和水资源论证制度，
同一记录办理事项核对
-/
def check_b13b2f2ff1ec_15 : Rule :=
  ⟨"综合经营的建设项目必须", false, .actExecute, "环境影响、地质灾害评价制度和水资源论证制度"⟩
theorem rule_b13b2f2ff1ec_15 (e : Evidence) :
    review check_b13b2f2ff1ec_15 e = .matched ↔ backed check_b13b2f2ff1ec_15 e :=
  matched_iff check_b13b2f2ff1ec_15 e
example : tests check_b13b2f2ff1ec_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十六条（节选）　物业管理区域应当设立专项物业维修资金，
同一记录办理事项核对
-/
def check_749d199b07f2_16 : Rule :=
  ⟨"物业管理区域应当", false, .actCreate, "专项物业维修资金"⟩
theorem rule_749d199b07f2_16 (e : Evidence) :
    review check_749d199b07f2_16 e = .matched ↔ backed check_749d199b07f2_16 e :=
  matched_iff check_749d199b07f2_16 e
example : tests check_749d199b07f2_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第三条（节选）　社区建设和治理，服务和管理，应当建立政府负责、社会协同、公众参与和法治保障的体制，
同一记录办理事项核对
-/
def check_9eca3a134421_3 : Rule :=
  ⟨"社区建设和治理，服务和管理，应当", false, .actBuild, "政府负责、社会协同、公众参与和法治保障的体制"⟩
theorem rule_9eca3a134421_3 (e : Evidence) :
    review check_9eca3a134421_3 e = .matched ↔ backed check_9eca3a134421_3 e :=
  matched_iff check_9eca3a134421_3 e
example : tests check_9eca3a134421_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十八条（节选）　社区集中办事服务窗口实行办事公开、一站办理和首问责任等制度，根据群众需要，可以采取错时、预约等灵活多样的服务方式和手段，
同一记录可选事项核对
-/
def check_9eca3a134421_28 : Rule :=
  ⟨"社区集中办事服务窗口实行办事公开、一站办理和首问责任等制度，根据群众需要，可以", true, .actTake, "错时、预约等灵活多样的服务方式和手段"⟩
theorem rule_9eca3a134421_28 (e : Evidence) :
    review check_9eca3a134421_28 e = .matched ↔ backed check_9eca3a134421_28 e :=
  matched_iff check_9eca3a134421_28 e
example : tests check_9eca3a134421_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第十三条（节选）　职业学校、职业培训机构应当开展以增强就业能力为导向、提高职业技能为重点的科普活动。
同一记录办理事项核对
-/
def check_c61c8de13d92_13 : Rule :=
  ⟨"职业学校、职业培训机构应当", false, .actCarryOut, "以增强就业能力为导向、提高职业技能为重点的科普活动"⟩
theorem rule_c61c8de13d92_13 (e : Evidence) :
    review check_c61c8de13d92_13 e = .matched ↔ backed check_c61c8de13d92_13 e :=
  matched_iff check_c61c8de13d92_13 e
example : tests check_c61c8de13d92_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十条（节选）　街道办事处应当建立完善辖区优化营商环境配套服务措施，
同一记录办理事项核对
-/
def check_84d00649208b_20 : Rule :=
  ⟨"街道办事处应当", false, .actBuild, "完善辖区优化营商环境配套服务措施"⟩
theorem rule_84d00649208b_20 (e : Evidence) :
    review check_84d00649208b_20 e = .matched ↔ backed check_84d00649208b_20 e :=
  matched_iff check_84d00649208b_20 e
example : tests check_84d00649208b_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十条（节选）　街道办事处应当遵循多网融合、多格合一的要求，
同一记录办理事项核对
-/
def check_84d00649208b_30 : Rule :=
  ⟨"街道办事处应当", false, .actFollow, "多网融合、多格合一的要求"⟩
theorem rule_84d00649208b_30 (e : Evidence) :
    review check_84d00649208b_30 e = .matched ↔ backed check_84d00649208b_30 e :=
  matched_iff check_84d00649208b_30 e
example : tests check_84d00649208b_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第二十五条（节选）　县级以上人民政府和管理机构、生态环境、水务等主管部门应当制定计划，
同一记录办理事项核对
-/
def check_97601d8be6a2_25 : Rule :=
  ⟨"县级以上人民政府和管理机构、生态环境、水务等主管部门应当", false, .actMake, "计划"⟩
theorem rule_97601d8be6a2_25 (e : Evidence) :
    review check_97601d8be6a2_25 e = .matched ↔ backed check_97601d8be6a2_25 e :=
  matched_iff check_97601d8be6a2_25 e
example : tests check_97601d8be6a2_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十四条（节选）　市人民政府以及管委会应当设立产业发展资金，
同一记录办理事项核对
-/
def check_61a23c41406f_24 : Rule :=
  ⟨"市人民政府以及管委会应当", false, .actCreate, "产业发展资金"⟩
theorem rule_61a23c41406f_24 (e : Evidence) :
    review check_61a23c41406f_24 e = .matched ↔ backed check_61a23c41406f_24 e :=
  matched_iff check_61a23c41406f_24 e
example : tests check_61a23c41406f_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
