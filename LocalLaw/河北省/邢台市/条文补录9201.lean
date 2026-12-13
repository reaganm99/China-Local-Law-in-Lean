import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第三条（节选）　本条例所称工业遗产，是指本市行政区域内，反映工业发展历程，具有历史时代特征和风貌特色，承载着公众认同和地域归属感，具有较高历史、科技、文化、艺术、社会等价值，经过相关程序认定的工业遗存。
术语与末尾属类同一对象核对
-/
def check_fe9b8ebaac3c_3 : Rule :=
  ⟨"工业遗产", "本市行政区域内，反映工业发展历程，具有历史时代特征和风貌特色，承载着公众认同和地域归属感，具有较高历史、科技、文化、艺术、社会等价值，经过相关程序认定", "工业遗存", none⟩
theorem rule_fe9b8ebaac3c_3 (e : Evidence) :
    positive (review check_fe9b8ebaac3c_3 e) ↔ confirmed check_fe9b8ebaac3c_3 e :=
  positive_iff check_fe9b8ebaac3c_3 e
example : tests check_fe9b8ebaac3c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第三条（节选）　本条例所称社会信用，是指具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中履行法定义务或者约定义务的状态。
术语与末尾属类同一对象核对
-/
def check_14e16e130e0d_3 : Rule :=
  ⟨"社会信用", "具有完全民事行为能力的自然人、法人和非法人组织（以下统称信用主体）在社会和经济活动中履行法定义务或者约定义务", "状态", none⟩
theorem rule_14e16e130e0d_3 (e : Evidence) :
    positive (review check_14e16e130e0d_3 e) ↔ confirmed check_14e16e130e0d_3 e :=
  positive_iff check_14e16e130e0d_3 e
example : tests check_14e16e130e0d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
