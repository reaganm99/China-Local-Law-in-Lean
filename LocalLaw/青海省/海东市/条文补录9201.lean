import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第三条（节选）　本条例所称绿色宜居城市，是指生态景观美丽和谐、经济社会人文环境融合、生活安全便捷、公共服务功能健全、活动空间宜居适度的城市形态。
术语与末尾属类同一对象核对
-/
def check_bb8826a2bb84_3 : Rule :=
  ⟨"绿色宜居城市", "生态景观美丽和谐、经济社会人文环境融合、生活安全便捷、公共服务功能健全、活动空间宜居适度", "城市形态", none⟩
theorem rule_bb8826a2bb84_3 (e : Evidence) :
    positive (review check_bb8826a2bb84_3 e) ↔ confirmed check_bb8826a2bb84_3 e :=
  positive_iff check_bb8826a2bb84_3 e
example : tests check_bb8826a2bb84_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
