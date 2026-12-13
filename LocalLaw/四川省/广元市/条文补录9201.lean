import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第三条（节选）　本条例所称剑门蜀道，是指北起朝天区中子镇，经利州区、昭化区，南至剑阁县武连镇的广元市行政区域内的金牛古道。
术语与末尾属类同一对象核对
-/
def check_d683bfa29475_3 : Rule :=
  ⟨"剑门蜀道", "北起朝天区中子镇，经利州区、昭化区，南至剑阁县武连镇的广元市行政区域内", "金牛古道", none⟩
theorem rule_d683bfa29475_3 (e : Evidence) :
    positive (review check_d683bfa29475_3 e) ↔ confirmed check_d683bfa29475_3 e :=
  positive_iff check_d683bfa29475_3 e
example : tests check_d683bfa29475_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
