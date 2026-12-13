import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《安徽省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eced22df4098e
原文节选
第三十六条（节选）　本条例所称气象灾害，是指暴雨（雪）、连阴雨、干旱、台风、龙卷风、大风、寒潮、低温、高温、雷电、冰雹、霜冻、结（积）冰、大雾等天气气候事件造成的灾害。
术语与末尾属类同一对象核对
-/
def check_bbd810c42320_36 : Rule :=
  ⟨"气象灾害", "暴雨（雪）、连阴雨、干旱、台风、龙卷风、大风、寒潮、低温、高温、雷电、冰雹、霜冻、结（积）冰、大雾等天气气候事件造成", "灾害", none⟩
theorem rule_bbd810c42320_36 (e : Evidence) :
    positive (review check_bbd810c42320_36 e) ↔ confirmed check_bbd810c42320_36 e :=
  positive_iff check_bbd810c42320_36 e
example : tests check_bbd810c42320_36 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
