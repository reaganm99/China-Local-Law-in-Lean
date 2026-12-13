import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十五条（节选）　本条例所称物业权利人，是指不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任的单位。
术语与末尾属类同一对象核对
-/
def check_ece0151f5db6_15 : Rule :=
  ⟨"物业权利人", "不动产所有权人、合法建造或者依法取得不动产但尚未办理不动产登记的单位和个人、承担城市公共空间和设施建设管理责任", "单位", none⟩
theorem rule_ece0151f5db6_15 (e : Evidence) :
    positive (review check_ece0151f5db6_15 e) ↔ confirmed check_ece0151f5db6_15 e :=
  positive_iff check_ece0151f5db6_15 e
example : tests check_ece0151f5db6_15 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
