import Std

/- 《金华市火腿产业发展促进条例》
金华市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-11-07
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
-/

namespace LocalLaw.«浙江省».«金华市».«金华市火腿产业发展促进条例»

/- 原文
第二条　本市行政区域内火腿产业的传承、发展及其相关监督管理等活动，适用本条例。
本条例所称火腿，是指在本市行政区域内生产，以猪后腿为原料，经腌制、风干、发酵等工艺加工而成，具有独特地方风味和品质特征的肉制品，包括地理标志产品金华火腿、依法使用“金华市金华火腿”地理标志证明商标和“金华”注册商标的火腿以及其他符合相关质量标准的火腿。
本条例所称火腿产业，是指以火腿及相关制品为核心，集养殖、屠宰、加工、销售、品牌建设和文化推广等生产经营与服务所形成的产业集群。
-/

/- 首款地域及活动范围。本市行政区域内火腿产业的传承、发展和相关监督管理等活动适用本条例 -/
inductive HamIndustryActivity where
  | preservation
  | development
  | relatedSupervision
  | unrelated

def appliesToEnumeratedHamIndustryActivity
    (inCity : Bool) (activity : HamIndustryActivity) : Bool :=
  inCity && (match activity with
    | .preservation | .development | .relatedSupervision => true
    | .unrelated => false)

theorem outsideCityIsOutsideEnumeratedScope (activity : HamIndustryActivity) :
    appliesToEnumeratedHamIndustryActivity false activity = false := by
  rfl

example : appliesToEnumeratedHamIndustryActivity true .relatedSupervision = true := rfl
example : appliesToEnumeratedHamIndustryActivity false .development = false := rfl
example : appliesToEnumeratedHamIndustryActivity true .unrelated = false := rfl

end LocalLaw.«浙江省».«金华市».«金华市火腿产业发展促进条例»
