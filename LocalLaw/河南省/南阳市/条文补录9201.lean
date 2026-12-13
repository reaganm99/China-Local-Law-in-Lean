import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第三条（节选）　本规定所称工业用地控制线是指为保障中心城区工业用地总规模，需要严格控制和保护的区域范围界限。
术语与末尾属类同一对象核对
-/
def check_e2f170ec8502_3 : Rule :=
  ⟨"工业用地控制线", "为保障中心城区工业用地总规模，需要严格控制和保护", "区域范围界限", none⟩
theorem rule_e2f170ec8502_3 (e : Evidence) :
    positive (review check_e2f170ec8502_3 e) ↔ confirmed check_e2f170ec8502_3 e :=
  positive_iff check_e2f170ec8502_3 e
example : tests check_e2f170ec8502_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
