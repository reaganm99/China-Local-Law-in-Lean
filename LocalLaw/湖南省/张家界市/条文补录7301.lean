import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第三条（节选）　本条例所称户外广告设置，是指利用户外场所、空间、设施、移动载体等，以文字、图像、电子显示装置、展示牌、实物造型等方式，发布广告的行为。
定义的属类与限定语核对
-/
def check_e14654e20914_3 : Rule :=
  ⟨"户外广告设置", "利用户外场所、空间、设施、移动载体等，以文字、图像、电子显示装置、展示牌、实物造型等方式，发布广告", "行为", []⟩
theorem rule_e14654e20914_3 (e : Evidence) :
    review check_e14654e20914_3 e = .matched ↔ fits check_e14654e20914_3 e :=
  matched_iff check_e14654e20914_3 e
example : tests check_e14654e20914_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
