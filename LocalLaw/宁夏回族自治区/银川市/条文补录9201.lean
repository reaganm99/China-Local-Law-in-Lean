import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第三十七条（节选）　（二）历史文化街区，是指经自治区人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域；
分项释义同一对象核对
-/
def check_c0619fd4103b_37 : Rule :=
  ⟨"历史文化街区", "经自治区人民政府核定公布的保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模", "区域", none⟩
theorem rule_c0619fd4103b_37 (e : Evidence) :
    positive (review check_c0619fd4103b_37 e) ↔ confirmed check_c0619fd4103b_37 e :=
  positive_iff check_c0619fd4103b_37 e
example : tests check_c0619fd4103b_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十七条（节选）　本条例所称工业噪声，是指在工业生产活动中产生的干扰周围生活环境的声音。
术语与末尾属类同一对象核对
-/
def check_7ce56fcc2d7c_17 : Rule :=
  ⟨"工业噪声", "在工业生产活动中产生的干扰周围生活环境", "声音", none⟩
theorem rule_7ce56fcc2d7c_17 (e : Evidence) :
    positive (review check_7ce56fcc2d7c_17 e) ↔ confirmed check_7ce56fcc2d7c_17 e :=
  positive_iff check_7ce56fcc2d7c_17 e
example : tests check_7ce56fcc2d7c_17 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第二十四条（节选）　本条例所称建筑施工噪声，是指在建筑施工过程中产生的干扰周围生活环境的声音。
术语与末尾属类同一对象核对
-/
def check_7ce56fcc2d7c_24 : Rule :=
  ⟨"建筑施工噪声", "在建筑施工过程中产生的干扰周围生活环境", "声音", none⟩
theorem rule_7ce56fcc2d7c_24 (e : Evidence) :
    positive (review check_7ce56fcc2d7c_24 e) ↔ confirmed check_7ce56fcc2d7c_24 e :=
  positive_iff check_7ce56fcc2d7c_24 e
example : tests check_7ce56fcc2d7c_24 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第三十四条（节选）　本条例所称的综合管廊又称共同沟，是指实施统一规划、设计、施工和维护，建于城市地下用于敷设多种市政公共设施管线及其附属设施的构筑物。
术语与末尾属类同一对象核对
-/
def check_42b2fb308f78_34 : Rule :=
  ⟨"综合管廊又称共同沟", "实施统一规划、设计、施工和维护，建于城市地下用于敷设多种市政公共设施管线及其附属设施", "构筑物", none⟩
theorem rule_42b2fb308f78_34 (e : Evidence) :
    positive (review check_42b2fb308f78_34 e) ↔ confirmed check_42b2fb308f78_34 e :=
  positive_iff check_42b2fb308f78_34 e
example : tests check_42b2fb308f78_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三条（节选）　城市公共供水，是指城市公共供水企业以公共供水管网及其附属设施向单位和居民提供生活、生产和其他各项用水的行为。
术语与末尾属类同一对象核对
-/
def check_148f56f02fb0_3 : Rule :=
  ⟨"城市公共供水", "城市公共供水企业以公共供水管网及其附属设施向单位和居民提供生活、生产和其他各项用水", "行为", none⟩
theorem rule_148f56f02fb0_3 (e : Evidence) :
    positive (review check_148f56f02fb0_3 e) ↔ confirmed check_148f56f02fb0_3 e :=
  positive_iff check_148f56f02fb0_3 e
example : tests check_148f56f02fb0_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第六条（节选）　房地产开发企业，是指以营利为目的，从事房地产开发和经营的企业。
术语与末尾属类同一对象核对
-/
def check_1b968d79ad37_6 : Rule :=
  ⟨"房地产开发企业", "以营利为目的，从事房地产开发和经营", "企业", none⟩
theorem rule_1b968d79ad37_6 (e : Evidence) :
    positive (review check_1b968d79ad37_6 e) ↔ confirmed check_1b968d79ad37_6 e :=
  positive_iff check_1b968d79ad37_6 e
example : tests check_1b968d79ad37_6 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第四十三条（节选）　（二）公共数据是指公共机构、公共服务企业为履行职责收集、制作、使用的数据。
分项释义同一对象核对
-/
def check_92b08fe211a7_43 : Rule :=
  ⟨"公共数据", "公共机构、公共服务企业为履行职责收集、制作、使用", "数据", none⟩
theorem rule_92b08fe211a7_43 (e : Evidence) :
    positive (review check_92b08fe211a7_43 e) ↔ confirmed check_92b08fe211a7_43 e :=
  positive_iff check_92b08fe211a7_43 e
example : tests check_92b08fe211a7_43 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第五十二条（节选）　（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气、人工煤气等。
释义及其明列示例核对
-/
def check_874ad26f884a_52 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气、人工煤气等"⟩
theorem rule_874ad26f884a_52 (e : Evidence) :
    positive (review check_874ad26f884a_52 e) ↔ confirmed check_874ad26f884a_52 e :=
  positive_iff check_874ad26f884a_52 e
example : tests check_874ad26f884a_52 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
原文节选
第五十二条（节选）　（二）不可降解塑料袋，是指以聚丙烯、聚酯、尼龙等为主要原料制成的塑料袋。
分项释义同一对象核对
-/
def check_2ca310dfe2c6_52 : Rule :=
  ⟨"不可降解塑料袋", "以聚丙烯、聚酯、尼龙等为主要原料制成", "塑料袋", none⟩
theorem rule_2ca310dfe2c6_52 (e : Evidence) :
    positive (review check_2ca310dfe2c6_52 e) ↔ confirmed check_2ca310dfe2c6_52 e :=
  positive_iff check_2ca310dfe2c6_52 e
example : tests check_2ca310dfe2c6_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
原文节选
第三十七条（节选）　（一）遗产区，是指承载西夏陵世界文化遗产突出普遍价值，对西夏陵世界文化遗产本体及周围一定范围实施重点保护的区域；
分项释义同一对象核对
-/
def check_0214f6837fd9_37 : Rule :=
  ⟨"遗产区", "承载西夏陵世界文化遗产突出普遍价值，对西夏陵世界文化遗产本体及周围一定范围实施重点保护", "区域", none⟩
theorem rule_0214f6837fd9_37 (e : Evidence) :
    positive (review check_0214f6837fd9_37 e) ↔ confirmed check_0214f6837fd9_37 e :=
  positive_iff check_0214f6837fd9_37 e
example : tests check_0214f6837fd9_37 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
