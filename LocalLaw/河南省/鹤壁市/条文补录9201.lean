import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第三条（节选）　本条例所称传统村落，是指形成年代久远，拥有物质形态和非物质形态文化遗产，具有较高历史、文化、科学、艺术、社会、经济价值，能够体现文化特色或者传统风貌，列入国家级、省级传统村落名录的村落。
术语与末尾属类同一对象核对
-/
def check_dae0d98ef92d_3 : Rule :=
  ⟨"传统村落", "形成年代久远，拥有物质形态和非物质形态文化遗产，具有较高历史、文化、科学、艺术、社会、经济价值，能够体现文化特色或者传统风貌，列入国家级、省级传统村落名录", "村落", none⟩
theorem rule_dae0d98ef92d_3 (e : Evidence) :
    positive (review check_dae0d98ef92d_3 e) ↔ confirmed check_dae0d98ef92d_3 e :=
  positive_iff check_dae0d98ef92d_3 e
example : tests check_dae0d98ef92d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第三条（节选）　本条例所称辛村遗址，是指以鹤壁市辛村为核心区域、国务院核定并公布为全国重点文物保护单位的商周时期文化遗址。
术语与末尾属类同一对象核对
-/
def check_1caf5587da9b_3 : Rule :=
  ⟨"辛村遗址", "以鹤壁市辛村为核心区域、国务院核定并公布为全国重点文物保护单位", "商周时期文化遗址", none⟩
theorem rule_1caf5587da9b_3 (e : Evidence) :
    positive (review check_1caf5587da9b_3 e) ↔ confirmed check_1caf5587da9b_3 e :=
  positive_iff check_1caf5587da9b_3 e
example : tests check_1caf5587da9b_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
