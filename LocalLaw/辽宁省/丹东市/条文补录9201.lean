import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第三条（节选）　本条例所称气象灾害，是指台风、暴雨、暴雪、寒潮、大风、沙尘暴、低温、高温、干旱、雷电、冰雹、霜冻、大雾和霾等所造成的灾害。
术语与末尾属类同一对象核对
-/
def check_a57559c58517_3 : Rule :=
  ⟨"气象灾害", "台风、暴雨、暴雪、寒潮、大风、沙尘暴、低温、高温、干旱、雷电、冰雹、霜冻、大雾和霾等所造成", "灾害", none⟩
theorem rule_a57559c58517_3 (e : Evidence) :
    positive (review check_a57559c58517_3 e) ↔ confirmed check_a57559c58517_3 e :=
  positive_iff check_a57559c58517_3 e
example : tests check_a57559c58517_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
