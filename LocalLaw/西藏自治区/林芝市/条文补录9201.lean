import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第五十二条（节选）　本条例所称雅鲁藏布江干流是指山南林芝交界处的朗县仲达镇仲达村至墨脱县巴昔卡，流经朗县、米林县、巴宜区、墨脱县的雅鲁藏布江主河段；
术语与末尾属类同一对象核对
-/
def check_bca12989c8dc_52 : Rule :=
  ⟨"雅鲁藏布江干流", "山南林芝交界处的朗县仲达镇仲达村至墨脱县巴昔卡，流经朗县、米林县、巴宜区、墨脱县", "雅鲁藏布江主河段", none⟩
theorem rule_bca12989c8dc_52 (e : Evidence) :
    positive (review check_bca12989c8dc_52 e) ↔ confirmed check_bca12989c8dc_52 e :=
  positive_iff check_bca12989c8dc_52 e
example : tests check_bca12989c8dc_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
