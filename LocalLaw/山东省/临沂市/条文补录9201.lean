import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第二条（节选）　本条例所称红色文化精神资源，是指以水乳交融、生死与共为核心特质的沂蒙精神。
术语与末尾属类同一对象核对
-/
def check_8f262eb76525_2 : Rule :=
  ⟨"红色文化精神资源", "以水乳交融、生死与共为核心特质", "沂蒙精神", none⟩
theorem rule_8f262eb76525_2 (e : Evidence) :
    positive (review check_8f262eb76525_2 e) ↔ confirmed check_8f262eb76525_2 e :=
  positive_iff check_8f262eb76525_2 e
example : tests check_8f262eb76525_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
