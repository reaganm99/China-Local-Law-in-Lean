import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第四十六条（节选）　（一）供电企业，是指依法获得电力业务许可证，在一定区域从事电力供应和电网运营活动的企业。
分项释义同一对象核对
-/
def check_29dd1a75d8ad_46 : Rule :=
  ⟨"供电企业", "依法获得电力业务许可证，在一定区域从事电力供应和电网运营活动", "企业", none⟩
theorem rule_29dd1a75d8ad_46 (e : Evidence) :
    positive (review check_29dd1a75d8ad_46 e) ↔ confirmed check_29dd1a75d8ad_46 e :=
  positive_iff check_29dd1a75d8ad_46 e
example : tests check_29dd1a75d8ad_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第三十七条（节选）　（七）住宅停车场，是指住宅建设项目按照规划许可要求配建的停车场。
分项释义同一对象核对
-/
def check_bf1f06d0e7b9_37 : Rule :=
  ⟨"住宅停车场", "住宅建设项目按照规划许可要求配建", "停车场", none⟩
theorem rule_bf1f06d0e7b9_37 (e : Evidence) :
    positive (review check_bf1f06d0e7b9_37 e) ↔ confirmed check_bf1f06d0e7b9_37 e :=
  positive_iff check_bf1f06d0e7b9_37 e
example : tests check_bf1f06d0e7b9_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第三条（节选）　本条例所称公共汽车电车，是指在本市行政区域内按照核定的编码、线路、站点、时间和票价运营，供公众乘坐的汽车电车。
术语与末尾属类同一对象核对
-/
def check_ac70a1a9a5c4_3 : Rule :=
  ⟨"公共汽车电车", "在本市行政区域内按照核定的编码、线路、站点、时间和票价运营，供公众乘坐", "汽车电车", none⟩
theorem rule_ac70a1a9a5c4_3 (e : Evidence) :
    positive (review check_ac70a1a9a5c4_3 e) ↔ confirmed check_ac70a1a9a5c4_3 e :=
  positive_iff check_ac70a1a9a5c4_3 e
example : tests check_ac70a1a9a5c4_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第二十七条（节选）　（二）地名标志，指设置在地理实体上，标示其名称及相关信息的牌、碑、桩、匾等形式的标志物。
分项释义同一对象核对
-/
def check_0bddd17f4d7f_27 : Rule :=
  ⟨"地名标志", "设置在地理实体上，标示其名称及相关信息的牌、碑、桩、匾等形式", "标志物", none⟩
theorem rule_0bddd17f4d7f_27 (e : Evidence) :
    positive (review check_0bddd17f4d7f_27 e) ↔ confirmed check_0bddd17f4d7f_27 e :=
  positive_iff check_0bddd17f4d7f_27 e
example : tests check_0bddd17f4d7f_27 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第四十九条（节选）　（二）安全鉴定，是指依据有关法律、法规以及技术标准等，通过测试、检测、验算、分析和现场查勘等方式，对房屋安全状况进行评定的一系列活动。
分项释义同一对象核对
-/
def check_f9097eda5949_49 : Rule :=
  ⟨"安全鉴定", "依据有关法律、法规以及技术标准等，通过测试、检测、验算、分析和现场查勘等方式，对房屋安全状况进行评定", "一系列活动", none⟩
theorem rule_f9097eda5949_49 (e : Evidence) :
    positive (review check_f9097eda5949_49 e) ↔ confirmed check_f9097eda5949_49 e :=
  positive_iff check_f9097eda5949_49 e
example : tests check_f9097eda5949_49 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第六十条（节选）　（一）排水设施，是指排放、接纳、输送雨水和污水的设施，包括管道、沟渠、泵站及闸门、雨水口、检查井等附属设施。
释义及其明列示例核对
-/
def check_a15888d3b283_60 : Rule :=
  ⟨"排水设施", "排放、接纳、输送雨水和污水", "设施", some "管道、沟渠、泵站及闸门、雨水口、检查井等附属设施"⟩
theorem rule_a15888d3b283_60 (e : Evidence) :
    positive (review check_a15888d3b283_60 e) ↔ confirmed check_a15888d3b283_60 e :=
  positive_iff check_a15888d3b283_60 e
example : tests check_a15888d3b283_60 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第八十八条（节选）　（一）数字经济，是指以数据资源为关键生产要素，以现代信息网络作为重要载体，以数字技术的有效使用作为效率提升和经济结构优化的重要推动力的一系列经济活动；
分项释义同一对象核对
-/
def check_7fd2a85a6232_88 : Rule :=
  ⟨"数字经济", "以数据资源为关键生产要素，以现代信息网络作为重要载体，以数字技术的有效使用作为效率提升和经济结构优化的重要推动力", "一系列经济活动", none⟩
theorem rule_7fd2a85a6232_88 (e : Evidence) :
    positive (review check_7fd2a85a6232_88 e) ↔ confirmed check_7fd2a85a6232_88 e :=
  positive_iff check_7fd2a85a6232_88 e
example : tests check_7fd2a85a6232_88 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第三十六条（节选）　（一）道路测试，是指在指定路段进行的智能网联汽车自动驾驶功能测试活动；
分项释义同一对象核对
-/
def check_892ede9c75cb_36 : Rule :=
  ⟨"道路测试", "在指定路段进行", "智能网联汽车自动驾驶功能测试活动", none⟩
theorem rule_892ede9c75cb_36 (e : Evidence) :
    positive (review check_892ede9c75cb_36 e) ↔ confirmed check_892ede9c75cb_36 e :=
  positive_iff check_892ede9c75cb_36 e
example : tests check_892ede9c75cb_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
