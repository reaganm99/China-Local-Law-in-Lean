import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第六十四条（节选）　（一）公园绿地，指在规划区内向公众开放，以游憩为主要功能，兼具生态、景观、文教、避险等功能，有一定游憩和服务设施的绿地；
分项释义同一对象核对
-/
def check_c0c1300d0bb2_64 : Rule :=
  ⟨"公园绿地", "在规划区内向公众开放，以游憩为主要功能，兼具生态、景观、文教、避险等功能，有一定游憩和服务设施", "绿地", none⟩
theorem rule_c0c1300d0bb2_64 (e : Evidence) :
    positive (review check_c0c1300d0bb2_64 e) ↔ confirmed check_c0c1300d0bb2_64 e :=
  positive_iff check_c0c1300d0bb2_64 e
example : tests check_c0c1300d0bb2_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第三条（节选）　本条例所称的工业遗产，是指本市历史上具有时代特征和工业风貌特色，承载着公众认同和地域归属感，反映本市工业发展历程，具有较高历史、科技、文化、艺术、经济、社会等价值的工业遗存。
术语与末尾属类同一对象核对
-/
def check_0f896e9abd33_3 : Rule :=
  ⟨"工业遗产", "本市历史上具有时代特征和工业风貌特色，承载着公众认同和地域归属感，反映本市工业发展历程，具有较高历史、科技、文化、艺术、经济、社会等价值", "工业遗存", none⟩
theorem rule_0f896e9abd33_3 (e : Evidence) :
    positive (review check_0f896e9abd33_3 e) ↔ confirmed check_0f896e9abd33_3 e :=
  positive_iff check_0f896e9abd33_3 e
example : tests check_0f896e9abd33_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
