import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第二条（节选）　本办法所称科技成果，是指通过科学研究与技术开发所产生的具有实用价值的成果。
术语与末尾属类同一对象核对
-/
def check_62a7c8aac3fc_2 : Rule :=
  ⟨"科技成果", "通过科学研究与技术开发所产生的具有实用价值", "成果", none⟩
theorem rule_62a7c8aac3fc_2 (e : Evidence) :
    positive (review check_62a7c8aac3fc_2 e) ↔ confirmed check_62a7c8aac3fc_2 e :=
  positive_iff check_62a7c8aac3fc_2 e
example : tests check_62a7c8aac3fc_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
