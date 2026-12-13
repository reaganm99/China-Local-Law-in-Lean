import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十八条（节选）　本条例所称雅鲁藏布江干流，是指山南市与日喀则市交界处的浪卡子县卡热乡最堆村至加查县冷达乡热当村，流经浪卡子县、贡嘎县、扎囊县、乃东区、桑日县、曲松县、加查县的雅鲁藏布江主河段。
术语与末尾属类同一对象核对
-/
def check_c45053ce1cc2_48 : Rule :=
  ⟨"雅鲁藏布江干流", "山南市与日喀则市交界处的浪卡子县卡热乡最堆村至加查县冷达乡热当村，流经浪卡子县、贡嘎县、扎囊县、乃东区、桑日县、曲松县、加查县", "雅鲁藏布江主河段", none⟩
theorem rule_c45053ce1cc2_48 (e : Evidence) :
    positive (review check_c45053ce1cc2_48 e) ↔ confirmed check_c45053ce1cc2_48 e :=
  positive_iff check_c45053ce1cc2_48 e
example : tests check_c45053ce1cc2_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第十一条（节选）　饮用水水源一级保护区，是指以取水口（井）为中心，为防止人为活动对取水口的直接污染，确保取水口水质安全而划定需加以严格限制的核心区域。
术语与末尾属类同一对象核对
-/
def check_aa2f5b14d9e3_11 : Rule :=
  ⟨"饮用水水源一级保护区", "以取水口（井）为中心，为防止人为活动对取水口的直接污染，确保取水口水质安全而划定需加以严格限制", "核心区域", none⟩
theorem rule_aa2f5b14d9e3_11 (e : Evidence) :
    positive (review check_aa2f5b14d9e3_11 e) ↔ confirmed check_aa2f5b14d9e3_11 e :=
  positive_iff check_aa2f5b14d9e3_11 e
example : tests check_aa2f5b14d9e3_11 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
