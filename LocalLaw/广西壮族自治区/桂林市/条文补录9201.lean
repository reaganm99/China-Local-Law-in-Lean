import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二条（节选）　本条例所称可持续利用是指合理、节约、高效利用喀斯特景观资源，不断开发创新替代资源，保护喀斯特景观资源原真性和完整性，满足当代与后代发展的需要。
术语与末尾属类同一对象核对
-/
def check_1b515a7a18f3_2 : Rule :=
  ⟨"可持续利用", "合理、节约、高效利用喀斯特景观资源，不断开发创新替代资源，保护喀斯特景观资源原真性和完整性，满足当代与后代发展", "需要", none⟩
theorem rule_1b515a7a18f3_2 (e : Evidence) :
    positive (review check_1b515a7a18f3_2 e) ↔ confirmed check_1b515a7a18f3_2 e :=
  positive_iff check_1b515a7a18f3_2 e
example : tests check_1b515a7a18f3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
