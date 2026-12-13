import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第三条（节选）　本条例所称工业遗产，是指反映工业文明发展历程，经过相关程序认定的具有历史、科技、文化、艺术、经济、社会等价值的工业遗存。
术语与末尾属类同一对象核对
-/
def check_3914d4ff0e53_3 : Rule :=
  ⟨"工业遗产", "反映工业文明发展历程，经过相关程序认定的具有历史、科技、文化、艺术、经济、社会等价值", "工业遗存", none⟩
theorem rule_3914d4ff0e53_3 (e : Evidence) :
    positive (review check_3914d4ff0e53_3 e) ↔ confirmed check_3914d4ff0e53_3 e :=
  positive_iff check_3914d4ff0e53_3 e
example : tests check_3914d4ff0e53_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
