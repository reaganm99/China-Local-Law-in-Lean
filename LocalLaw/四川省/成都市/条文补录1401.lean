import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第十一条（节选）　绿化控制带建设应当符合国土空间规划。
规划方案核对
-/
def check_69225fb6b000_11 : Rule := ⟨.planning, "绿化控制带建设", "符合", "国土空间规划", []⟩
theorem rule_69225fb6b000_11 (e : Evidence) :
    review check_69225fb6b000_11 e = .unmet ↔ gap check_69225fb6b000_11 e :=
  gap_iff check_69225fb6b000_11 e
example : tests check_69225fb6b000_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第二十三条（节选）　河道采砂规划和实施方案应当符合河道防洪、通航、涉河工程的安全要求，
规定要求核对
-/
def check_69225fb6b000_23 : Rule := ⟨.provisions, "河道采砂规划和实施方案", "符合", "河道防洪、通航、涉河工程的安全要求", []⟩
theorem rule_69225fb6b000_23 (e : Evidence) :
    review check_69225fb6b000_23 e = .unmet ↔ gap check_69225fb6b000_23 e :=
  gap_iff check_69225fb6b000_23 e
example : tests check_69225fb6b000_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第三条（节选）　三岔湖区域水环境、水资源和水生态保护应当遵循生态优先、绿色发展、分级负责、系统治理、永续利用的原则。
并列原则核对
-/
def check_fd93cda3a578_3 : Rule := ⟨.principles, "三岔湖区域水环境、水资源和水生态保护", "遵循", "生态优先", ["绿色发展", "分级负责", "系统治理", "永续利用"]⟩
theorem rule_fd93cda3a578_3 (e : Evidence) :
    review check_fd93cda3a578_3 e = .unmet ↔ gap check_fd93cda3a578_3 e :=
  gap_iff check_fd93cda3a578_3 e
example : tests check_fd93cda3a578_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十四条（节选）　入湖污水水质排放标准应当符合《四川省岷江、沱江流域水污染物排放标准》的规定。
规定要求核对
-/
def check_fd93cda3a578_14 : Rule := ⟨.provisions, "入湖污水水质排放标准", "符合", "《四川省岷江、沱江流域水污染物排放标准》的规定", []⟩
theorem rule_fd93cda3a578_14 (e : Evidence) :
    review check_fd93cda3a578_14 e = .unmet ↔ gap check_fd93cda3a578_14 e :=
  gap_iff check_fd93cda3a578_14 e
example : tests check_fd93cda3a578_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第二十九条（节选）　外围控制区内鼓励促进渔业转型升级，从事渔业活动应当遵循净化水质、保护库区生态环境的原则，
并列原则核对
-/
def check_fd93cda3a578_29 : Rule := ⟨.principles, "外围控制区内鼓励促进渔业转型升级，从事渔业活动", "遵循", "净化水质", ["保护库区生态环境"]⟩
theorem rule_fd93cda3a578_29 (e : Evidence) :
    review check_fd93cda3a578_29 e = .unmet ↔ gap check_fd93cda3a578_29 e :=
  gap_iff check_fd93cda3a578_29 e
example : tests check_fd93cda3a578_29 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十条（节选）　供水专项规划应当符合国土空间总体规划，
规划方案核对
-/
def check_2b41c3236617_10 : Rule := ⟨.planning, "供水专项规划", "符合", "国土空间总体规划", []⟩
theorem rule_2b41c3236617_10 (e : Evidence) :
    review check_2b41c3236617_10 e = .unmet ↔ gap check_2b41c3236617_10 e :=
  gap_iff check_2b41c3236617_10 e
example : tests check_2b41c3236617_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第十一条（节选）　公共供水设施建设应当符合供水规划和年度建设计划要求。
规定要求核对
-/
def check_2b41c3236617_11 : Rule := ⟨.provisions, "公共供水设施建设", "符合", "供水规划和年度建设计划要求", []⟩
theorem rule_2b41c3236617_11 (e : Evidence) :
    review check_2b41c3236617_11 e = .unmet ↔ gap check_2b41c3236617_11 e :=
  gap_iff check_2b41c3236617_11 e
example : tests check_2b41c3236617_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第三条（节选）　促进律师业发展，应当坚持党建引领、市场主导、政府监管、依法规范、行业自律的原则。
并列原则核对
-/
def check_ec88b77a0d40_3 : Rule := ⟨.principles, "促进律师业发展，", "坚持", "党建引领", ["市场主导", "政府监管", "依法规范", "行业自律"]⟩
theorem rule_ec88b77a0d40_3 (e : Evidence) :
    review check_ec88b77a0d40_3 e = .unmet ↔ gap check_ec88b77a0d40_3 e :=
  gap_iff check_ec88b77a0d40_3 e
example : tests check_ec88b77a0d40_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第七条（节选）　公厕的规划、设计、建设应当符合国家、四川省和本市的技术标准、规范要求。
规定要求核对
-/
def check_a88d2e34a41d_7 : Rule := ⟨.provisions, "公厕的规划、设计、建设", "符合", "国家、四川省和本市的技术标准、规范要求", []⟩
theorem rule_a88d2e34a41d_7 (e : Evidence) :
    review check_a88d2e34a41d_7 e = .unmet ↔ gap check_a88d2e34a41d_7 e :=
  gap_iff check_a88d2e34a41d_7 e
example : tests check_a88d2e34a41d_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第四条（节选）　兴隆湖区域的生态保护应当遵循生态为本、严格保护、合理利用、科学管理、永续发展的原则。
并列原则核对
-/
def check_4c9598dcd48e_4 : Rule := ⟨.principles, "兴隆湖区域的生态保护", "遵循", "生态为本", ["严格保护", "合理利用", "科学管理", "永续发展"]⟩
theorem rule_4c9598dcd48e_4 (e : Evidence) :
    review check_4c9598dcd48e_4 e = .unmet ↔ gap check_4c9598dcd48e_4 e :=
  gap_iff check_4c9598dcd48e_4 e
example : tests check_4c9598dcd48e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
原文节选
第二十二条（节选）　携带未在本市登记的犬只进入本市的，应当遵守本市养犬管理规定，
规定要求核对
-/
def check_ee8c05b55d4d_22 : Rule := ⟨.provisions, "携带未在本市登记的犬只进入本市的，", "遵守", "本市养犬管理规定", []⟩
theorem rule_ee8c05b55d4d_22 (e : Evidence) :
    review check_ee8c05b55d4d_22 e = .unmet ↔ gap check_ee8c05b55d4d_22 e :=
  gap_iff check_ee8c05b55d4d_22 e
example : tests check_ee8c05b55d4d_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第七条（节选）　历史建筑和历史文化街区的保护，应当遵循统一规划、分类管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_25e98c4a04dc_7 : Rule := ⟨.principles, "历史建筑和历史文化街区的保护，", "遵循", "统一规划", ["分类管理", "有效保护", "合理利用"]⟩
theorem rule_25e98c4a04dc_7 (e : Evidence) :
    review check_25e98c4a04dc_7 e = .unmet ↔ gap check_25e98c4a04dc_7 e :=
  gap_iff check_25e98c4a04dc_7 e
example : tests check_25e98c4a04dc_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第四十四条（节选）　历史文化街区保护范围内的基础设施配置、绿化等应当符合国家和省有关标准、规范。
规定要求核对
-/
def check_25e98c4a04dc_44 : Rule := ⟨.provisions, "历史文化街区保护范围内的基础设施配置、绿化等", "符合", "国家和省有关标准、规范", []⟩
theorem rule_25e98c4a04dc_44 (e : Evidence) :
    review check_25e98c4a04dc_44 e = .unmet ↔ gap check_25e98c4a04dc_44 e :=
  gap_iff check_25e98c4a04dc_44 e
example : tests check_25e98c4a04dc_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市历史文化名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855ce854fe796a
原文节选
第二十五条（节选）　市级历史文化名镇、名村和传统村落风貌协调区内，新建、改建、扩建、修缮和装饰装修建（构）筑物的，应当符合保护规划要求，
规划方案核对
-/
def check_9df9ff1376d5_25 : Rule := ⟨.planning, "市级历史文化名镇、名村和传统村落风貌协调区内，新建、改建、扩建、修缮和装饰装修建（构）筑物的，", "符合", "保护规划要求", []⟩
theorem rule_9df9ff1376d5_25 (e : Evidence) :
    review check_9df9ff1376d5_25 e = .unmet ↔ gap check_9df9ff1376d5_25 e :=
  gap_iff check_9df9ff1376d5_25 e
example : tests check_9df9ff1376d5_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第四条（节选）　地下空间的开发利用管理应当遵循规划引领、公共优先、分层利用、共享互连、安全可控、绿色环保的原则。
并列原则核对
-/
def check_0b453f2f8185_4 : Rule := ⟨.principles, "地下空间的开发利用管理", "遵循", "规划引领", ["公共优先", "分层利用", "共享互连", "安全可控", "绿色环保"]⟩
theorem rule_0b453f2f8185_4 (e : Evidence) :
    review check_0b453f2f8185_4 e = .unmet ↔ gap check_0b453f2f8185_4 e :=
  gap_iff check_0b453f2f8185_4 e
example : tests check_0b453f2f8185_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第二十三条（节选）　地下空间建设项目的勘察设计，应当符合相关技术规范和安全标准，
标准规范核对
-/
def check_0b453f2f8185_23 : Rule := ⟨.technical, "地下空间建设项目的勘察设计，", "符合", "相关技术规范和安全标准", []⟩
theorem rule_0b453f2f8185_23 (e : Evidence) :
    review check_0b453f2f8185_23 e = .unmet ↔ gap check_0b453f2f8185_23 e :=
  gap_iff check_0b453f2f8185_23 e
example : tests check_0b453f2f8185_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第十七条（节选）　地名的书写应当符合《中华人民共和国国家通用语言文字法》等法律法规的规定。
规定要求核对
-/
def check_9d4a7a2729ee_17 : Rule := ⟨.provisions, "地名的书写", "符合", "《中华人民共和国国家通用语言文字法》等法律法规的规定", []⟩
theorem rule_9d4a7a2729ee_17 (e : Evidence) :
    review check_9d4a7a2729ee_17 e = .unmet ↔ gap check_9d4a7a2729ee_17 e :=
  gap_iff check_9d4a7a2729ee_17 e
example : tests check_9d4a7a2729ee_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第二十九条（节选）　利用城市公共汽车车辆及客运服务设施设置广告的，应当遵守有关广告管理的法律、法规和标准、规范，
规定要求核对
-/
def check_dcffcea8d02f_29 : Rule := ⟨.provisions, "利用城市公共汽车车辆及客运服务设施设置广告的，", "遵守", "有关广告管理的法律、法规和标准、规范", []⟩
theorem rule_dcffcea8d02f_29 (e : Evidence) :
    review check_dcffcea8d02f_29 e = .unmet ↔ gap check_dcffcea8d02f_29 e :=
  gap_iff check_dcffcea8d02f_29 e
example : tests check_dcffcea8d02f_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十一条（节选）　综合交通、公共服务设施、河湖水系等各类专项、专业规划，应当符合城市总体规划和总体城市设计关于城市景观风貌的要求，
规定要求核对
-/
def check_9bd4cf5abcf3_21 : Rule := ⟨.provisions, "综合交通、公共服务设施、河湖水系等各类专项、专业规划，", "符合", "城市总体规划和总体城市设计关于城市景观风貌的要求", []⟩
theorem rule_9bd4cf5abcf3_21 (e : Evidence) :
    review check_9bd4cf5abcf3_21 e = .unmet ↔ gap check_9bd4cf5abcf3_21 e :=
  gap_iff check_9bd4cf5abcf3_21 e
example : tests check_9bd4cf5abcf3_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第五十条（节选）　在成都历史城区内设置户外广告、招牌，应当符合成都历史城区保护规划要求，
规划方案核对
-/
def check_9bd4cf5abcf3_50 : Rule := ⟨.planning, "在成都历史城区内设置户外广告、招牌，", "符合", "成都历史城区保护规划要求", []⟩
theorem rule_9bd4cf5abcf3_50 (e : Evidence) :
    review check_9bd4cf5abcf3_50 e = .unmet ↔ gap check_9bd4cf5abcf3_50 e :=
  gap_iff check_9bd4cf5abcf3_50 e
example : tests check_9bd4cf5abcf3_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第三十二条（节选）　城市景观照明兼具户外广告功能的，还应当遵守户外广告设置及其管理相关法律、法规的规定。
规定要求核对
-/
def check_3c7f56a488ab_32 : Rule := ⟨.provisions, "城市景观照明兼具户外广告功能的，还", "遵守", "户外广告设置及其管理相关法律、法规的规定", []⟩
theorem rule_3c7f56a488ab_32 (e : Evidence) :
    review check_3c7f56a488ab_32 e = .unmet ↔ gap check_3c7f56a488ab_32 e :=
  gap_iff check_3c7f56a488ab_32 e
example : tests check_3c7f56a488ab_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四条（节选）　城市轨道交通管理应当遵循政府主导、统筹规划、安全运营、规范服务、综合开发的原则。
并列原则核对
-/
def check_41d7b33bcc53_4 : Rule := ⟨.principles, "城市轨道交通管理", "遵循", "政府主导", ["统筹规划", "安全运营", "规范服务", "综合开发"]⟩
theorem rule_41d7b33bcc53_4 (e : Evidence) :
    review check_41d7b33bcc53_4 e = .unmet ↔ gap check_41d7b33bcc53_4 e :=
  gap_iff check_41d7b33bcc53_4 e
example : tests check_41d7b33bcc53_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十六条（节选）　城市轨道交通建设工程项目的勘察、设计、施工、监理及与工程建设有关的重要设备、材料的采购，应当符合有关法律、法规和技术标准规定，
规定要求核对
-/
def check_41d7b33bcc53_16 : Rule := ⟨.provisions, "城市轨道交通建设工程项目的勘察、设计、施工、监理及与工程建设有关的重要设备、材料的采购，", "符合", "有关法律、法规和技术标准规定", []⟩
theorem rule_41d7b33bcc53_16 (e : Evidence) :
    review check_41d7b33bcc53_16 e = .unmet ↔ gap check_41d7b33bcc53_16 e :=
  gap_iff check_41d7b33bcc53_16 e
example : tests check_41d7b33bcc53_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二十条（节选）　与市政排水设施接驳的自建排水设施应当符合本市城镇排水规划及相关标准，
标准规范核对
-/
def check_c61c57343173_20 : Rule := ⟨.technical, "与市政排水设施接驳的自建排水设施", "符合", "本市城镇排水规划及相关标准", []⟩
theorem rule_c61c57343173_20 (e : Evidence) :
    review check_c61c57343173_20 e = .unmet ↔ gap check_c61c57343173_20 e :=
  gap_iff check_c61c57343173_20 e
example : tests check_c61c57343173_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二十七条（节选）　新建住宅小区内部共用排水设施应当符合本市城镇排水规划及相关标准。
标准规范核对
-/
def check_c61c57343173_27 : Rule := ⟨.technical, "新建住宅小区内部共用排水设施", "符合", "本市城镇排水规划及相关标准", []⟩
theorem rule_c61c57343173_27 (e : Evidence) :
    review check_c61c57343173_27 e = .unmet ↔ gap check_c61c57343173_27 e :=
  gap_iff check_c61c57343173_27 e
example : tests check_c61c57343173_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十条（节选）　企事业单位和其他生产经营者向大气排放污染物的，应当符合本市执行的大气污染物排放标准，
标准规范核对
-/
def check_e5d34c41c2db_30 : Rule := ⟨.technical, "企事业单位和其他生产经营者向大气排放污染物的，", "符合", "本市执行的大气污染物排放标准", []⟩
theorem rule_e5d34c41c2db_30 (e : Evidence) :
    review check_e5d34c41c2db_30 e = .unmet ↔ gap check_e5d34c41c2db_30 e :=
  gap_iff check_e5d34c41c2db_30 e
example : tests check_e5d34c41c2db_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第二十一条（节选）　外事、旅游、经贸、教育、文化、体育及其他部门接待的境外人士到宗教活动场所参观，应当遵守宗教活动场所的管理制度；
规定要求核对
-/
def check_6703b884312d_21 : Rule := ⟨.provisions, "外事、旅游、经贸、教育、文化、体育及其他部门接待的境外人士到宗教活动场所参观，", "遵守", "宗教活动场所的管理制度", []⟩
theorem rule_6703b884312d_21 (e : Evidence) :
    review check_6703b884312d_21 e = .unmet ↔ gap check_6703b884312d_21 e :=
  gap_iff check_6703b884312d_21 e
example : tests check_6703b884312d_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第四条（节选）　本市客运出租汽车行业管理应当遵循科学规划、规范有序、安全营运、环保节能、方便群众的原则。
并列原则核对
-/
def check_113683b3c590_4 : Rule := ⟨.principles, "本市客运出租汽车行业管理", "遵循", "科学规划", ["规范有序", "安全营运", "环保节能", "方便群众"]⟩
theorem rule_113683b3c590_4 (e : Evidence) :
    review check_113683b3c590_4 e = .unmet ↔ gap check_113683b3c590_4 e :=
  gap_iff check_113683b3c590_4 e
example : tests check_113683b3c590_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第四十一条（节选）　经营者、驾驶员及乘客等有关人员在客运出租汽车经营服务中，应当遵守卫生健康部门关于公共卫生管理的有关规定，
规定要求核对
-/
def check_113683b3c590_41 : Rule := ⟨.provisions, "经营者、驾驶员及乘客等有关人员在客运出租汽车经营服务中，", "遵守", "卫生健康部门关于公共卫生管理的有关规定", []⟩
theorem rule_113683b3c590_41 (e : Evidence) :
    review check_113683b3c590_41 e = .unmet ↔ gap check_113683b3c590_41 e :=
  gap_iff check_113683b3c590_41 e
example : tests check_113683b3c590_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十九条（节选）　临街建（构）筑物的外观应当符合规划要求，
规划方案核对
-/
def check_20990d653258_19 : Rule := ⟨.planning, "临街建（构）筑物的外观", "符合", "规划要求", []⟩
theorem rule_20990d653258_19 (e : Evidence) :
    review check_20990d653258_19 e = .unmet ↔ gap check_20990d653258_19 e :=
  gap_iff check_20990d653258_19 e
example : tests check_20990d653258_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十八条（节选）　设置城市机动车清洗场（站），应当符合选址要求、设置标准。
标准规范核对
-/
def check_20990d653258_48 : Rule := ⟨.technical, "设置城市机动车清洗场（站），", "符合", "选址要求、设置标准", []⟩
theorem rule_20990d653258_48 (e : Evidence) :
    review check_20990d653258_48 e = .unmet ↔ gap check_20990d653258_48 e :=
  gap_iff check_20990d653258_48 e
example : tests check_20990d653258_48 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第四十五条（节选）　污水进入市政污水管道应当符合国家关于排入城市市政污水管道的污水类别和标准规定。
规定要求核对
-/
def check_9d62371b0773_45 : Rule := ⟨.provisions, "污水进入市政污水管道", "符合", "国家关于排入城市市政污水管道的污水类别和标准规定", []⟩
theorem rule_9d62371b0773_45 (e : Evidence) :
    review check_9d62371b0773_45 e = .unmet ↔ gap check_9d62371b0773_45 e :=
  gap_iff check_9d62371b0773_45 e
example : tests check_9d62371b0773_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第五十一条（节选）　城市道路照明设施应当符合城市道路照明专项规划和相关标准规范。
规定要求核对
-/
def check_9d62371b0773_51 : Rule := ⟨.provisions, "城市道路照明设施", "符合", "城市道路照明专项规划和相关标准规范", []⟩
theorem rule_9d62371b0773_51 (e : Evidence) :
    review check_9d62371b0773_51 e = .unmet ↔ gap check_9d62371b0773_51 e :=
  gap_iff check_9d62371b0773_51 e
example : tests check_9d62371b0773_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第三条（节选）　建筑垃圾处置应当遵循减量化、无害化、资源化的原则。
并列原则核对
-/
def check_56daf865b7ca_3 : Rule := ⟨.principles, "建筑垃圾处置", "遵循", "减量化", ["无害化", "资源化"]⟩
theorem rule_56daf865b7ca_3 (e : Evidence) :
    review check_56daf865b7ca_3 e = .unmet ↔ gap check_56daf865b7ca_3 e :=
  gap_iff check_56daf865b7ca_3 e
example : tests check_56daf865b7ca_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第十三条（节选）　进入建设施工现场的建筑材料、设备、建筑构配件、商品混凝土、建筑制品和建筑装饰装修材料，应当符合国家、行业规定的质量标准。
标准规范核对
-/
def check_d299359a93b4_13 : Rule := ⟨.technical, "进入建设施工现场的建筑材料、设备、建筑构配件、商品混凝土、建筑制品和建筑装饰装修材料，", "符合", "国家、行业规定的质量标准", []⟩
theorem rule_d299359a93b4_13 (e : Evidence) :
    review check_d299359a93b4_13 e = .unmet ↔ gap check_d299359a93b4_13 e :=
  gap_iff check_d299359a93b4_13 e
example : tests check_d299359a93b4_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第二十八条（节选）　市和区（市）县人民政府应当坚持创新引领、数据赋能、应用驱动的原则，
并列原则核对
-/
def check_d102e837a934_28 : Rule := ⟨.principles, "市和区（市）县人民政府", "坚持", "创新引领", ["数据赋能", "应用驱动"]⟩
theorem rule_d102e837a934_28 (e : Evidence) :
    review check_d102e837a934_28 e = .unmet ↔ gap check_d102e837a934_28 e :=
  gap_iff check_d102e837a934_28 e
example : tests check_d102e837a934_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第二十五条（节选）　学校提供的食品、饮用水以及玩具、文体用具等物品应当符合国家和地方的卫生、安全标准。
标准规范核对
-/
def check_999769ae7558_25 : Rule := ⟨.technical, "学校提供的食品、饮用水以及玩具、文体用具等物品", "符合", "国家和地方的卫生、安全标准", []⟩
theorem rule_999769ae7558_25 (e : Evidence) :
    review check_999769ae7558_25 e = .unmet ↔ gap check_999769ae7558_25 e :=
  gap_iff check_999769ae7558_25 e
example : tests check_999769ae7558_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第十九条（节选）　建设机械式等立体车库的，应当符合用地、建设、经营等方面相关法律法规要求和技术标准，
标准规范核对
-/
def check_7ec8d810156a_19 : Rule := ⟨.technical, "建设机械式等立体车库的，", "符合", "用地、建设、经营等方面相关法律法规要求和技术标准", []⟩
theorem rule_7ec8d810156a_19 (e : Evidence) :
    review check_7ec8d810156a_19 e = .unmet ↔ gap check_7ec8d810156a_19 e :=
  gap_iff check_7ec8d810156a_19 e
example : tests check_7ec8d810156a_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142c2e0a86
原文节选
第三条（节选）　水资源管理应当遵循统筹规划、合理开发、高效利用、全面节约、强化保护的原则，
并列原则核对
-/
def check_a0564e1806c3_3 : Rule := ⟨.principles, "水资源管理", "遵循", "统筹规划", ["合理开发", "高效利用", "全面节约", "强化保护"]⟩
theorem rule_a0564e1806c3_3 (e : Evidence) :
    review check_a0564e1806c3_3 e = .unmet ↔ gap check_a0564e1806c3_3 e :=
  gap_iff check_a0564e1806c3_3 e
example : tests check_a0564e1806c3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十三条（节选）　其他领域专项规划的制定、调整、实施，应当符合消防法律、法规规定和国家强制性标准要求。
规定要求核对
-/
def check_1fe73089caaf_13 : Rule := ⟨.provisions, "其他领域专项规划的制定、调整、实施，", "符合", "消防法律、法规规定和国家强制性标准要求", []⟩
theorem rule_1fe73089caaf_13 (e : Evidence) :
    review check_1fe73089caaf_13 e = .unmet ↔ gap check_1fe73089caaf_13 e :=
  gap_iff check_1fe73089caaf_13 e
example : tests check_1fe73089caaf_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第十八条（节选）　城市更新中的既有建筑改造工程应当执行国家现行工程建设消防技术标准。
标准规范核对
-/
def check_1fe73089caaf_18 : Rule := ⟨.technical, "城市更新中的既有建筑改造工程", "执行", "国家现行工程建设消防技术标准", []⟩
theorem rule_1fe73089caaf_18 (e : Evidence) :
    review check_1fe73089caaf_18 e = .unmet ↔ gap check_1fe73089caaf_18 e :=
  gap_iff check_1fe73089caaf_18 e
example : tests check_1fe73089caaf_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十四条（节选）　规划建设电动汽车停放充电场所和设施，应当符合国家和四川省、本市有关标准以及消防安全要求。
规定要求核对
-/
def check_1fe73089caaf_24 : Rule := ⟨.provisions, "规划建设电动汽车停放充电场所和设施，", "符合", "国家和四川省、本市有关标准以及消防安全要求", []⟩
theorem rule_1fe73089caaf_24 (e : Evidence) :
    review check_1fe73089caaf_24 e = .unmet ↔ gap check_1fe73089caaf_24 e :=
  gap_iff check_1fe73089caaf_24 e
example : tests check_1fe73089caaf_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第三十六条（节选）　举报、投诉应当遵守法律、法规和有关规定，
规定要求核对
-/
def check_1fe73089caaf_36 : Rule := ⟨.provisions, "举报、投诉", "遵守", "法律、法规和有关规定", []⟩
theorem rule_1fe73089caaf_36 (e : Evidence) :
    review check_1fe73089caaf_36 e = .unmet ↔ gap check_1fe73089caaf_36 e :=
  gap_iff check_1fe73089caaf_36 e
example : tests check_1fe73089caaf_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第四条（节选）　燃气管理工作应当坚持统筹规划、保障安全、确保供应、规范服务、节能高效的原则。
并列原则核对
-/
def check_4188d2d5268c_4 : Rule := ⟨.principles, "燃气管理工作", "坚持", "统筹规划", ["保障安全", "确保供应", "规范服务", "节能高效"]⟩
theorem rule_4188d2d5268c_4 (e : Evidence) :
    review check_4188d2d5268c_4 e = .unmet ↔ gap check_4188d2d5268c_4 e :=
  gap_iff check_4188d2d5268c_4 e
example : tests check_4188d2d5268c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第十四条（节选）　建设燃气工程应当执行国家和地方有关燃气工程勘察、设计、施工、监理的技术标准和技术规范。
标准规范核对
-/
def check_4188d2d5268c_14 : Rule := ⟨.technical, "建设燃气工程", "执行", "国家和地方有关燃气工程勘察、设计、施工、监理的技术标准和技术规范", []⟩
theorem rule_4188d2d5268c_14 (e : Evidence) :
    review check_4188d2d5268c_14 e = .unmet ↔ gap check_4188d2d5268c_14 e :=
  gap_iff check_4188d2d5268c_14 e
example : tests check_4188d2d5268c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四条（节选）　环城生态区的保护，应当遵循生态为本、科学规划、统筹建设、严格管理的原则，
并列原则核对
-/
def check_ab30fc61aa5b_4 : Rule := ⟨.principles, "环城生态区的保护，", "遵循", "生态为本", ["科学规划", "统筹建设", "严格管理"]⟩
theorem rule_ab30fc61aa5b_4 (e : Evidence) :
    review check_ab30fc61aa5b_4 e = .unmet ↔ gap check_ab30fc61aa5b_4 e :=
  gap_iff check_ab30fc61aa5b_4 e
example : tests check_ab30fc61aa5b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市美丽宜居公园城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142cfc5002
原文节选
第十三条（节选）　天府绿道建设应当符合公园城市建设规划，
规划方案核对
-/
def check_959632bbfd68_13 : Rule := ⟨.planning, "天府绿道建设", "符合", "公园城市建设规划", []⟩
theorem rule_959632bbfd68_13 (e : Evidence) :
    review check_959632bbfd68_13 e = .unmet ↔ gap check_959632bbfd68_13 e :=
  gap_iff check_959632bbfd68_13 e
example : tests check_959632bbfd68_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第四条（节选）　违法建设治理应当遵循源头控制、分类处理、属地负责、综合治理的原则。
并列原则核对
-/
def check_f71d83d87f9e_4 : Rule := ⟨.principles, "违法建设治理", "遵循", "源头控制", ["分类处理", "属地负责", "综合治理"]⟩
theorem rule_f71d83d87f9e_4 (e : Evidence) :
    review check_f71d83d87f9e_4 e = .unmet ↔ gap check_f71d83d87f9e_4 e :=
  gap_iff check_f71d83d87f9e_4 e
example : tests check_f71d83d87f9e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第十一条（节选）　任何单位和个人都应当遵守城乡规划，
规划方案核对
-/
def check_f71d83d87f9e_11 : Rule := ⟨.planning, "任何单位和个人都", "遵守", "城乡规划", []⟩
theorem rule_f71d83d87f9e_11 (e : Evidence) :
    review check_f71d83d87f9e_11 e = .unmet ↔ gap check_f71d83d87f9e_11 e :=
  gap_iff check_f71d83d87f9e_11 e
example : tests check_f71d83d87f9e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第十三条（节选）　实施河道渠道的治理应当满足行洪排涝安全和生态保护要求。
规定要求核对
-/
def check_54ccddac04ca_13 : Rule := ⟨.provisions, "实施河道渠道的治理", "满足", "行洪排涝安全和生态保护要求", []⟩
theorem rule_54ccddac04ca_13 (e : Evidence) :
    review check_54ccddac04ca_13 e = .unmet ↔ gap check_54ccddac04ca_13 e :=
  gap_iff check_54ccddac04ca_13 e
example : tests check_54ccddac04ca_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第十八条（节选）　土地利用应当符合土地利用总体规划和用途管制要求，
规定要求核对
-/
def check_54ccddac04ca_18 : Rule := ⟨.provisions, "土地利用", "符合", "土地利用总体规划和用途管制要求", []⟩
theorem rule_54ccddac04ca_18 (e : Evidence) :
    review check_54ccddac04ca_18 e = .unmet ↔ gap check_54ccddac04ca_18 e :=
  gap_iff check_54ccddac04ca_18 e
example : tests check_54ccddac04ca_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十五条（节选）　川西林盘保护应当坚持保护优先、尊重自然、传承文化、科学规划的原则，
并列原则核对
-/
def check_54ccddac04ca_25 : Rule := ⟨.principles, "川西林盘保护", "坚持", "保护优先", ["尊重自然", "传承文化", "科学规划"]⟩
theorem rule_54ccddac04ca_25 (e : Evidence) :
    review check_54ccddac04ca_25 e = .unmet ↔ gap check_54ccddac04ca_25 e :=
  gap_iff check_54ccddac04ca_25 e
example : tests check_54ccddac04ca_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第二十八条（节选）　灌区内的农民集中居住区选址和建设，应当符合相关规划，
规划方案核对
-/
def check_54ccddac04ca_28 : Rule := ⟨.planning, "灌区内的农民集中居住区选址和建设，", "符合", "相关规划", []⟩
theorem rule_54ccddac04ca_28 (e : Evidence) :
    review check_54ccddac04ca_28 e = .unmet ↔ gap check_54ccddac04ca_28 e :=
  gap_iff check_54ccddac04ca_28 e
example : tests check_54ccddac04ca_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十二条（节选）　饮用水水源一级保护区、二级保护区和准保护区内的水质，应当符合国家、省、市规定标准的相应要求。
规定要求核对
-/
def check_316db6803b46_12 : Rule := ⟨.provisions, "饮用水水源一级保护区、二级保护区和准保护区内的水质，", "符合", "国家、省、市规定标准的相应要求", []⟩
theorem rule_316db6803b46_12 (e : Evidence) :
    review check_316db6803b46_12 e = .unmet ↔ gap check_316db6803b46_12 e :=
  gap_iff check_316db6803b46_12 e
example : tests check_316db6803b46_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第三条（节选）　城市森林公园的保护应当遵循科学规划、生态优先、分区管控、合理利用的原则，
并列原则核对
-/
def check_e581c3678186_3 : Rule := ⟨.principles, "城市森林公园的保护", "遵循", "科学规划", ["生态优先", "分区管控", "合理利用"]⟩
theorem rule_e581c3678186_3 (e : Evidence) :
    review check_e581c3678186_3 e = .unmet ↔ gap check_e581c3678186_3 e :=
  gap_iff check_e581c3678186_3 e
example : tests check_e581c3678186_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
