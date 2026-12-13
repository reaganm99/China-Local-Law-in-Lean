import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第八条（节选）　本条例所称志愿者，是指以自己的时间、知识、技能、体力等从事志愿服务的自然人。
术语与末尾属类同一对象核对
-/
def check_17ad3fe628fc_8 : Rule :=
  ⟨"志愿者", "以自己的时间、知识、技能、体力等从事志愿服务", "自然人", none⟩
theorem rule_17ad3fe628fc_8 (e : Evidence) :
    positive (review check_17ad3fe628fc_8 e) ↔ confirmed check_17ad3fe628fc_8 e :=
  positive_iff check_17ad3fe628fc_8 e
example : tests check_17ad3fe628fc_8 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会文明进步的行为。
术语与末尾属类同一对象核对
-/
def check_f0b9aacd1562_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，体现社会主义核心价值观，符合社会主义道德要求，维护公序良俗、弘扬时代新风、推动社会文明进步", "行为", none⟩
theorem rule_f0b9aacd1562_3 (e : Evidence) :
    positive (review check_f0b9aacd1562_3 e) ↔ confirmed check_f0b9aacd1562_3 e :=
  positive_iff check_f0b9aacd1562_3 e
example : tests check_f0b9aacd1562_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
