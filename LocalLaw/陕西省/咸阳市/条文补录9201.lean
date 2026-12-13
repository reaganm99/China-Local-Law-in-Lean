import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第七十条（节选）　（二）不可降解塑料袋，是指以聚丙烯、聚酯、尼龙等为主要原料制成的塑料袋。
分项释义同一对象核对
-/
def check_ae5fe15a34b6_70 : Rule :=
  ⟨"不可降解塑料袋", "以聚丙烯、聚酯、尼龙等为主要原料制成", "塑料袋", none⟩
theorem rule_ae5fe15a34b6_70 (e : Evidence) :
    positive (review check_ae5fe15a34b6_70 e) ↔ confirmed check_ae5fe15a34b6_70 e :=
  positive_iff check_ae5fe15a34b6_70 e
example : tests check_ae5fe15a34b6_70 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
