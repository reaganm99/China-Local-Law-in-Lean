import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第七条（节选）　鼓励、支持经营者为落实全民健身计划和培育优秀体育人才服务。
鼓励与支持事项
-/
def check_cb23beb2c0ac_7 : Rule := ⟨.both, "", none, "经营者为落实全民健身计划和培育优秀体育人才服务"⟩
theorem rule_cb23beb2c0ac_7 (e : Evidence) (c : Claim) :
    review check_cb23beb2c0ac_7 e c = .matchesText ↔ applies check_cb23beb2c0ac_7 e c :=
  matches_iff check_cb23beb2c0ac_7 e c
example : tests check_cb23beb2c0ac_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十一条（节选）　鼓励域内外旅行社经营本市旅游线路；
鼓励事项
-/
def check_81282ad65c31_11 : Rule := ⟨.encourage, "", none, "域内外旅行社经营本市旅游线路"⟩
theorem rule_81282ad65c31_11 (e : Evidence) (c : Claim) :
    review check_81282ad65c31_11 e c = .matchesText ↔ applies check_81282ad65c31_11 e c :=
  matches_iff check_81282ad65c31_11 e c
example : tests check_81282ad65c31_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第十四条（节选）　鼓励公民、法人和其他组织利用森林资源、农村田园景观、自然风光、乡村民俗和设施农业等发展旅游经济实体。
鼓励事项
-/
def check_81282ad65c31_14 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织利用森林资源、农村田园景观、自然风光、乡村民俗和设施农业等发展旅游经济实体"⟩
theorem rule_81282ad65c31_14 (e : Evidence) (c : Claim) :
    review check_81282ad65c31_14 e c = .matchesText ↔ applies check_81282ad65c31_14 e c :=
  matches_iff check_81282ad65c31_14 e c
example : tests check_81282ad65c31_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第八条（节选）　支持民营资本进入基础设施、公共事业、金融服务和社会事业等相关领域。
支持事项
-/
def check_80aaaaa7d9dc_8 : Rule := ⟨.support, "", none, "民营资本进入基础设施、公共事业、金融服务和社会事业等相关领域"⟩
theorem rule_80aaaaa7d9dc_8 (e : Evidence) (c : Claim) :
    review check_80aaaaa7d9dc_8 e c = .matchesText ↔ applies check_80aaaaa7d9dc_8 e c :=
  matches_iff check_80aaaaa7d9dc_8 e c
example : tests check_80aaaaa7d9dc_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第三十条（节选）　鼓励注册成立个体工商户和民营小微企业。
鼓励事项
-/
def check_80aaaaa7d9dc_30 : Rule := ⟨.encourage, "", none, "注册成立个体工商户和民营小微企业"⟩
theorem rule_80aaaaa7d9dc_30 (e : Evidence) (c : Claim) :
    review check_80aaaaa7d9dc_30 e c = .matchesText ↔ applies check_80aaaaa7d9dc_30 e c :=
  matches_iff check_80aaaaa7d9dc_30 e c
example : tests check_80aaaaa7d9dc_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第八条（节选）　鼓励单位和个人按照城市道路发展规划和年度建设计划投资城市道路建设。
鼓励事项
-/
def check_2a502540e6cd_8 : Rule := ⟨.encourage, "", none, "单位和个人按照城市道路发展规划和年度建设计划投资城市道路建设"⟩
theorem rule_2a502540e6cd_8 (e : Evidence) (c : Claim) :
    review check_2a502540e6cd_8 e c = .matchesText ↔ applies check_2a502540e6cd_8 e c :=
  matches_iff check_2a502540e6cd_8 e c
example : tests check_2a502540e6cd_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第八条（节选）　支持客运出租汽车行业实行规模化、公司化、品牌化经营；
支持事项
-/
def check_b84f5c8a54a7_8 : Rule := ⟨.support, "", none, "客运出租汽车行业实行规模化、公司化、品牌化经营"⟩
theorem rule_b84f5c8a54a7_8 (e : Evidence) (c : Claim) :
    review check_b84f5c8a54a7_8 e c = .matchesText ↔ applies check_b84f5c8a54a7_8 e c :=
  matches_iff check_b84f5c8a54a7_8 e c
example : tests check_b84f5c8a54a7_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十五条（节选）　鼓励有条件的村（居）民委员会、农村集体经济组织依法将农村集体经济收益用于本地老年人的居家养老服务需求。
鼓励事项
-/
def check_2adb98857260_15 : Rule := ⟨.encourage, "", some "有条件的", "村（居）民委员会、农村集体经济组织依法将农村集体经济收益用于本地老年人的居家养老服务需求"⟩
theorem rule_2adb98857260_15 (e : Evidence) (c : Claim) :
    review check_2adb98857260_15 e c = .matchesText ↔ applies check_2adb98857260_15 e c :=
  matches_iff check_2adb98857260_15 e c
example : tests check_2adb98857260_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第五条（节选）　鼓励社会各界对志愿服务活动进行捐赠、捐款。
鼓励事项
-/
def check_50f6d1ab0b4c_5 : Rule := ⟨.encourage, "", none, "社会各界对志愿服务活动进行捐赠、捐款"⟩
theorem rule_50f6d1ab0b4c_5 (e : Evidence) (c : Claim) :
    review check_50f6d1ab0b4c_5 e c = .matchesText ↔ applies check_50f6d1ab0b4c_5 e c :=
  matches_iff check_50f6d1ab0b4c_5 e c
example : tests check_50f6d1ab0b4c_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第九条（节选）　鼓励政务部门建立首席数据官制度。
鼓励事项
-/
def check_8ba5de0378f8_9 : Rule := ⟨.encourage, "", none, "政务部门建立首席数据官制度"⟩
theorem rule_8ba5de0378f8_9 (e : Evidence) (c : Claim) :
    review check_8ba5de0378f8_9 e c = .matchesText ↔ applies check_8ba5de0378f8_9 e c :=
  matches_iff check_8ba5de0378f8_9 e c
example : tests check_8ba5de0378f8_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第六条（节选）　鼓励公民、法人及其他组织主动参与文明行为促进工作。
鼓励事项
-/
def check_87b01219eacf_6 : Rule := ⟨.encourage, "", none, "公民、法人及其他组织主动参与文明行为促进工作"⟩
theorem rule_87b01219eacf_6 (e : Evidence) (c : Claim) :
    review check_87b01219eacf_6 e c = .matchesText ↔ applies check_87b01219eacf_6 e c :=
  matches_iff check_87b01219eacf_6 e c
example : tests check_87b01219eacf_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第十五条（节选）　鼓励承接城市公共设施经营、建设和房地产开发建设等单位在公共设施和建筑围挡上设置弘扬雷锋精神、践行社会主义核心价值观、建设全国文明城市等方面的公益广告。
鼓励事项
-/
def check_87b01219eacf_15 : Rule := ⟨.encourage, "", none, "承接城市公共设施经营、建设和房地产开发建设等单位在公共设施和建筑围挡上设置弘扬雷锋精神、践行社会主义核心价值观、建设全国文明城市等方面的公益广告"⟩
theorem rule_87b01219eacf_15 (e : Evidence) (c : Claim) :
    review check_87b01219eacf_15 e c = .matchesText ↔ applies check_87b01219eacf_15 e c :=
  matches_iff check_87b01219eacf_15 e c
example : tests check_87b01219eacf_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第十八条（节选）　鼓励企业和社会组织对职工、成员弘扬雷锋精神等文明行为进行表彰奖励。
鼓励事项
-/
def check_87b01219eacf_18 : Rule := ⟨.encourage, "", none, "企业和社会组织对职工、成员弘扬雷锋精神等文明行为进行表彰奖励"⟩
theorem rule_87b01219eacf_18 (e : Evidence) (c : Claim) :
    review check_87b01219eacf_18 e c = .matchesText ↔ applies check_87b01219eacf_18 e c :=
  matches_iff check_87b01219eacf_18 e c
example : tests check_87b01219eacf_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十六条（节选）　鼓励和支持公民、法人和其他组织参与未成年人活动场所的建设。
鼓励与支持事项
-/
def check_010531181eae_16 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与未成年人活动场所的建设"⟩
theorem rule_010531181eae_16 (e : Evidence) (c : Claim) :
    review check_010531181eae_16 e c = .matchesText ↔ applies check_010531181eae_16 e c :=
  matches_iff check_010531181eae_16 e c
example : tests check_010531181eae_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第二十一条（节选）　鼓励各类配建停车场委托停车企业进行专业化管理。
鼓励事项
-/
def check_6ed75a1ca7b4_21 : Rule := ⟨.encourage, "", none, "各类配建停车场委托停车企业进行专业化管理"⟩
theorem rule_6ed75a1ca7b4_21 (e : Evidence) (c : Claim) :
    review check_6ed75a1ca7b4_21 e c = .matchesText ↔ applies check_6ed75a1ca7b4_21 e c :=
  matches_iff check_6ed75a1ca7b4_21 e c
example : tests check_6ed75a1ca7b4_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第四条（节选）　鼓励和支持社会资本参与水土保持工作。
鼓励与支持事项
-/
def check_6a6006ead327_4 : Rule := ⟨.both, "", none, "社会资本参与水土保持工作"⟩
theorem rule_6a6006ead327_4 (e : Evidence) (c : Claim) :
    review check_6a6006ead327_4 e c = .matchesText ↔ applies check_6a6006ead327_4 e c :=
  matches_iff check_6a6006ead327_4 e c
example : tests check_6a6006ead327_4 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第二十五条（节选）　鼓励、支持单位和个人按河道整治规划投资治理、开发河道。
鼓励与支持事项
-/
def check_7bc2d5dfc859_25 : Rule := ⟨.both, "", none, "单位和个人按河道整治规划投资治理、开发河道"⟩
theorem rule_7bc2d5dfc859_25 (e : Evidence) (c : Claim) :
    review check_7bc2d5dfc859_25 e c = .matchesText ↔ applies check_7bc2d5dfc859_25 e c :=
  matches_iff check_7bc2d5dfc859_25 e c
example : tests check_7bc2d5dfc859_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第九条（节选）　鼓励社会其他组织和个人对法治宣传教育工作给予公益性投入。
鼓励事项
-/
def check_f7b888c6c7c2_9 : Rule := ⟨.encourage, "", none, "社会其他组织和个人对法治宣传教育工作给予公益性投入"⟩
theorem rule_f7b888c6c7c2_9 (e : Evidence) (c : Claim) :
    review check_f7b888c6c7c2_9 e c = .matchesText ↔ applies check_f7b888c6c7c2_9 e c :=
  matches_iff check_f7b888c6c7c2_9 e c
example : tests check_f7b888c6c7c2_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第十条（节选）　鼓励社会资本参与生活垃圾分类投放、收集、运输、处置、回收利用以及科技研发等活动。
鼓励事项
-/
def check_5bd3e7a2b4f3_10 : Rule := ⟨.encourage, "", none, "社会资本参与生活垃圾分类投放、收集、运输、处置、回收利用以及科技研发等活动"⟩
theorem rule_5bd3e7a2b4f3_10 (e : Evidence) (c : Claim) :
    review check_5bd3e7a2b4f3_10 e c = .matchesText ↔ applies check_5bd3e7a2b4f3_10 e c :=
  matches_iff check_5bd3e7a2b4f3_10 e c
example : tests check_5bd3e7a2b4f3_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第十四条（节选）　鼓励农贸市场和其他单位按照环保要求合理配置厨余垃圾就地处理设施。
鼓励事项
-/
def check_5bd3e7a2b4f3_14 : Rule := ⟨.encourage, "", none, "农贸市场和其他单位按照环保要求合理配置厨余垃圾就地处理设施"⟩
theorem rule_5bd3e7a2b4f3_14 (e : Evidence) (c : Claim) :
    review check_5bd3e7a2b4f3_14 e c = .matchesText ↔ applies check_5bd3e7a2b4f3_14 e c :=
  matches_iff check_5bd3e7a2b4f3_14 e c
example : tests check_5bd3e7a2b4f3_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第七条（节选）　鼓励和支持单位、个人通过捐赠、资助、志愿服务等方式参与红色资源保护利用活动。
鼓励与支持事项
-/
def check_b828ce1a951d_7 : Rule := ⟨.both, "", none, "单位、个人通过捐赠、资助、志愿服务等方式参与红色资源保护利用活动"⟩
theorem rule_b828ce1a951d_7 (e : Evidence) (c : Claim) :
    review check_b828ce1a951d_7 e c = .matchesText ↔ applies check_b828ce1a951d_7 e c :=
  matches_iff check_b828ce1a951d_7 e c
example : tests check_b828ce1a951d_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第十九条（节选）　鼓励组织和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆和方志馆等具备专业保管能力和配备专业人员的场所进行保管、展览和研究。
鼓励事项
-/
def check_b828ce1a951d_19 : Rule := ⟨.encourage, "", none, "组织和个人将收藏的红色物质资源捐赠或者出借给档案馆、博物馆、纪念馆、图书馆和方志馆等具备专业保管能力和配备专业人员的场所进行保管、展览和研究"⟩
theorem rule_b828ce1a951d_19 (e : Evidence) (c : Claim) :
    review check_b828ce1a951d_19 e c = .matchesText ↔ applies check_b828ce1a951d_19 e c :=
  matches_iff check_b828ce1a951d_19 e c
example : tests check_b828ce1a951d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十五条（节选）　鼓励自然人、法人和其他组织运用自媒体等方式宣传、展示、传播红色资源。
鼓励事项
-/
def check_b828ce1a951d_25 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织运用自媒体等方式宣传、展示、传播红色资源"⟩
theorem rule_b828ce1a951d_25 (e : Evidence) (c : Claim) :
    review check_b828ce1a951d_25 e c = .matchesText ↔ applies check_b828ce1a951d_25 e c :=
  matches_iff check_b828ce1a951d_25 e c
example : tests check_b828ce1a951d_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十六条（节选）　鼓励老党员、老干部、老战士、英雄模范、退役军人、烈士亲属等参加红色资源保护利用活动。
鼓励事项
-/
def check_b828ce1a951d_26 : Rule := ⟨.encourage, "", none, "老党员、老干部、老战士、英雄模范、退役军人、烈士亲属等参加红色资源保护利用活动"⟩
theorem rule_b828ce1a951d_26 (e : Evidence) (c : Claim) :
    review check_b828ce1a951d_26 e c = .matchesText ↔ applies check_b828ce1a951d_26 e c :=
  matches_iff check_b828ce1a951d_26 e c
example : tests check_b828ce1a951d_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二十七条（节选）　鼓励在爱国主义教育示范基地、红色旧址遗址、纪念设施或者场所开展中国共产党党员、中国共产主义青年团团员、中国少年先锋队队员宣誓等活动。
鼓励事项
-/
def check_b828ce1a951d_27 : Rule := ⟨.encourage, "", none, "在爱国主义教育示范基地、红色旧址遗址、纪念设施或者场所开展中国共产党党员、中国共产主义青年团团员、中国少年先锋队队员宣誓等活动"⟩
theorem rule_b828ce1a951d_27 (e : Evidence) (c : Claim) :
    review check_b828ce1a951d_27 e c = .matchesText ↔ applies check_b828ce1a951d_27 e c :=
  matches_iff check_b828ce1a951d_27 e c
example : tests check_b828ce1a951d_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十七条（节选）　鼓励医疗机构开展为老年人义诊活动。
鼓励事项
-/
def check_1d737ae02982_17 : Rule := ⟨.encourage, "", none, "医疗机构开展为老年人义诊活动"⟩
theorem rule_1d737ae02982_17 (e : Evidence) (c : Claim) :
    review check_1d737ae02982_17 e c = .matchesText ↔ applies check_1d737ae02982_17 e c :=
  matches_iff check_1d737ae02982_17 e c
example : tests check_1d737ae02982_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十八条（节选）　鼓励企业开发、生产、经营老年人需要的生活用品和为老年人服务的项目。
鼓励事项
-/
def check_1d737ae02982_28 : Rule := ⟨.encourage, "", none, "企业开发、生产、经营老年人需要的生活用品和为老年人服务的项目"⟩
theorem rule_1d737ae02982_28 (e : Evidence) (c : Claim) :
    review check_1d737ae02982_28 e c = .matchesText ↔ applies check_1d737ae02982_28 e c :=
  matches_iff check_1d737ae02982_28 e c
example : tests check_1d737ae02982_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第八条（节选）　鼓励和支持公民、法人和其他组织开展自主创新活动。
鼓励与支持事项
-/
def check_a3d245287a44_8 : Rule := ⟨.both, "", none, "公民、法人和其他组织开展自主创新活动"⟩
theorem rule_a3d245287a44_8 (e : Evidence) (c : Claim) :
    review check_a3d245287a44_8 e c = .matchesText ↔ applies check_a3d245287a44_8 e c :=
  matches_iff check_a3d245287a44_8 e c
example : tests check_a3d245287a44_8 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第十五条（节选）　鼓励高等学校、科研机构、企业事业组织、各类中介机构为农业提供科学技术服务和技术培训。
鼓励事项
-/
def check_a3d245287a44_15 : Rule := ⟨.encourage, "", none, "高等学校、科研机构、企业事业组织、各类中介机构为农业提供科学技术服务和技术培训"⟩
theorem rule_a3d245287a44_15 (e : Evidence) (c : Claim) :
    review check_a3d245287a44_15 e c = .matchesText ↔ applies check_a3d245287a44_15 e c :=
  matches_iff check_a3d245287a44_15 e c
example : tests check_a3d245287a44_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第十六条（节选）　鼓励和支持高等学校、科研机构、企业、科学技术社团、科学技术人员依法开展国内外科学技术合作与交流。
鼓励与支持事项
-/
def check_a3d245287a44_16 : Rule := ⟨.both, "", none, "高等学校、科研机构、企业、科学技术社团、科学技术人员依法开展国内外科学技术合作与交流"⟩
theorem rule_a3d245287a44_16 (e : Evidence) (c : Claim) :
    review check_a3d245287a44_16 e c = .matchesText ↔ applies check_a3d245287a44_16 e c :=
  matches_iff check_a3d245287a44_16 e c
example : tests check_a3d245287a44_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第二十四条（节选）　鼓励高等学校、科研机构面向我市开展科技成果转化和技术转移。
鼓励事项
-/
def check_a3d245287a44_24 : Rule := ⟨.encourage, "", none, "高等学校、科研机构面向我市开展科技成果转化和技术转移"⟩
theorem rule_a3d245287a44_24 (e : Evidence) (c : Claim) :
    review check_a3d245287a44_24 e c = .matchesText ↔ applies check_a3d245287a44_24 e c :=
  matches_iff check_a3d245287a44_24 e c
example : tests check_a3d245287a44_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第二十六条（节选）　鼓励企业、个人和其他组织依法设立科技企业孵化器、技术评估机构、技术经纪机构、科技咨询服务机构、专利代理机构等科学技术中介服务机构。
鼓励事项
-/
def check_a3d245287a44_26 : Rule := ⟨.encourage, "", none, "企业、个人和其他组织依法设立科技企业孵化器、技术评估机构、技术经纪机构、科技咨询服务机构、专利代理机构等科学技术中介服务机构"⟩
theorem rule_a3d245287a44_26 (e : Evidence) (c : Claim) :
    review check_a3d245287a44_26 e c = .matchesText ↔ applies check_a3d245287a44_26 e c :=
  matches_iff check_a3d245287a44_26 e c
example : tests check_a3d245287a44_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
