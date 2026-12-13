import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第二条（节选）　本条例所称行政执法责任制，是指依法确定执法主体资格，明确执法职责，规范执法行为，追究违法执法责任，加强执法监督的制度体系。
术语与末尾属类同一对象核对
-/
def check_5fe93e8bc769_2 : Rule :=
  ⟨"行政执法责任制", "依法确定执法主体资格，明确执法职责，规范执法行为，追究违法执法责任，加强执法监督", "制度体系", none⟩
theorem rule_5fe93e8bc769_2 (e : Evidence) :
    positive (review check_5fe93e8bc769_2 e) ↔ confirmed check_5fe93e8bc769_2 e :=
  positive_iff check_5fe93e8bc769_2 e
example : tests check_5fe93e8bc769_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
