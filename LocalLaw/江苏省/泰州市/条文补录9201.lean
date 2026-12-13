import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第五十四条（节选）　（一）历史城区，是指城镇中能体现其历史发展过程或者某一发展时期风貌的地区。
分项释义同一对象核对
-/
def check_906544868dc1_54 : Rule :=
  ⟨"历史城区", "城镇中能体现其历史发展过程或者某一发展时期风貌", "地区", none⟩
theorem rule_906544868dc1_54 (e : Evidence) :
    positive (review check_906544868dc1_54 e) ↔ confirmed check_906544868dc1_54 e :=
  positive_iff check_906544868dc1_54 e
example : tests check_906544868dc1_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第四十七条（节选）　（五）设计使用年限，是指设计规定的结构或者结构构件不需进行大修即可按其预定目的使用的时期；
分项释义同一对象核对
-/
def check_37e02e8eeca7_47 : Rule :=
  ⟨"设计使用年限", "设计规定的结构或者结构构件不需进行大修即可按其预定目的使用", "时期", none⟩
theorem rule_37e02e8eeca7_47 (e : Evidence) :
    positive (review check_37e02e8eeca7_47 e) ↔ confirmed check_37e02e8eeca7_47 e :=
  positive_iff check_37e02e8eeca7_47 e
example : tests check_37e02e8eeca7_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第三条（节选）　本条例所称河长制，是指在相应河湖设立河长、湖长（以下统称河长），由其组织领导、监督协调责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作的机制。
术语与末尾属类同一对象核对
-/
def check_4aee7ae41467_3 : Rule :=
  ⟨"河长制", "在相应河湖设立河长、湖长（以下统称河长），由其组织领导、监督协调责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作", "机制", none⟩
theorem rule_4aee7ae41467_3 (e : Evidence) :
    positive (review check_4aee7ae41467_3 e) ↔ confirmed check_4aee7ae41467_3 e :=
  positive_iff check_4aee7ae41467_3 e
example : tests check_4aee7ae41467_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
