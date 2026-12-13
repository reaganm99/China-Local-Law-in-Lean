import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第十一条（节选）　一级保护区，是指以取水口为中心，为防止人为活动对取水口的直接污染，确保取水口水质安全而划定的需要严格限制的核心区域。
术语与末尾属类同一对象核对
-/
def check_fad54f77c27e_11 : Rule :=
  ⟨"一级保护区", "以取水口为中心，为防止人为活动对取水口的直接污染，确保取水口水质安全而划定的需要严格限制", "核心区域", none⟩
theorem rule_fad54f77c27e_11 (e : Evidence) :
    positive (review check_fad54f77c27e_11 e) ↔ confirmed check_fad54f77c27e_11 e :=
  positive_iff check_fad54f77c27e_11 e
example : tests check_fad54f77c27e_11 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
