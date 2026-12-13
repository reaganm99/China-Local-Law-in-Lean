import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三条（节选）　本条例所称生态文明，是指以尊重自然、顺应自然和保护自然为理念，遵循人与自然和谐发展的客观规律，实现人与自然和谐共生、良性循环、全面发展、持续繁荣的社会形态。
术语与末尾属类同一对象核对
-/
def check_5aec7c0eed10_3 : Rule :=
  ⟨"生态文明", "以尊重自然、顺应自然和保护自然为理念，遵循人与自然和谐发展的客观规律，实现人与自然和谐共生、良性循环、全面发展、持续繁荣", "社会形态", none⟩
theorem rule_5aec7c0eed10_3 (e : Evidence) :
    positive (review check_5aec7c0eed10_3 e) ↔ confirmed check_5aec7c0eed10_3 e :=
  positive_iff check_5aec7c0eed10_3 e
example : tests check_5aec7c0eed10_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
