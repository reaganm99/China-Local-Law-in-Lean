import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第三条（节选）　本条例所称襄阳古城是指襄阳城墙与护城河围合范围的历史城区。
术语与末尾属类同一对象核对
-/
def check_afa446c5bbe6_3 : Rule :=
  ⟨"襄阳古城", "襄阳城墙与护城河围合范围", "历史城区", none⟩
theorem rule_afa446c5bbe6_3 (e : Evidence) :
    positive (review check_afa446c5bbe6_3 e) ↔ confirmed check_afa446c5bbe6_3 e :=
  positive_iff check_afa446c5bbe6_3 e
example : tests check_afa446c5bbe6_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
