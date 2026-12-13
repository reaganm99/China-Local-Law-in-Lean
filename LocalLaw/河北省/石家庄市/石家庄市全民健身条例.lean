import Std

/- 《石家庄市全民健身条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2022-04-03，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市全民健身条例»

/- 原文
第十四条　开发建设单位出资建设的城市居住社区非经营性公共体育设施，经验收合格后，按照有关规定和合同约定移交市、县（市、区）人民政府或其指定的管理部门。
-/

/- 城市居住社区公共体育设施移交条件。开发建设单位出资建设的城市居住社区非经营性公共体育设施经验收合格后，按有关规定和合同约定移交 -/
def handoverDutyTriggered (developerFunded urbanCommunity publicFacility commercial accepted : Bool) : Bool :=
  developerFunded && urbanCommunity && publicFacility && !commercial && accepted

theorem handoverRequiresAcceptance (developerFunded urbanCommunity publicFacility commercial : Bool) :
    handoverDutyTriggered developerFunded urbanCommunity publicFacility commercial false = false := by
  simp [handoverDutyTriggered]

example : handoverDutyTriggered true true true false true = true := by decide
example : handoverDutyTriggered true true true true true = false := by decide

/- 原文
第三十六条　市、县（市、区）人民政府对免费或者低收费向公众开放的公共体育设施、学校体育设施和社会体育设施，可以通过政府购买服务、补贴等形式给予支持。全民健身场所的水、电、气、热价格不得高于一般工业标准，属于特种行业取用水的除外。
-/

/- 全民健身场所水电气热价格上限。价格不得高于一般工业标准，特种行业取用水除外 -/
inductive FitnessUtility where
  | water | electricity | gas | heat
  deriving DecidableEq

def fitnessUtilityPriceAllowed (utility : FitnessUtility) (specialWaterUse : Bool)
    (price industrialStandard : Nat) : Bool :=
  (decide (utility = .water) && specialWaterUse) || decide (price ≤ industrialStandard)

theorem electricityRemainsCapped (specialWaterUse : Bool) (price industrialStandard : Nat) :
    fitnessUtilityPriceAllowed .electricity specialWaterUse price industrialStandard =
      decide (price ≤ industrialStandard) := by
  simp [fitnessUtilityPriceAllowed]

example : fitnessUtilityPriceAllowed .water true 11 10 = true := by decide
example : fitnessUtilityPriceAllowed .water false 11 10 = false := by decide
example : fitnessUtilityPriceAllowed .heat true 10 10 = true := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市全民健身条例»
