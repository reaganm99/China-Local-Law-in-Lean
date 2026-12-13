import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第三条（节选）　本条例所称建筑装饰装修，是指装修人使用装饰装修材料，对建筑物、构筑物外表和内部进行修饰处理的活动，包括公共建筑和居住建筑装饰装修。
释义及其明列示例核对
-/
def check_0ce9a52758d8_3 : Rule :=
  ⟨"建筑装饰装修", "装修人使用装饰装修材料，对建筑物、构筑物外表和内部进行修饰处理", "活动", some "公共建筑和居住建筑装饰装修"⟩
theorem rule_0ce9a52758d8_3 (e : Evidence) :
    positive (review check_0ce9a52758d8_3 e) ↔ confirmed check_0ce9a52758d8_3 e :=
  positive_iff check_0ce9a52758d8_3 e
example : tests check_0ce9a52758d8_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第三条（节选）　本条例所称牌匾标识，是指在办公、经营场所设置的带有名称、字号、标志等内容的标识。
术语与末尾属类同一对象核对
-/
def check_5ccb4ed885ae_3 : Rule :=
  ⟨"牌匾标识", "在办公、经营场所设置的带有名称、字号、标志等内容", "标识", none⟩
theorem rule_5ccb4ed885ae_3 (e : Evidence) :
    positive (review check_5ccb4ed885ae_3 e) ↔ confirmed check_5ccb4ed885ae_3 e :=
  positive_iff check_5ccb4ed885ae_3 e
example : tests check_5ccb4ed885ae_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
