import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第八条（节选）　传统村落保护发展规划应当符合国土空间规划要求，
规划方案核对
-/
def check_4ad65a9a9418_8 : Rule := ⟨.planning, "传统村落保护发展规划", "符合", "国土空间规划要求", []⟩
theorem rule_4ad65a9a9418_8 (e : Evidence) :
    review check_4ad65a9a9418_8 e = .unmet ↔ gap check_4ad65a9a9418_8 e :=
  gap_iff check_4ad65a9a9418_8 e
example : tests check_4ad65a9a9418_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十条（节选）　在传统村落保护范围内进行新建、扩建、改建、重建和修缮等建设活动，应当符合传统村落保护发展规划，
规划方案核对
-/
def check_4ad65a9a9418_10 : Rule := ⟨.planning, "在传统村落保护范围内进行新建、扩建、改建、重建和修缮等建设活动，", "符合", "传统村落保护发展规划", []⟩
theorem rule_4ad65a9a9418_10 (e : Evidence) :
    review check_4ad65a9a9418_10 e = .unmet ↔ gap check_4ad65a9a9418_10 e :=
  gap_iff check_4ad65a9a9418_10 e
example : tests check_4ad65a9a9418_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第四条（节选）　出租汽车客运的经营和管理应当遵循统一管理、公平竞争、安全运营、规范服务、便利乘客的原则。
并列原则核对
-/
def check_eb2336caf7cb_4 : Rule := ⟨.principles, "出租汽车客运的经营和管理", "遵循", "统一管理", ["公平竞争", "安全运营", "规范服务", "便利乘客"]⟩
theorem rule_eb2336caf7cb_4 (e : Evidence) :
    review check_eb2336caf7cb_4 e = .unmet ↔ gap check_eb2336caf7cb_4 e :=
  gap_iff check_eb2336caf7cb_4 e
example : tests check_eb2336caf7cb_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三条（节选）　海口市历史文化名城的保护应当遵循科学规划、分类管理、严格保护、合理利用的原则，
并列原则核对
-/
def check_606fdc3be4c2_3 : Rule := ⟨.principles, "海口市历史文化名城的保护", "遵循", "科学规划", ["分类管理", "严格保护", "合理利用"]⟩
theorem rule_606fdc3be4c2_3 (e : Evidence) :
    review check_606fdc3be4c2_3 e = .unmet ↔ gap check_606fdc3be4c2_3 e :=
  gap_iff check_606fdc3be4c2_3 e
example : tests check_606fdc3be4c2_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第十八条（节选）　在历史文化街区的核心保护范围内进行建设活动，应当遵守保护规划，
规划方案核对
-/
def check_606fdc3be4c2_18 : Rule := ⟨.planning, "在历史文化街区的核心保护范围内进行建设活动，", "遵守", "保护规划", []⟩
theorem rule_606fdc3be4c2_18 (e : Evidence) :
    review check_606fdc3be4c2_18 e = .unmet ↔ gap check_606fdc3be4c2_18 e :=
  gap_iff check_606fdc3be4c2_18 e
example : tests check_606fdc3be4c2_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第四条（节选）　公交客运管理应当遵循全面规划、统一管理、规模经营、适度竞争、安全运营、规范服务、便利乘客的原则。
并列原则核对
-/
def check_11d0d8697cc2_4 : Rule := ⟨.principles, "公交客运管理", "遵循", "全面规划", ["统一管理", "规模经营", "适度竞争", "安全运营", "规范服务", "便利乘客"]⟩
theorem rule_11d0d8697cc2_4 (e : Evidence) :
    review check_11d0d8697cc2_4 e = .unmet ↔ gap check_11d0d8697cc2_4 e :=
  gap_iff check_11d0d8697cc2_4 e
example : tests check_11d0d8697cc2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第十八条（节选）　利用站牌、候车亭、客运车辆等发布广告信息的，应当符合广告管理法律、法规规定，
规定要求核对
-/
def check_11d0d8697cc2_18 : Rule := ⟨.provisions, "利用站牌、候车亭、客运车辆等发布广告信息的，", "符合", "广告管理法律、法规规定", []⟩
theorem rule_11d0d8697cc2_18 (e : Evidence) :
    review check_11d0d8697cc2_18 e = .unmet ↔ gap check_11d0d8697cc2_18 e :=
  gap_iff check_11d0d8697cc2_18 e
example : tests check_11d0d8697cc2_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第十条（节选）　编制棚户区（城中村）改造规划应当符合城市黄线专项规划，
规划方案核对
-/
def check_4d59b310d134_10 : Rule := ⟨.planning, "编制棚户区（城中村）改造规划", "符合", "城市黄线专项规划", []⟩
theorem rule_4d59b310d134_10 (e : Evidence) :
    review check_4d59b310d134_10 e = .unmet ↔ gap check_4d59b310d134_10 e :=
  gap_iff check_4d59b310d134_10 e
example : tests check_4d59b310d134_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第六条（节选）　城镇园林绿化应当坚持生态、景观、文化统一协调和节约资源的原则，
并列原则核对
-/
def check_3b0caa63b752_6 : Rule := ⟨.principles, "城镇园林绿化", "坚持", "生态", ["景观", "文化统一协调和节约资源"]⟩
theorem rule_3b0caa63b752_6 (e : Evidence) :
    review check_3b0caa63b752_6 e = .unmet ↔ gap check_3b0caa63b752_6 e :=
  gap_iff check_3b0caa63b752_6 e
example : tests check_3b0caa63b752_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第十八条（节选）　建设跨越江河的桥梁和隧道，应当符合国家规定的防洪、通航标准和其他有关技术规范。
标准规范核对
-/
def check_49e1a0e23cd7_18 : Rule := ⟨.technical, "建设跨越江河的桥梁和隧道，", "符合", "国家规定的防洪、通航标准和其他有关技术规范", []⟩
theorem rule_49e1a0e23cd7_18 (e : Evidence) :
    review check_49e1a0e23cd7_18 e = .unmet ↔ gap check_49e1a0e23cd7_18 e :=
  gap_iff check_49e1a0e23cd7_18 e
example : tests check_49e1a0e23cd7_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第三十九条（节选）　公共汽车候车亭（站点）设置应当符合国家有关城市道路技术规范。
标准规范核对
-/
def check_49e1a0e23cd7_39 : Rule := ⟨.technical, "公共汽车候车亭（站点）设置", "符合", "国家有关城市道路技术规范", []⟩
theorem rule_49e1a0e23cd7_39 (e : Evidence) :
    review check_49e1a0e23cd7_39 e = .unmet ↔ gap check_49e1a0e23cd7_39 e :=
  gap_iff check_49e1a0e23cd7_39 e
example : tests check_49e1a0e23cd7_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第三条（节选）　房地产中介服务活动应当遵循合法、自愿、公平、诚信的原则，
并列原则核对
-/
def check_30a32e3b248e_3 : Rule := ⟨.principles, "房地产中介服务活动", "遵循", "合法", ["自愿", "公平", "诚信"]⟩
theorem rule_30a32e3b248e_3 (e : Evidence) :
    review check_30a32e3b248e_3 e = .unmet ↔ gap check_30a32e3b248e_3 e :=
  gap_iff check_30a32e3b248e_3 e
example : tests check_30a32e3b248e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第十四条（节选）　房地产经纪机构和人员从事房屋租赁活动应当遵守国家、本省、本市有关房地产经纪管理和房屋租赁管理的相关规定，
规定要求核对
-/
def check_817aa7a2d896_14 : Rule := ⟨.provisions, "房地产经纪机构和人员从事房屋租赁活动", "遵守", "国家、本省、本市有关房地产经纪管理和房屋租赁管理的相关规定", []⟩
theorem rule_817aa7a2d896_14 (e : Evidence) :
    review check_817aa7a2d896_14 e = .unmet ↔ gap check_817aa7a2d896_14 e :=
  gap_iff check_817aa7a2d896_14 e
example : tests check_817aa7a2d896_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第十七条（节选）　实施高级中等教育、义务教育的民办学校应当执行国家教学大纲的要求，
规定要求核对
-/
def check_039f9bb9df6c_17 : Rule := ⟨.provisions, "实施高级中等教育、义务教育的民办学校", "执行", "国家教学大纲的要求", []⟩
theorem rule_039f9bb9df6c_17 (e : Evidence) :
    review check_039f9bb9df6c_17 e = .unmet ↔ gap check_039f9bb9df6c_17 e :=
  gap_iff check_039f9bb9df6c_17 e
example : tests check_039f9bb9df6c_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第十二条（节选）　城乡建设应当符合法律、法规及消防规划和消防技术标准的要求，
规定要求核对
-/
def check_bb1b3e249e94_12 : Rule := ⟨.provisions, "城乡建设", "符合", "法律、法规及消防规划和消防技术标准的要求", []⟩
theorem rule_bb1b3e249e94_12 (e : Evidence) :
    review check_bb1b3e249e94_12 e = .unmet ↔ gap check_bb1b3e249e94_12 e :=
  gap_iff check_bb1b3e249e94_12 e
example : tests check_bb1b3e249e94_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十三条（节选）　生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的，应当符合国家和本省技术标准、要求，
规定要求核对
-/
def check_bb1b3e249e94_23 : Rule := ⟨.provisions, "生产、储存、经营其他物品的场所与居住场所设置在同一建筑物内的，", "符合", "国家和本省技术标准、要求", []⟩
theorem rule_bb1b3e249e94_23 (e : Evidence) :
    review check_bb1b3e249e94_23 e = .unmet ↔ gap check_bb1b3e249e94_23 e :=
  gap_iff check_bb1b3e249e94_23 e
example : tests check_bb1b3e249e94_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十四条（节选）　用于出租的住宅房屋，应当符合消防安全要求，
规定要求核对
-/
def check_bb1b3e249e94_24 : Rule := ⟨.provisions, "用于出租的住宅房屋，", "符合", "消防安全要求", []⟩
theorem rule_bb1b3e249e94_24 (e : Evidence) :
    review check_bb1b3e249e94_24 e = .unmet ↔ gap check_bb1b3e249e94_24 e :=
  gap_iff check_bb1b3e249e94_24 e
example : tests check_bb1b3e249e94_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第二十九条（节选）　农村公厕、户厕建设应当符合无害化标准。
标准规范核对
-/
def check_6b5b02c7cf71_29 : Rule := ⟨.technical, "农村公厕、户厕建设", "符合", "无害化标准", []⟩
theorem rule_6b5b02c7cf71_29 (e : Evidence) :
    review check_6b5b02c7cf71_29 e = .unmet ↔ gap check_6b5b02c7cf71_29 e :=
  gap_iff check_6b5b02c7cf71_29 e
example : tests check_6b5b02c7cf71_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第五条（节选）　生产、销售的电动自行车应当符合国家标准。
标准规范核对
-/
def check_c6156c519629_5 : Rule := ⟨.technical, "生产、销售的电动自行车", "符合", "国家标准", []⟩
theorem rule_c6156c519629_5 (e : Evidence) :
    review check_c6156c519629_5 e = .unmet ↔ gap check_c6156c519629_5 e :=
  gap_iff check_c6156c519629_5 e
example : tests check_c6156c519629_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第三条（节选）　社区居委会服务场所建设应当遵循政府主导、统一规划、合理布局、综合保障的原则。
并列原则核对
-/
def check_55762765ede7_3 : Rule := ⟨.principles, "社区居委会服务场所建设", "遵循", "政府主导", ["统一规划", "合理布局", "综合保障"]⟩
theorem rule_55762765ede7_3 (e : Evidence) :
    review check_55762765ede7_3 e = .unmet ↔ gap check_55762765ede7_3 e :=
  gap_iff check_55762765ede7_3 e
example : tests check_55762765ede7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第九条（节选）　美舍河保护管理和开发利用应当符合城市总体规划、有关专项规划以及生态要求，
规定要求核对
-/
def check_c31ffc7ce71c_9 : Rule := ⟨.provisions, "美舍河保护管理和开发利用", "符合", "城市总体规划、有关专项规划以及生态要求", []⟩
theorem rule_c31ffc7ce71c_9 (e : Evidence) :
    review check_c31ffc7ce71c_9 e = .unmet ↔ gap check_c31ffc7ce71c_9 e :=
  gap_iff check_c31ffc7ce71c_9 e
example : tests check_c31ffc7ce71c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
