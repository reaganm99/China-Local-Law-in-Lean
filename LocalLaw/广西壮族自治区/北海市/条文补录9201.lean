import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第二条（节选）　本条例所称合浦汉墓群，是指位于本市合浦县廉州镇，经国务院公布为全国重点文物保护单位的以汉墓为主的古墓葬群。
术语与末尾属类同一对象核对
-/
def check_8db319d20e08_2 : Rule :=
  ⟨"合浦汉墓群", "位于本市合浦县廉州镇，经国务院公布为全国重点文物保护单位的以汉墓为主", "古墓葬群", none⟩
theorem rule_8db319d20e08_2 (e : Evidence) :
    positive (review check_8db319d20e08_2 e) ↔ confirmed check_8db319d20e08_2 e :=
  positive_iff check_8db319d20e08_2 e
example : tests check_8db319d20e08_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
