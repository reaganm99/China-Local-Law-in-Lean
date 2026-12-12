import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第三条（节选）　专利工作应当遵循激励创造、有效运用、依法保护、科学管理的原则。
并列原则核对
-/
def check_a1bbd7e17e95_3 : Rule := ⟨.principles, "专利工作", "遵循", "激励创造", ["有效运用", "依法保护", "科学管理"]⟩
theorem rule_a1bbd7e17e95_3 (e : Evidence) :
    review check_a1bbd7e17e95_3 e = .unmet ↔ gap check_a1bbd7e17e95_3 e :=
  gap_iff check_a1bbd7e17e95_3 e
example : tests check_a1bbd7e17e95_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d438cb134e
原文节选
第十一条（节选）　学校举办者提供的教育教学和生活设施、设备应当符合国家规定的消防、抗震等安全质量标准。
标准规范核对
-/
def check_86f0be16c33f_11 : Rule := ⟨.technical, "学校举办者提供的教育教学和生活设施、设备", "符合", "国家规定的消防、抗震等安全质量标准", []⟩
theorem rule_86f0be16c33f_11 (e : Evidence) :
    review check_86f0be16c33f_11 e = .unmet ↔ gap check_86f0be16c33f_11 e :=
  gap_iff check_86f0be16c33f_11 e
example : tests check_86f0be16c33f_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
原文节选
第四十九条（节选）　加装电梯应当遵循业主自愿、社区引导、充分协商、保障安全、依法监管的原则。
并列原则核对
-/
def check_f5f9713e0230_49 : Rule := ⟨.principles, "加装电梯", "遵循", "业主自愿", ["社区引导", "充分协商", "保障安全", "依法监管"]⟩
theorem rule_f5f9713e0230_49 (e : Evidence) :
    review check_f5f9713e0230_49 e = .unmet ↔ gap check_f5f9713e0230_49 e :=
  gap_iff check_f5f9713e0230_49 e
example : tests check_f5f9713e0230_49 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十八条（节选）　停车设施建设应当符合国家、省规定的技术规范和标准。
标准规范核对
-/
def check_baf0b35fe86c_18 : Rule := ⟨.technical, "停车设施建设", "符合", "国家、省规定的技术规范和标准", []⟩
theorem rule_baf0b35fe86c_18 (e : Evidence) :
    review check_baf0b35fe86c_18 e = .unmet ↔ gap check_baf0b35fe86c_18 e :=
  gap_iff check_baf0b35fe86c_18 e
example : tests check_baf0b35fe86c_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第八条（节选）　任何单位和个人应当遵守公园和广场管理规定，
规定要求核对
-/
def check_9884e0b93c7b_8 : Rule := ⟨.provisions, "任何单位和个人", "遵守", "公园和广场管理规定", []⟩
theorem rule_9884e0b93c7b_8 (e : Evidence) :
    review check_9884e0b93c7b_8 e = .unmet ↔ gap check_9884e0b93c7b_8 e :=
  gap_iff check_9884e0b93c7b_8 e
example : tests check_9884e0b93c7b_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第十条（节选）　游憩设施和服务设施应当符合国家安全、环保标准以及公园和广场规划。
规划方案核对
-/
def check_9884e0b93c7b_10 : Rule := ⟨.planning, "游憩设施和服务设施", "符合", "国家安全、环保标准以及公园和广场规划", []⟩
theorem rule_9884e0b93c7b_10 (e : Evidence) :
    review check_9884e0b93c7b_10 e = .unmet ↔ gap check_9884e0b93c7b_10 e :=
  gap_iff check_9884e0b93c7b_10 e
example : tests check_9884e0b93c7b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第十五条（节选）　控制性详细规划必须符合城市、镇总体规划，
规划方案核对
-/
def check_a3a759068a4b_15 : Rule := ⟨.planning, "控制性详细规划", "符合", "城市、镇总体规划", []⟩
theorem rule_a3a759068a4b_15 (e : Evidence) :
    review check_a3a759068a4b_15 e = .unmet ↔ gap check_a3a759068a4b_15 e :=
  gap_iff check_a3a759068a4b_15 e
example : tests check_a3a759068a4b_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第五条（节选）　中小学校、幼儿园的规划建设应当坚持规划优先、资金保障、布局合理、建设配套的原则，
并列原则核对
-/
def check_9ad8c88dbd6b_5 : Rule := ⟨.principles, "中小学校、幼儿园的规划建设", "坚持", "规划优先", ["资金保障", "布局合理", "建设配套"]⟩
theorem rule_9ad8c88dbd6b_5 (e : Evidence) :
    review check_9ad8c88dbd6b_5 e = .unmet ↔ gap check_9ad8c88dbd6b_5 e :=
  gap_iff check_9ad8c88dbd6b_5 e
example : tests check_9ad8c88dbd6b_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第十九条（节选）　电力、通信等设施应当符合国家规定的架设、运行标准。
标准规范核对
-/
def check_f26ccb379476_19 : Rule := ⟨.technical, "电力、通信等设施", "符合", "国家规定的架设、运行标准", []⟩
theorem rule_f26ccb379476_19 (e : Evidence) :
    review check_f26ccb379476_19 e = .unmet ↔ gap check_f26ccb379476_19 e :=
  gap_iff check_f26ccb379476_19 e
example : tests check_f26ccb379476_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第二十七条（节选）　利用站牌、候车亭、公交车辆等发布广告的，应当遵守广告管理法律、法规规定，
规定要求核对
-/
def check_f26ccb379476_27 : Rule := ⟨.provisions, "利用站牌、候车亭、公交车辆等发布广告的，", "遵守", "广告管理法律、法规规定", []⟩
theorem rule_f26ccb379476_27 (e : Evidence) :
    review check_f26ccb379476_27 e = .unmet ↔ gap check_f26ccb379476_27 e :=
  gap_iff check_f26ccb379476_27 e
example : tests check_f26ccb379476_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第十四条（节选）　城市建筑物、街道、公共场所、园林绿化、公共设施、广告和标志的设置等应当符合国家和省、市的城市容貌标准。
标准规范核对
-/
def check_093afb1bf54f_14 : Rule := ⟨.technical, "城市建筑物、街道、公共场所、园林绿化、公共设施、广告和标志的设置等", "符合", "国家和省、市的城市容貌标准", []⟩
theorem rule_093afb1bf54f_14 (e : Evidence) :
    review check_093afb1bf54f_14 e = .unmet ↔ gap check_093afb1bf54f_14 e :=
  gap_iff check_093afb1bf54f_14 e
example : tests check_093afb1bf54f_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第三条（节选）　城市河渠的保护管理，应当坚持统一规划、综合治理、科学管理、保护优先、合理利用的原则。
并列原则核对
-/
def check_cb13cb02385b_3 : Rule := ⟨.principles, "城市河渠的保护管理，", "坚持", "统一规划", ["综合治理", "科学管理", "保护优先", "合理利用"]⟩
theorem rule_cb13cb02385b_3 (e : Evidence) :
    review check_cb13cb02385b_3 e = .unmet ↔ gap check_cb13cb02385b_3 e :=
  gap_iff check_cb13cb02385b_3 e
example : tests check_cb13cb02385b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十二条（节选）　城市河渠保护管理规划应当符合洛阳市国土空间规划及流域相关规划，
规划方案核对
-/
def check_cb13cb02385b_12 : Rule := ⟨.planning, "城市河渠保护管理规划", "符合", "洛阳市国土空间规划及流域相关规划", []⟩
theorem rule_cb13cb02385b_12 (e : Evidence) :
    review check_cb13cb02385b_12 e = .unmet ↔ gap check_cb13cb02385b_12 e :=
  gap_iff check_cb13cb02385b_12 e
example : tests check_cb13cb02385b_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市河渠管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4001f1675a
原文节选
第十五条（节选）　在城市河渠规划控制线内建设工程项目的，必须符合城市河渠保护管理规划，
规划方案核对
-/
def check_cb13cb02385b_15 : Rule := ⟨.planning, "在城市河渠规划控制线内建设工程项目的，", "符合", "城市河渠保护管理规划", []⟩
theorem rule_cb13cb02385b_15 (e : Evidence) :
    review check_cb13cb02385b_15 e = .unmet ↔ gap check_cb13cb02385b_15 e :=
  gap_iff check_cb13cb02385b_15 e
example : tests check_cb13cb02385b_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第十九条（节选）　城市轨道交通建设必须坚持先勘察、后设计、再施工的原则，
并列原则核对
-/
def check_cbeff2c52096_19 : Rule := ⟨.principles, "城市轨道交通建设", "坚持", "先勘察", ["后设计", "再施工"]⟩
theorem rule_cbeff2c52096_19 (e : Evidence) :
    review check_cbeff2c52096_19 e = .unmet ↔ gap check_cbeff2c52096_19 e :=
  gap_iff check_cbeff2c52096_19 e
example : tests check_cbeff2c52096_19 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十五条（节选）　在本市销售、办理注册登记及行驶的机动车船、非道路移动机械及其发动机，应当符合国家大气污染物排放标准和本省执行的大气污染物排放标准。
标准规范核对
-/
def check_93b9ec6be6c3_25 : Rule := ⟨.technical, "在本市销售、办理注册登记及行驶的机动车船、非道路移动机械及其发动机，", "符合", "国家大气污染物排放标准和本省执行的大气污染物排放标准", []⟩
theorem rule_93b9ec6be6c3_25 (e : Evidence) :
    review check_93b9ec6be6c3_25 e = .unmet ↔ gap check_93b9ec6be6c3_25 e :=
  gap_iff check_93b9ec6be6c3_25 e
example : tests check_93b9ec6be6c3_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bcdaa0aa0
原文节选
第十二条（节选）　旅游项目开发应当遵守国家和省、市节能减排、环境保护规定，
规定要求核对
-/
def check_e01f23aefe45_12 : Rule := ⟨.provisions, "旅游项目开发", "遵守", "国家和省、市节能减排、环境保护规定", []⟩
theorem rule_e01f23aefe45_12 (e : Evidence) :
    review check_e01f23aefe45_12 e = .unmet ↔ gap check_e01f23aefe45_12 e :=
  gap_iff check_e01f23aefe45_12 e
example : tests check_e01f23aefe45_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十二条（节选）　位于历史文化名城、名镇、名村、街区以及传统村落保护范围内的民宿选址，应当符合相关保护规划。
规划方案核对
-/
def check_b15aa76890a7_12 : Rule := ⟨.planning, "位于历史文化名城、名镇、名村、街区以及传统村落保护范围内的民宿选址，", "符合", "相关保护规划", []⟩
theorem rule_b15aa76890a7_12 (e : Evidence) :
    review check_b15aa76890a7_12 e = .unmet ↔ gap check_b15aa76890a7_12 e :=
  gap_iff check_b15aa76890a7_12 e
example : tests check_b15aa76890a7_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第二十四条（节选）　民宿建筑应当符合国家、省有关房屋结构安全、消防安全的标准和要求。
规定要求核对
-/
def check_b15aa76890a7_24 : Rule := ⟨.provisions, "民宿建筑", "符合", "国家、省有关房屋结构安全、消防安全的标准和要求", []⟩
theorem rule_b15aa76890a7_24 (e : Evidence) :
    review check_b15aa76890a7_24 e = .unmet ↔ gap check_b15aa76890a7_24 e :=
  gap_iff check_b15aa76890a7_24 e
example : tests check_b15aa76890a7_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第八条（节选）　开发、利用水资源应当符合水资源综合规划、水资源保护规划等要求，
规定要求核对
-/
def check_a9d4d3f23301_8 : Rule := ⟨.provisions, "开发、利用水资源", "符合", "水资源综合规划、水资源保护规划等要求", []⟩
theorem rule_a9d4d3f23301_8 (e : Evidence) :
    review check_a9d4d3f23301_8 e = .unmet ↔ gap check_a9d4d3f23301_8 e :=
  gap_iff check_a9d4d3f23301_8 e
example : tests check_a9d4d3f23301_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十八条（节选）　地下水源热泵系统的建设与管理应当符合国家相关技术规范，
标准规范核对
-/
def check_a9d4d3f23301_18 : Rule := ⟨.technical, "地下水源热泵系统的建设与管理", "符合", "国家相关技术规范", []⟩
theorem rule_a9d4d3f23301_18 (e : Evidence) :
    review check_a9d4d3f23301_18 e = .unmet ↔ gap check_a9d4d3f23301_18 e :=
  gap_iff check_a9d4d3f23301_18 e
example : tests check_a9d4d3f23301_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十二条（节选）　公园内进行绿地和各项配套设施建设，应当符合城市总体规划和公园规划，
规划方案核对
-/
def check_2c8faa8e105d_12 : Rule := ⟨.planning, "公园内进行绿地和各项配套设施建设，", "符合", "城市总体规划和公园规划", []⟩
theorem rule_2c8faa8e105d_12 (e : Evidence) :
    review check_2c8faa8e105d_12 e = .unmet ↔ gap check_2c8faa8e105d_12 e :=
  gap_iff check_2c8faa8e105d_12 e
example : tests check_2c8faa8e105d_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第四条（节选）　湿地保护应当坚持保护优先、严格管理、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_feaebb307d06_4 : Rule := ⟨.principles, "湿地保护", "坚持", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_feaebb307d06_4 (e : Evidence) :
    review check_feaebb307d06_4 e = .unmet ↔ gap check_feaebb307d06_4 e :=
  gap_iff check_feaebb307d06_4 e
example : tests check_feaebb307d06_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第十三条（节选）　管道燃气特许经营应当遵循公开、公平、公正和公共利益优先的原则。
并列原则核对
-/
def check_615ac503356b_13 : Rule := ⟨.principles, "管道燃气特许经营", "遵循", "公开", ["公平", "公正和公共利益优先"]⟩
theorem rule_615ac503356b_13 (e : Evidence) :
    review check_615ac503356b_13 e = .unmet ↔ gap check_615ac503356b_13 e :=
  gap_iff check_615ac503356b_13 e
example : tests check_615ac503356b_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三条（节选）　节约用水应当遵循计划用水、科学开发、循环利用、惠及民生的原则，
并列原则核对
-/
def check_e0e9044255aa_3 : Rule := ⟨.principles, "节约用水", "遵循", "计划用水", ["科学开发", "循环利用", "惠及民生"]⟩
theorem rule_e0e9044255aa_3 (e : Evidence) :
    review check_e0e9044255aa_3 e = .unmet ↔ gap check_e0e9044255aa_3 e :=
  gap_iff check_e0e9044255aa_3 e
example : tests check_e0e9044255aa_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第十四条（节选）　在道路上行驶的机动车应当符合机动车安全技术要求。
标准规范核对
-/
def check_1a070ede4f66_14 : Rule := ⟨.technical, "在道路上行驶的机动车", "符合", "机动车安全技术要求", []⟩
theorem rule_1a070ede4f66_14 (e : Evidence) :
    review check_1a070ede4f66_14 e = .unmet ↔ gap check_1a070ede4f66_14 e :=
  gap_iff check_1a070ede4f66_14 e
example : tests check_1a070ede4f66_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第三条（节选）　供热应当遵循统筹规划、优化配置、节能环保、规范服务、安全便民、强化监管的原则。
并列原则核对
-/
def check_1a591a385af0_3 : Rule := ⟨.principles, "供热", "遵循", "统筹规划", ["优化配置", "节能环保", "规范服务", "安全便民", "强化监管"]⟩
theorem rule_1a591a385af0_3 (e : Evidence) :
    review check_1a591a385af0_3 e = .unmet ↔ gap check_1a591a385af0_3 e :=
  gap_iff check_1a591a385af0_3 e
example : tests check_1a591a385af0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《洛阳市龙门石窟保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d68aad1582
原文节选
第三条（节选）　龙门景区的保护和管理应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_6b80aebe99ad_3 : Rule := ⟨.principles, "龙门景区的保护和管理", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_6b80aebe99ad_3 (e : Evidence) :
    review check_6b80aebe99ad_3 e = .unmet ↔ gap check_6b80aebe99ad_3 e :=
  gap_iff check_6b80aebe99ad_3 e
example : tests check_6b80aebe99ad_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
