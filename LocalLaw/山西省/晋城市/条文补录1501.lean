import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第二十一条（节选）　鼓励和支持机关团体、企业事业单位、学校以及培训机构利用红色旅游资源开展爱国主义和革命传统教育活动。
鼓励与支持事项
-/
def check_97b272618250_21 : Rule := ⟨.both, "", none, "机关团体、企业事业单位、学校以及培训机构利用红色旅游资源开展爱国主义和革命传统教育活动"⟩
theorem rule_97b272618250_21 (e : Evidence) (c : Claim) :
    review check_97b272618250_21 e c = .matchesText ↔ applies check_97b272618250_21 e c :=
  matches_iff check_97b272618250_21 e c
example : tests check_97b272618250_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十条（节选）　鼓励和支持社会资本投资旅游业。
鼓励与支持事项
-/
def check_97b272618250_30 : Rule := ⟨.both, "", none, "社会资本投资旅游业"⟩
theorem rule_97b272618250_30 (e : Evidence) (c : Claim) :
    review check_97b272618250_30 e c = .matchesText ↔ applies check_97b272618250_30 e c :=
  matches_iff check_97b272618250_30 e c
example : tests check_97b272618250_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十一条（节选）　鼓励和支持对旅游厕所及其设施进行改造升级。
鼓励与支持事项
-/
def check_97b272618250_31 : Rule := ⟨.both, "", none, "对旅游厕所及其设施进行改造升级"⟩
theorem rule_97b272618250_31 (e : Evidence) (c : Claim) :
    review check_97b272618250_31 e c = .matchesText ↔ applies check_97b272618250_31 e c :=
  matches_iff check_97b272618250_31 e c
example : tests check_97b272618250_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十二条（节选）　鼓励依法利用闲置宅基地、闲置农房或者集体公益性建设用地发展经营旅游项目。
鼓励事项
-/
def check_97b272618250_32 : Rule := ⟨.encourage, "", none, "依法利用闲置宅基地、闲置农房或者集体公益性建设用地发展经营旅游项目"⟩
theorem rule_97b272618250_32 (e : Evidence) (c : Claim) :
    review check_97b272618250_32 e c = .matchesText ↔ applies check_97b272618250_32 e c :=
  matches_iff check_97b272618250_32 e c
example : tests check_97b272618250_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十四条（节选）　鼓励和支持旅游景区等旅游车流密集地周边的机关团体、企事业单位的停车场对外开放。
鼓励与支持事项
-/
def check_97b272618250_34 : Rule := ⟨.both, "", none, "旅游景区等旅游车流密集地周边的机关团体、企事业单位的停车场对外开放"⟩
theorem rule_97b272618250_34 (e : Evidence) (c : Claim) :
    review check_97b272618250_34 e c = .matchesText ↔ applies check_97b272618250_34 e c :=
  matches_iff check_97b272618250_34 e c
example : tests check_97b272618250_34 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第九条（节选）　鼓励社会力量依法利用城市公益性建设用地、城市空间资源以及可复合利用设施资源等建设全民健身场地设施。
鼓励事项
-/
def check_3d0e9796345c_9 : Rule := ⟨.encourage, "", none, "社会力量依法利用城市公益性建设用地、城市空间资源以及可复合利用设施资源等建设全民健身场地设施"⟩
theorem rule_3d0e9796345c_9 (e : Evidence) (c : Claim) :
    review check_3d0e9796345c_9 e c = .matchesText ↔ applies check_3d0e9796345c_9 e c :=
  matches_iff check_3d0e9796345c_9 e c
example : tests check_3d0e9796345c_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十三条（节选）　鼓励利用商业、办公、工业、仓储存量房屋以及社区用房等举办养老机构。
鼓励事项
-/
def check_63739f6a5d7f_13 : Rule := ⟨.encourage, "", none, "利用商业、办公、工业、仓储存量房屋以及社区用房等举办养老机构"⟩
theorem rule_63739f6a5d7f_13 (e : Evidence) (c : Claim) :
    review check_63739f6a5d7f_13 e c = .matchesText ↔ applies check_63739f6a5d7f_13 e c :=
  matches_iff check_63739f6a5d7f_13 e c
example : tests check_63739f6a5d7f_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第三十七条（节选）　鼓励有条件的养老机构承接医疗机构内需要长期照护的失能老年人。
鼓励事项
-/
def check_63739f6a5d7f_37 : Rule := ⟨.encourage, "", some "有条件的", "养老机构承接医疗机构内需要长期照护的失能老年人"⟩
theorem rule_63739f6a5d7f_37 (e : Evidence) (c : Claim) :
    review check_63739f6a5d7f_37 e c = .matchesText ↔ applies check_63739f6a5d7f_37 e c :=
  matches_iff check_63739f6a5d7f_37 e c
example : tests check_63739f6a5d7f_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十九条（节选）　鼓励和支持人工智能、物联网、云计算、大数据等新一代信息技术和智能硬件等产品在养老服务领域推广应用。
鼓励与支持事项
-/
def check_63739f6a5d7f_49 : Rule := ⟨.both, "", none, "人工智能、物联网、云计算、大数据等新一代信息技术和智能硬件等产品在养老服务领域推广应用"⟩
theorem rule_63739f6a5d7f_49 (e : Evidence) (c : Claim) :
    review check_63739f6a5d7f_49 e c = .matchesText ↔ applies check_63739f6a5d7f_49 e c :=
  matches_iff check_63739f6a5d7f_49 e c
example : tests check_63739f6a5d7f_49 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五十条（节选）　鼓励建立养老护理员薪酬待遇与职业技能等级挂钩制度。
鼓励事项
-/
def check_63739f6a5d7f_50 : Rule := ⟨.encourage, "", none, "建立养老护理员薪酬待遇与职业技能等级挂钩制度"⟩
theorem rule_63739f6a5d7f_50 (e : Evidence) (c : Claim) :
    review check_63739f6a5d7f_50 e c = .matchesText ↔ applies check_63739f6a5d7f_50 e c :=
  matches_iff check_63739f6a5d7f_50 e c
example : tests check_63739f6a5d7f_50 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第四十二条（节选）　鼓励达到相关行业技术标准的居民二次供水设施由建设单位或者产权人委托公共供水单位统一管理和维护。
鼓励事项
-/
def check_5800c291cb21_42 : Rule := ⟨.encourage, "", none, "达到相关行业技术标准的居民二次供水设施由建设单位或者产权人委托公共供水单位统一管理和维护"⟩
theorem rule_5800c291cb21_42 (e : Evidence) (c : Claim) :
    review check_5800c291cb21_42 e c = .matchesText ↔ applies check_5800c291cb21_42 e c :=
  matches_iff check_5800c291cb21_42 e c
example : tests check_5800c291cb21_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第六条（节选）　鼓励单位和个人以投资、捐资、领养、认建、共建、冠名等形式参与城市绿化建设。
鼓励事项
-/
def check_2d6f0502d85c_6 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐资、领养、认建、共建、冠名等形式参与城市绿化建设"⟩
theorem rule_2d6f0502d85c_6 (e : Evidence) (c : Claim) :
    review check_2d6f0502d85c_6 e c = .matchesText ↔ applies check_2d6f0502d85c_6 e c :=
  matches_iff check_2d6f0502d85c_6 e c
example : tests check_2d6f0502d85c_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第六条（节选）　鼓励社会资本参与大气污染防治。
鼓励事项
-/
def check_4a6dbf91c731_6 : Rule := ⟨.encourage, "", none, "社会资本参与大气污染防治"⟩
theorem rule_4a6dbf91c731_6 (e : Evidence) (c : Claim) :
    review check_4a6dbf91c731_6 e c = .matchesText ↔ applies check_4a6dbf91c731_6 e c :=
  matches_iff check_4a6dbf91c731_6 e c
example : tests check_4a6dbf91c731_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第八条（节选）　鼓励单位和公民以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为促进工作。
鼓励事项
-/
def check_e810d1c5a589_8 : Rule := ⟨.encourage, "", none, "单位和公民以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为促进工作"⟩
theorem rule_e810d1c5a589_8 (e : Evidence) (c : Claim) :
    review check_e810d1c5a589_8 e c = .matchesText ↔ applies check_e810d1c5a589_8 e c :=
  matches_iff check_e810d1c5a589_8 e c
example : tests check_e810d1c5a589_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第二十四条（节选）　鼓励开展文明城市（县城）、文明村镇、文明单位、文明社区、文明校园、文明行业、文明景区、文明家庭以及青年文明号等精神文明创建活动。
鼓励事项
-/
def check_e810d1c5a589_24 : Rule := ⟨.encourage, "", none, "开展文明城市（县城）、文明村镇、文明单位、文明社区、文明校园、文明行业、文明景区、文明家庭以及青年文明号等精神文明创建活动"⟩
theorem rule_e810d1c5a589_24 (e : Evidence) (c : Claim) :
    review check_e810d1c5a589_24 e c = .matchesText ↔ applies check_e810d1c5a589_24 e c :=
  matches_iff check_e810d1c5a589_24 e c
example : tests check_e810d1c5a589_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第三十三条（节选）　鼓励国家机关专用停车场在法定节假日向社会免费开放。
鼓励事项
-/
def check_75f9b2eea2da_33 : Rule := ⟨.encourage, "", none, "国家机关专用停车场在法定节假日向社会免费开放"⟩
theorem rule_75f9b2eea2da_33 (e : Evidence) (c : Claim) :
    review check_75f9b2eea2da_33 e c = .matchesText ↔ applies check_75f9b2eea2da_33 e c :=
  matches_iff check_75f9b2eea2da_33 e c
example : tests check_75f9b2eea2da_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第二十五条（节选）　鼓励有条件的乡（镇）人民政府建立垃圾收集处理设施。
鼓励事项
-/
def check_f1fafba5e8d3_25 : Rule := ⟨.encourage, "", some "有条件的", "乡（镇）人民政府建立垃圾收集处理设施"⟩
theorem rule_f1fafba5e8d3_25 (e : Evidence) (c : Claim) :
    review check_f1fafba5e8d3_25 e c = .matchesText ↔ applies check_f1fafba5e8d3_25 e c :=
  matches_iff check_f1fafba5e8d3_25 e c
example : tests check_f1fafba5e8d3_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第二十六条（节选）　鼓励城镇污水管网向周边村庄延伸覆盖。
鼓励事项
-/
def check_f1fafba5e8d3_26 : Rule := ⟨.encourage, "", none, "城镇污水管网向周边村庄延伸覆盖"⟩
theorem rule_f1fafba5e8d3_26 (e : Evidence) (c : Claim) :
    review check_f1fafba5e8d3_26 e c = .matchesText ↔ applies check_f1fafba5e8d3_26 e c :=
  matches_iff check_f1fafba5e8d3_26 e c
example : tests check_f1fafba5e8d3_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十四条（节选）　鼓励民宿经营者为消费者提供线上预订、信息查询、便捷支付等信息化服务。
鼓励事项
-/
def check_2f93ba61a67d_14 : Rule := ⟨.encourage, "", none, "民宿经营者为消费者提供线上预订、信息查询、便捷支付等信息化服务"⟩
theorem rule_2f93ba61a67d_14 (e : Evidence) (c : Claim) :
    review check_2f93ba61a67d_14 e c = .matchesText ↔ applies check_2f93ba61a67d_14 e c :=
  matches_iff check_2f93ba61a67d_14 e c
example : tests check_2f93ba61a67d_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四条（节选）　鼓励流域内村（居）民委员会将流域生态保护与修复纳入村规民约（居民公约）。
鼓励事项
-/
def check_597826c4111f_4 : Rule := ⟨.encourage, "", none, "流域内村（居）民委员会将流域生态保护与修复纳入村规民约（居民公约）"⟩
theorem rule_597826c4111f_4 (e : Evidence) (c : Claim) :
    review check_597826c4111f_4 e c = .matchesText ↔ applies check_597826c4111f_4 e c :=
  matches_iff check_597826c4111f_4 e c
example : tests check_597826c4111f_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二十八条（节选）　鼓励煤炭采选企业将矿井水处理达标后优先回用于工业、农业和生态环境用水。
鼓励事项
-/
def check_597826c4111f_28 : Rule := ⟨.encourage, "", none, "煤炭采选企业将矿井水处理达标后优先回用于工业、农业和生态环境用水"⟩
theorem rule_597826c4111f_28 (e : Evidence) (c : Claim) :
    review check_597826c4111f_28 e c = .matchesText ↔ applies check_597826c4111f_28 e c :=
  matches_iff check_597826c4111f_28 e c
example : tests check_597826c4111f_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第五十二条（节选）　鼓励通过和解、调解等途径解决物业管理活动纠纷。
鼓励事项
-/
def check_c1de956f4ed7_52 : Rule := ⟨.encourage, "", none, "通过和解、调解等途径解决物业管理活动纠纷"⟩
theorem rule_c1de956f4ed7_52 (e : Evidence) (c : Claim) :
    review check_c1de956f4ed7_52 e c = .matchesText ↔ applies check_c1de956f4ed7_52 e c :=
  matches_iff check_c1de956f4ed7_52 e c
example : tests check_c1de956f4ed7_52 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二十五条（节选）　鼓励有条件的专用和自用充电基础设施向社会公众开放。
鼓励事项
-/
def check_9fda3f706ca9_25 : Rule := ⟨.encourage, "", some "有条件的", "专用和自用充电基础设施向社会公众开放"⟩
theorem rule_9fda3f706ca9_25 (e : Evidence) (c : Claim) :
    review check_9fda3f706ca9_25 e c = .matchesText ↔ applies check_9fda3f706ca9_25 e c :=
  matches_iff check_9fda3f706ca9_25 e c
example : tests check_9fda3f706ca9_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二十七条（节选）　鼓励充电基础设施运营企业为其面向社会开放的公用充电基础设施购买安全责任保险。
鼓励事项
-/
def check_9fda3f706ca9_27 : Rule := ⟨.encourage, "", none, "充电基础设施运营企业为其面向社会开放的公用充电基础设施购买安全责任保险"⟩
theorem rule_9fda3f706ca9_27 (e : Evidence) (c : Claim) :
    review check_9fda3f706ca9_27 e c = .matchesText ↔ applies check_9fda3f706ca9_27 e c :=
  matches_iff check_9fda3f706ca9_27 e c
example : tests check_9fda3f706ca9_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二十八条（节选）　鼓励在具备条件的加油（气）站配建公共快充和换电设施。
鼓励事项
-/
def check_9fda3f706ca9_28 : Rule := ⟨.encourage, "", none, "在具备条件的加油（气）站配建公共快充和换电设施"⟩
theorem rule_9fda3f706ca9_28 (e : Evidence) (c : Claim) :
    review check_9fda3f706ca9_28 e c = .matchesText ↔ applies check_9fda3f706ca9_28 e c :=
  matches_iff check_9fda3f706ca9_28 e c
example : tests check_9fda3f706ca9_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二十九条（节选）　鼓励电动汽车用户参与智能有序充电和车网互动。
鼓励事项
-/
def check_9fda3f706ca9_29 : Rule := ⟨.encourage, "", none, "电动汽车用户参与智能有序充电和车网互动"⟩
theorem rule_9fda3f706ca9_29 (e : Evidence) (c : Claim) :
    review check_9fda3f706ca9_29 e c = .matchesText ↔ applies check_9fda3f706ca9_29 e c :=
  matches_iff check_9fda3f706ca9_29 e c
example : tests check_9fda3f706ca9_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第十一条（节选）　鼓励电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合强制性国家标准的电动车。
鼓励事项
-/
def check_148d9875ddd9_11 : Rule := ⟨.encourage, "", none, "电动车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动车和不符合强制性国家标准的电动车"⟩
theorem rule_148d9875ddd9_11 (e : Evidence) (c : Claim) :
    review check_148d9875ddd9_11 e c = .matchesText ↔ applies check_148d9875ddd9_11 e c :=
  matches_iff check_148d9875ddd9_11 e c
example : tests check_148d9875ddd9_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十二条（节选）　鼓励和支持在电动车集中停放场所设置充电设施。
鼓励与支持事项
-/
def check_148d9875ddd9_32 : Rule := ⟨.both, "", none, "在电动车集中停放场所设置充电设施"⟩
theorem rule_148d9875ddd9_32 (e : Evidence) (c : Claim) :
    review check_148d9875ddd9_32 e c = .matchesText ↔ applies check_148d9875ddd9_32 e c :=
  matches_iff check_148d9875ddd9_32 e c
example : tests check_148d9875ddd9_32 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十七条（节选）　鼓励电动自行车所有人投保第三者责任险、人身意外伤害险等相关保险。
鼓励事项
-/
def check_148d9875ddd9_37 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任险、人身意外伤害险等相关保险"⟩
theorem rule_148d9875ddd9_37 (e : Evidence) (c : Claim) :
    review check_148d9875ddd9_37 e c = .matchesText ↔ applies check_148d9875ddd9_37 e c :=
  matches_iff check_148d9875ddd9_37 e c
example : tests check_148d9875ddd9_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第六条（节选）　鼓励电梯使用、维护保养等单位和检验、检测机构投保电梯安全责任保险。
鼓励事项
-/
def check_902c95b2f951_6 : Rule := ⟨.encourage, "", none, "电梯使用、维护保养等单位和检验、检测机构投保电梯安全责任保险"⟩
theorem rule_902c95b2f951_6 (e : Evidence) (c : Claim) :
    review check_902c95b2f951_6 e c = .matchesText ↔ applies check_902c95b2f951_6 e c :=
  matches_iff check_902c95b2f951_6 e c
example : tests check_902c95b2f951_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第十三条（节选）　鼓励电梯机房内加装空气调节器等环境温度控制设施、设备。
鼓励事项
-/
def check_902c95b2f951_13 : Rule := ⟨.encourage, "", none, "电梯机房内加装空气调节器等环境温度控制设施、设备"⟩
theorem rule_902c95b2f951_13 (e : Evidence) (c : Claim) :
    review check_902c95b2f951_13 e c = .matchesText ↔ applies check_902c95b2f951_13 e c :=
  matches_iff check_902c95b2f951_13 e c
example : tests check_902c95b2f951_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
