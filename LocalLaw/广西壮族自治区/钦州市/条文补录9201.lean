import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《钦州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab219017a8e672e130431
原文节选
第三条（节选）　本条例所称传统村落，是指形成年代较早，拥有较为丰富的物质形态和非物质形态文化遗产，具有一定的历史、文化、科学、艺术、社会、经济等价值，能较完整体现传统风貌和地域文化特色，并列入中国传统村落名录、广西传统村落名录或者钦州传统村落名录的村落。
术语与末尾属类同一对象核对
-/
def check_7e4f1afb9755_3 : Rule :=
  ⟨"传统村落", "形成年代较早，拥有较为丰富的物质形态和非物质形态文化遗产，具有一定的历史、文化、科学、艺术、社会、经济等价值，能较完整体现传统风貌和地域文化特色，并列入中国传统村落名录、广西传统村落名录或者钦州传统村落名录", "村落", none⟩
theorem rule_7e4f1afb9755_3 (e : Evidence) :
    positive (review check_7e4f1afb9755_3 e) ↔ confirmed check_7e4f1afb9755_3 e :=
  positive_iff check_7e4f1afb9755_3 e
example : tests check_7e4f1afb9755_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
