import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第四十五条（节选）　中深层地热水，是指由地质作用形成的，埋藏深度在二百米以下、四千米以内的，温度高于二十五摄氏度的水资源。
术语与末尾属类同一对象核对
-/
def check_c03a27a1bde6_45 : Rule :=
  ⟨"中深层地热水", "由地质作用形成的，埋藏深度在二百米以下、四千米以内的，温度高于二十五摄氏度", "水资源", none⟩
theorem rule_c03a27a1bde6_45 (e : Evidence) :
    positive (review check_c03a27a1bde6_45 e) ↔ confirmed check_c03a27a1bde6_45 e :=
  positive_iff check_c03a27a1bde6_45 e
example : tests check_c03a27a1bde6_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第三十三条（节选）　本条例所称雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
术语与末尾属类同一对象核对
-/
def check_a9f786702985_33 : Rule :=
  ⟨"雨水年径流总量控制率", "通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量", "比值", none⟩
theorem rule_a9f786702985_33 (e : Evidence) :
    positive (review check_a9f786702985_33 e) ↔ confirmed check_a9f786702985_33 e :=
  positive_iff check_a9f786702985_33 e
example : tests check_a9f786702985_33 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
