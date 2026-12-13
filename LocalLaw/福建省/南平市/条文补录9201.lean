import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第三条（节选）　本办法所称廊桥，是指采用传统营造技艺建造，设有廊屋并具有一定历史、艺术、科学价值的桥梁。
术语与末尾属类同一对象核对
-/
def check_9abaa1212eef_3 : Rule :=
  ⟨"廊桥", "采用传统营造技艺建造，设有廊屋并具有一定历史、艺术、科学价值", "桥梁", none⟩
theorem rule_9abaa1212eef_3 (e : Evidence) :
    positive (review check_9abaa1212eef_3 e) ↔ confirmed check_9abaa1212eef_3 e :=
  positive_iff check_9abaa1212eef_3 e
example : tests check_9abaa1212eef_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
