import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第三条（节选）　本条例所称城市景观风貌，是指由自然山水格局、历史文化遗存、建筑形态与容貌、园林绿化等要素相互协调、有机融合构成的城市景观形象。
术语与末尾属类同一对象核对
-/
def check_6b1adc7dcc75_3 : Rule :=
  ⟨"城市景观风貌", "由自然山水格局、历史文化遗存、建筑形态与容貌、园林绿化等要素相互协调、有机融合构成", "城市景观形象", none⟩
theorem rule_6b1adc7dcc75_3 (e : Evidence) :
    positive (review check_6b1adc7dcc75_3 e) ↔ confirmed check_6b1adc7dcc75_3 e :=
  positive_iff check_6b1adc7dcc75_3 e
example : tests check_6b1adc7dcc75_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
