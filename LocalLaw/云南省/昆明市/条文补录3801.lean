import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第四条（节选）　公共汽车客运应当遵循政府主导、社会参与、统筹规划、优先发展、安全运营、方便群众的原则。
原则适用核对
-/
def check_d63762267307_4 : Rule := ⟨"公共汽车客运", none, .principle, "政府主导、社会参与、统筹规划、优先发展、安全运营、方便群众的原则",
    "政府主导、社会参与、统筹规划、优先发展、安全运营、方便群众的原则", [], none⟩
theorem rule_d63762267307_4 (e : Evidence) :
    review check_d63762267307_4 e = .unmet ↔ gap check_d63762267307_4 e :=
  gap_iff check_d63762267307_4 e
example : tests check_d63762267307_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第十二条（节选）　市、县（市、区）人民政府应当按照统一规划、统一管理、站运分离、资源共享、有偿使用的原则，逐步推进公共汽车客运场站设施运营与公共汽车客运线路运营分离。
依规办理核对
-/
def check_d63762267307_12 : Rule := ⟨"市、县（市、区）人民政府", none, .applyRule, "统一规划、统一管理、站运分离、资源共享、有偿使用的原则",
    "统一规划、统一管理、站运分离、资源共享、有偿使用的原则", [], some "逐步推进公共汽车客运场站设施运营与公共汽车客运线路运营分离"⟩
theorem rule_d63762267307_12 (e : Evidence) :
    review check_d63762267307_12 e = .unmet ↔ gap check_d63762267307_12 e :=
  gap_iff check_d63762267307_12 e
example : tests check_d63762267307_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e93416e2
原文节选
第十六条（节选）　公园内经营场所设置门头招牌，应当符合有关规定。
符合要求核对
-/
def check_e033b96895f6_16 : Rule := ⟨"公园内经营场所设置门头招牌，", none, .matchRule, "有关规定",
    "有关规定", [], none⟩
theorem rule_e033b96895f6_16 (e : Evidence) :
    review check_e033b96895f6_16 e = .unmet ↔ gap check_e033b96895f6_16 e :=
  gap_iff check_e033b96895f6_16 e
example : tests check_e033b96895f6_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3d47722de
原文节选
第二条（节选）　本市行政区域内的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_989a2c6474d8_2 : Rule := ⟨"本市行政区域内的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_989a2c6474d8_2 (e : Evidence) :
    review check_989a2c6474d8_2 e = .unmet ↔ gap check_989a2c6474d8_2 e :=
  gap_iff check_989a2c6474d8_2 e
example : tests check_989a2c6474d8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_56aa018d56cd_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_56aa018d56cd_2 (e : Evidence) :
    review check_56aa018d56cd_2 e = .unmet ↔ gap check_56aa018d56cd_2 e :=
  gap_iff check_56aa018d56cd_2 e
example : tests check_56aa018d56cd_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第三条（节选）　工会劳动法律监督工作应当遵循依法监督、实事求是、依靠群众、与有关部门密切合作的原则。
原则适用核对
-/
def check_34dc228e38ec_3 : Rule := ⟨"工会劳动法律监督工作", none, .principle, "依法监督、实事求是、依靠群众、与有关部门密切合作的原则",
    "依法监督、实事求是、依靠群众、与有关部门密切合作的原则", [], none⟩
theorem rule_34dc228e38ec_3 (e : Evidence) :
    review check_34dc228e38ec_3 e = .unmet ↔ gap check_34dc228e38ec_3 e :=
  gap_iff check_34dc228e38ec_3 e
example : tests check_34dc228e38ec_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第三条（节选）　在本市行政区域内从事户外广告活动的广告主、广告经营者、广告发布者和其他广告参与者，应当遵守本条例。
遵守执行核对
-/
def check_9ba129a496f0_3 : Rule := ⟨"在本市行政区域内从事户外广告活动的广告主、广告经营者、广告发布者和其他广告参与者，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_9ba129a496f0_3 (e : Evidence) :
    review check_9ba129a496f0_3 e = .unmet ↔ gap check_9ba129a496f0_3 e :=
  gap_iff check_9ba129a496f0_3 e
example : tests check_9ba129a496f0_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第二条（节选）　凡在本市行政区域内从事旅游业监察和经营活动的单位、个人，应当遵守本条例。
遵守执行核对
-/
def check_16951e37d460_2 : Rule := ⟨"凡在本市行政区域内从事旅游业监察和经营活动的单位、个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_16951e37d460_2 (e : Evidence) :
    review check_16951e37d460_2 e = .unmet ↔ gap check_16951e37d460_2 e :=
  gap_iff check_16951e37d460_2 e
example : tests check_16951e37d460_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明市机动车客运行业治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d327ed125d
原文节选
第二条（节选）　本市行政区域内从事公共汽车、客运出租汽车、租赁车行和其它小型机动车客运的经营者、从业人员、行业协会以及乘客、租用者，应当遵守本条例。
遵守执行核对
-/
def check_2ef9a32d987f_2 : Rule := ⟨"本市行政区域内从事公共汽车、客运出租汽车、租赁车行和其它小型机动车客运的经营者、从业人员、行业协会以及乘客、租用者，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2ef9a32d987f_2 (e : Evidence) :
    review check_2ef9a32d987f_2 e = .unmet ↔ gap check_2ef9a32d987f_2 e :=
  gap_iff check_2ef9a32d987f_2 e
example : tests check_2ef9a32d987f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第三条（节选）　在水源保护区从事活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_846d07661d62_3 : Rule := ⟨"在水源保护区从事活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_846d07661d62_3 (e : Evidence) :
    review check_846d07661d62_3 e = .unmet ↔ gap check_846d07661d62_3 e :=
  gap_iff check_846d07661d62_3 e
example : tests check_846d07661d62_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第三条（节选）　本市管理、保护、开发和利用档案的国家机关、社会团体、企业事业单位和其他组织及个人，应当遵守本条例。
遵守执行核对
-/
def check_89fe06818301_3 : Rule := ⟨"本市管理、保护、开发和利用档案的国家机关、社会团体、企业事业单位和其他组织及个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_89fe06818301_3 (e : Evidence) :
    review check_89fe06818301_3 e = .unmet ↔ gap check_89fe06818301_3 e :=
  gap_iff check_89fe06818301_3 e
example : tests check_89fe06818301_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第二条（节选）　本市行政区域内的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_30b2145e9465_2 : Rule := ⟨"本市行政区域内的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_30b2145e9465_2 (e : Evidence) :
    review check_30b2145e9465_2 e = .unmet ↔ gap check_30b2145e9465_2 e :=
  gap_iff check_30b2145e9465_2 e
example : tests check_30b2145e9465_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第三条（节选）　在清水海范围内活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_09c65fb6cccb_3 : Rule := ⟨"在清水海范围内活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_09c65fb6cccb_3 (e : Evidence) :
    review check_09c65fb6cccb_3 e = .unmet ↔ gap check_09c65fb6cccb_3 e :=
  gap_iff check_09c65fb6cccb_3 e
example : tests check_09c65fb6cccb_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十七条（节选）　清真食品主辅原料应当符合清真要求。
符合要求核对
-/
def check_9134a8b2eaa8_17 : Rule := ⟨"清真食品主辅原料", none, .matchRule, "清真要求",
    "清真要求", [], none⟩
theorem rule_9134a8b2eaa8_17 (e : Evidence) :
    review check_9134a8b2eaa8_17 e = .unmet ↔ gap check_9134a8b2eaa8_17 e :=
  gap_iff check_9134a8b2eaa8_17 e
example : tests check_9134a8b2eaa8_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第三条（节选）　生活垃圾管理应当遵循政府推动、全民参与、城乡统筹、科学规划、因地制宜、简便易行的原则。
原则适用核对
-/
def check_8e05d4791ce3_3 : Rule := ⟨"生活垃圾管理", none, .principle, "政府推动、全民参与、城乡统筹、科学规划、因地制宜、简便易行的原则",
    "政府推动、全民参与、城乡统筹、科学规划、因地制宜、简便易行的原则", [], none⟩
theorem rule_8e05d4791ce3_3 (e : Evidence) :
    review check_8e05d4791ce3_3 e = .unmet ↔ gap check_8e05d4791ce3_3 e :=
  gap_iff check_8e05d4791ce3_3 e
example : tests check_8e05d4791ce3_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第二条（节选）　在石林风景名胜区内进行活动或者与石林风景名胜区保护相关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_55771e4f3040_2 : Rule := ⟨"在石林风景名胜区内进行活动或者与石林风景名胜区保护相关的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_55771e4f3040_2 (e : Evidence) :
    review check_55771e4f3040_2 e = .unmet ↔ gap check_55771e4f3040_2 e :=
  gap_iff check_55771e4f3040_2 e
example : tests check_55771e4f3040_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二条（节选）　凡在本市行政区域内从事能源开发、加工、经营、利用、管理及其相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_961704906fb9_2 : Rule := ⟨"凡在本市行政区域内从事能源开发、加工、经营、利用、管理及其相关活动的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_961704906fb9_2 (e : Evidence) :
    review check_961704906fb9_2 e = .unmet ↔ gap check_961704906fb9_2 e :=
  gap_iff check_961704906fb9_2 e
example : tests check_961704906fb9_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第二条（节选）　在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_fbea430a187b_2 : Rule := ⟨"在本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_fbea430a187b_2 (e : Evidence) :
    review check_fbea430a187b_2 e = .unmet ↔ gap check_fbea430a187b_2 e :=
  gap_iff check_fbea430a187b_2 e
example : tests check_fbea430a187b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十八条（节选）　在经开区进行项目开发建设，应当按照规定的期限投入资金、动工建设并按期竣工。
依规办理核对
-/
def check_757eb7f43d28_18 : Rule := ⟨"在经开区进行项目开发建设，", none, .applyRule, "规定的期限",
    "规定的期限", [], some "投入资金、动工建设并按期竣工"⟩
theorem rule_757eb7f43d28_18 (e : Evidence) :
    review check_757eb7f43d28_18 e = .unmet ↔ gap check_757eb7f43d28_18 e :=
  gap_iff check_757eb7f43d28_18 e
example : tests check_757eb7f43d28_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
