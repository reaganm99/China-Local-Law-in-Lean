import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第三条（节选）　本条例所称地震安全性评价，是指根据对建设工程场地条件和场地周围的地震活动与地震地质环境的分析，按照工程设防的风险水准，给出与工程抗震设防要求相应的地震烈度和地震动参数，以及场地的地震地质灾害预测结果。
术语与末尾属类同一对象核对
-/
def check_2a6b89065aaa_3 : Rule :=
  ⟨"地震安全性评价", "根据对建设工程场地条件和场地周围的地震活动与地震地质环境的分析，按照工程设防的风险水准，给出与工程抗震设防要求相应的地震烈度和地震动参数，以及场地", "地震地质灾害预测结果", none⟩
theorem rule_2a6b89065aaa_3 (e : Evidence) :
    positive (review check_2a6b89065aaa_3 e) ↔ confirmed check_2a6b89065aaa_3 e :=
  positive_iff check_2a6b89065aaa_3 e
example : tests check_2a6b89065aaa_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第六十三条（节选）　（二）热源生产企业，是指为供热经营企业提供热能的单位。
分项释义同一对象核对
-/
def check_50454684dd2d_63 : Rule :=
  ⟨"热源生产企业", "为供热经营企业提供热能", "单位", none⟩
theorem rule_50454684dd2d_63 (e : Evidence) :
    positive (review check_50454684dd2d_63 e) ↔ confirmed check_50454684dd2d_63 e :=
  positive_iff check_50454684dd2d_63 e
example : tests check_50454684dd2d_63 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第四十九条（节选）　本条例所称古树是指百年以上树龄的树木；
术语与末尾属类同一对象核对
-/
def check_6bf7c35e6774_49 : Rule :=
  ⟨"古树", "百年以上树龄", "树木", none⟩
theorem rule_6bf7c35e6774_49 (e : Evidence) :
    positive (review check_6bf7c35e6774_49 e) ↔ confirmed check_6bf7c35e6774_49 e :=
  positive_iff check_6bf7c35e6774_49 e
example : tests check_6bf7c35e6774_49 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四十九条（节选）　本条例所称普惠性民办幼儿园是指通过教育部门认定、面向大众、质量合格、接受财政经费补助或者政府其他方式的扶持、收费执行政府限价的非营利性民办幼儿园。
术语与末尾属类同一对象核对
-/
def check_d9106782bc39_49 : Rule :=
  ⟨"普惠性民办幼儿园", "通过教育部门认定、面向大众、质量合格、接受财政经费补助或者政府其他方式的扶持、收费执行政府限价", "非营利性民办幼儿园", none⟩
theorem rule_d9106782bc39_49 (e : Evidence) :
    positive (review check_d9106782bc39_49 e) ↔ confirmed check_d9106782bc39_49 e :=
  positive_iff check_d9106782bc39_49 e
example : tests check_d9106782bc39_49 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第三条（节选）　本条例所称散装水泥，是指不用包装，直接通过专用设备出厂、运输、储存和使用的水泥。
术语与末尾属类同一对象核对
-/
def check_5123af847c24_3 : Rule :=
  ⟨"散装水泥", "不用包装，直接通过专用设备出厂、运输、储存和使用", "水泥", none⟩
theorem rule_5123af847c24_3 (e : Evidence) :
    positive (review check_5123af847c24_3 e) ↔ confirmed check_5123af847c24_3 e :=
  positive_iff check_5123af847c24_3 e
example : tests check_5123af847c24_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长春市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d899c7c4b4fc1
原文节选
第三条（节选）　本条例所称气象灾害，是指台风、暴雨、暴雪、大风、严寒、沙尘暴、大雾、霾、寒潮、高温、干旱、霜冻、低温冷害、冰冻、雷电和冰雹等所造成的灾害。
术语与末尾属类同一对象核对
-/
def check_496f77c7568f_3 : Rule :=
  ⟨"气象灾害", "台风、暴雨、暴雪、大风、严寒、沙尘暴、大雾、霾、寒潮、高温、干旱、霜冻、低温冷害、冰冻、雷电和冰雹等所造成", "灾害", none⟩
theorem rule_496f77c7568f_3 (e : Evidence) :
    positive (review check_496f77c7568f_3 e) ↔ confirmed check_496f77c7568f_3 e :=
  positive_iff check_496f77c7568f_3 e
example : tests check_496f77c7568f_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第七十八条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括人工煤气、天然气和液化石油气等。
释义及其明列示例核对
-/
def check_efdbfeede6b7_78 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "人工煤气、天然气和液化石油气等"⟩
theorem rule_efdbfeede6b7_78 (e : Evidence) :
    positive (review check_efdbfeede6b7_78 e) ↔ confirmed check_efdbfeede6b7_78 e :=
  positive_iff check_efdbfeede6b7_78 e
example : tests check_efdbfeede6b7_78 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
