import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文节选
第三十五条（节选）　本条例所称大型户外广告，是指任意一边边长四米以上或者单面面积十平方米以上的户外广告。
术语与末尾属类同一对象核对
-/
def check_fc66f68e80e6_35 : Rule :=
  ⟨"大型户外广告", "任意一边边长四米以上或者单面面积十平方米以上", "户外广告", none⟩
theorem rule_fc66f68e80e6_35 (e : Evidence) :
    positive (review check_fc66f68e80e6_35 e) ↔ confirmed check_fc66f68e80e6_35 e :=
  positive_iff check_fc66f68e80e6_35 e
example : tests check_fc66f68e80e6_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第三条（节选）　本条例所称网格，是指在城市社区、农村以及其他特定空间区划之内划分的基层综合服务管理单元，包括城市社区网格、农村网格、专属网格。
释义及其明列示例核对
-/
def check_b000c7a555cc_3 : Rule :=
  ⟨"网格", "在城市社区、农村以及其他特定空间区划之内划分", "基层综合服务管理单元", some "城市社区网格、农村网格、专属网格"⟩
theorem rule_b000c7a555cc_3 (e : Evidence) :
    positive (review check_b000c7a555cc_3 e) ↔ confirmed check_b000c7a555cc_3 e :=
  positive_iff check_b000c7a555cc_3 e
example : tests check_b000c7a555cc_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
