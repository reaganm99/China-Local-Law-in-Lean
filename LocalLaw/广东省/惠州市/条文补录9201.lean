import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第三十一条（节选）　本条例所称西枝江流域，是指从西枝江源头至东新桥出东江口的西枝江干流及其全部支流在惠州市境内的集雨面积。
术语与末尾属类同一对象核对
-/
def check_0faa1de155e8_31 : Rule :=
  ⟨"西枝江流域", "从西枝江源头至东新桥出东江口的西枝江干流及其全部支流在惠州市境内", "集雨面积", none⟩
theorem rule_0faa1de155e8_31 (e : Evidence) :
    positive (review check_0faa1de155e8_31 e) ↔ confirmed check_0faa1de155e8_31 e :=
  positive_iff check_0faa1de155e8_31 e
example : tests check_0faa1de155e8_31 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
