import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第四十条（节选）　（四）古树名木，是指树龄在百年以上的，以及珍贵、稀有或者具有历史、科学、文化价值、重要纪念意义的树木。
分项释义同一对象核对
-/
def check_49d37d16ddd2_40 : Rule :=
  ⟨"古树名木", "树龄在百年以上的，以及珍贵、稀有或者具有历史、科学、文化价值、重要纪念意义", "树木", none⟩
theorem rule_49d37d16ddd2_40 (e : Evidence) :
    positive (review check_49d37d16ddd2_40 e) ↔ confirmed check_49d37d16ddd2_40 e :=
  positive_iff check_49d37d16ddd2_40 e
example : tests check_49d37d16ddd2_40 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
