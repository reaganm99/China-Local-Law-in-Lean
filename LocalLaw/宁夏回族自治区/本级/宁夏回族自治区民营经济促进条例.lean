import Std

/- 《宁夏回族自治区民营经济促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区民营经济促进条例»

/- 原文
第二十二条　县级以上人民政府及其自然资源主管部门应当完善土地供应机制，根据民营经济组织用地需求，推行工业用地标准地供应，推进长期租赁、先租后让、弹性年期出让等方式供应土地。对新产业新业态实施差别化用地政策，保障产业融合发展的合理用地需求。
已取得国有建设用地使用权的工业用地，在符合国土空间规划、不改变用途的前提下，提高土地利用率和增加容积率的，不再增收土地价款。
-/

/- 第二款。已取得国有建设用地使用权的工业用地，在符合规划且用途不变的前提下提高土地利用率和增加容积率，适用不再增收土地价款的规定。 -/
def noAdditionalLandPrice (industrial hasRight planConformity sameUse
    increasedUtilization increasedFloorAreaRatio : Bool) : Bool :=
  industrial && hasRight && planConformity && sameUse &&
    increasedUtilization && increasedFloorAreaRatio

theorem industrialLandPriceConditions (industrial hasRight planConformity
    increasedUtilization increasedFloorAreaRatio : Bool) :
    noAdditionalLandPrice industrial hasRight planConformity false
      increasedUtilization increasedFloorAreaRatio = false := by
  simp [noAdditionalLandPrice]

example : noAdditionalLandPrice true true true true true true = true := rfl
example : noAdditionalLandPrice true true true true true false = false := rfl

/- 原文
第三十五条　自治区人民政府应当安排促进民营经济发展专项资金，支持民营经济组织发展。设区的市、县级人民政府可以根据实际安排促进民营经济发展专项资金。
-/

/- 专项资金安排。自治区人民政府应当安排专项资金，设区的市和县级人民政府可以根据实际安排。 -/
inductive FundingGovernment where
  | autonomousRegion | cityWithDistricts | county

inductive FundingArrangement where
  | required | permittedAccordingToCircumstances
  deriving DecidableEq

def specialFundingArrangement : FundingGovernment → FundingArrangement
  | .autonomousRegion => .required
  | .cityWithDistricts | .county => .permittedAccordingToCircumstances

theorem fundingRuleByLevel :
    specialFundingArrangement .cityWithDistricts = specialFundingArrangement .county := rfl

example : specialFundingArrangement .autonomousRegion = .required := rfl
example : specialFundingArrangement .county ≠ .required := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区民营经济促进条例»
