import Std

/- 《乐山市畜禽水产养殖污染防治条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市畜禽水产养殖污染防治条例»

/- 原文
第二条　本条例适用于本市行政区域内，规模以下畜禽养殖专业户、散养户（以下统称畜禽养殖者）和水产养殖者从事以经营为目的的养殖活动的污染防治，其具体认定标准由市人民政府制定并公布。
畜禽规模养殖污染防治依照国务院《畜禽规模养殖污染防治条例》执行。
-/

/- 养殖污染防治行政适用范围。乐山市内经营性规模以下畜禽养殖或经营性水产养殖的污染防治适用本条例。 -/
def art2Rule (inCity commercial belowScaleLivestock aquaculture : Bool) : Bool :=
  inCity && commercial && (belowScaleLivestock || aquaculture)

theorem commercialAquacultureWithinScope (inCity commercial belowScaleLivestock aquaculture : Bool)
    (h : (inCity && commercial && (belowScaleLivestock || aquaculture)) = true) : art2Rule inCity commercial belowScaleLivestock aquaculture = true := by
  exact h

example : art2Rule true true false true = true := by decide
example : art2Rule true false false true = false := by decide

end LocalLaw.«四川省».«乐山市».«乐山市畜禽水产养殖污染防治条例»


/- 《乐山市畜禽水产养殖污染防治条例》
乐山市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市畜禽水产养殖污染防治条例».Extra14

/- 原文
第十四条　染疫畜禽和水生动物、病死畜禽和水生动物、病害畜禽和水生动物产品，应当按照有关法律法规和国家规定进行深埋、化制、焚烧等无害化处理，不得随意处置。鼓励交由专业无害化处理单位集中处理，市、县级人民政府对处理费用按照国家有关规定给予适当补助。
-/

/- 市、县级人民政府对处理费用的补助。市、县级人民政府对本条所涉处理费用，按照国家有关规定给予适当补助。 -/
inductive SubsidyAuthority where
  | cityGovernment
  | countyGovernment
  | townshipGovernment
  deriving DecidableEq

def Article14SubsidyDuty (authority : SubsidyAuthority)
    (coveredCost meetsNationalRules : Prop) : Prop :=
  (authority = .cityGovernment ∨ authority = .countyGovernment) ∧
    coveredCost ∧ meetsNationalRules

theorem subsidyDutyForCityAndCounty {coveredCost meetsNationalRules : Prop}
    (cost : coveredCost) (rules : meetsNationalRules) :
    Article14SubsidyDuty .cityGovernment coveredCost meetsNationalRules ∧
      Article14SubsidyDuty .countyGovernment coveredCost meetsNationalRules :=
  ⟨⟨Or.inl rfl, cost, rules⟩, ⟨Or.inr rfl, cost, rules⟩⟩

example : Article14SubsidyDuty .countyGovernment True True :=
  (subsidyDutyForCityAndCounty True.intro True.intro).2

example : ¬ Article14SubsidyDuty .townshipGovernment True True := by
  unfold Article14SubsidyDuty
  decide

example : ¬ Article14SubsidyDuty .cityGovernment True False := by
  unfold Article14SubsidyDuty
  decide

end LocalLaw.«四川省».«乐山市».«乐山市畜禽水产养殖污染防治条例».Extra14
