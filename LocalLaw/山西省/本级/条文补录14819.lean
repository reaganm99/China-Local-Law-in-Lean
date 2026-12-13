import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第二条（节选）　地方志书，是指全面系统、客观真实地记述本行政区域自然、政治、经济、文化和社会的历史与现状的资料性文献。
术语与末尾属类同一对象核对
-/
def check_9b2b97be4d2e_2 : Rule :=
  ⟨"地方志书", "全面系统、客观真实地记述本行政区域自然、政治、经济、文化和社会的历史与现状", "资料性文献", none⟩
theorem rule_9b2b97be4d2e_2 (e : Evidence) :
    positive (review check_9b2b97be4d2e_2 e) ↔ confirmed check_9b2b97be4d2e_2 e :=
  positive_iff check_9b2b97be4d2e_2 e
example : tests check_9b2b97be4d2e_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
