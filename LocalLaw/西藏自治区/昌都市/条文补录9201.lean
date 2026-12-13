import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十三条（节选）　饮用水水源一级保护区，是指以取水口（井）为中心，为防止人为活动对取水口的直接污染，确保取水口水质安全而划定，需加以严格限制的核心区域。
术语与末尾属类同一对象核对
-/
def check_a12d7e6b2700_13 : Rule :=
  ⟨"饮用水水源一级保护区", "以取水口（井）为中心，为防止人为活动对取水口的直接污染，确保取水口水质安全而划定，需加以严格限制", "核心区域", none⟩
theorem rule_a12d7e6b2700_13 (e : Evidence) :
    positive (review check_a12d7e6b2700_13 e) ↔ confirmed check_a12d7e6b2700_13 e :=
  positive_iff check_a12d7e6b2700_13 e
example : tests check_a12d7e6b2700_13 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
