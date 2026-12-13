import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第三条（节选）　本条例所称户外广告，是指利用建（构）筑物、场地、设施、交通工具等，设置灯箱、霓虹灯、电子显示装置、展示牌、实物造型等设施，以文字、图像或者其他形式向户外发布的广告。
术语与末尾属类同一对象核对
-/
def check_dbce7bd39cdd_3 : Rule :=
  ⟨"户外广告", "利用建（构）筑物、场地、设施、交通工具等，设置灯箱、霓虹灯、电子显示装置、展示牌、实物造型等设施，以文字、图像或者其他形式向户外发布", "广告", none⟩
theorem rule_dbce7bd39cdd_3 (e : Evidence) :
    positive (review check_dbce7bd39cdd_3 e) ↔ confirmed check_dbce7bd39cdd_3 e :=
  positive_iff check_dbce7bd39cdd_3 e
example : tests check_dbce7bd39cdd_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
