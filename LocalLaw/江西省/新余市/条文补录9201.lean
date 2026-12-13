import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第三条（节选）　本条例所称颐养之家，是指在老年人居家养老的基础上，由政府主导、村（居）民委员会管理的为老年人提供助餐、文体娱乐、日间照料和精神慰藉等服务的公益性养老服务模式。
术语与末尾属类同一对象核对
-/
def check_0ea7872f2569_3 : Rule :=
  ⟨"颐养之家", "在老年人居家养老的基础上，由政府主导、村（居）民委员会管理的为老年人提供助餐、文体娱乐、日间照料和精神慰藉等服务", "公益性养老服务模式", none⟩
theorem rule_0ea7872f2569_3 (e : Evidence) :
    positive (review check_0ea7872f2569_3 e) ↔ confirmed check_0ea7872f2569_3 e :=
  positive_iff check_0ea7872f2569_3 e
example : tests check_0ea7872f2569_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
