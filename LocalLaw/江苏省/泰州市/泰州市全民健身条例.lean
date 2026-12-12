import Std

/- 《泰州市全民健身条例》
泰州市人民代表大会常务委员会 · 索引公布日 2022-12-02，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市全民健身条例»

/- 原文
第十条　市、县级市（区）人民政府应当对在全民健身事业中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
-/

/- 表彰奖励的对象与依据。记录组织或个人是否在全民健身事业中作出突出贡献，以及表彰奖励是否按国家规定给予 -/
inductive Contributor where
  | organization | individual | other

def fitnessRecognitionUnderArt10
    (contributor : Contributor) (outstandingFitnessContribution followsNationalRules : Bool) : Bool :=
  match contributor with
  | .organization | .individual => outstandingFitnessContribution && followsNationalRules
  | .other => false

theorem fitnessRecognitionFollowsNationalRules (contributor : Contributor)
    (outstanding : Bool) :
    fitnessRecognitionUnderArt10 contributor outstanding false = false := by
  cases contributor <;> cases outstanding <;> rfl

example : fitnessRecognitionUnderArt10 .organization true true = true := by decide
example : fitnessRecognitionUnderArt10 .individual false true = false := by decide
example : fitnessRecognitionUnderArt10 .individual true false = false := by decide

/- 原文
第三十条　幼儿园应当为学前儿童提供适宜的室内外活动场地和体育设施、器材，开展符合学前儿童特点的体育活动，每年至少举办一次亲子运动会。
-/

/- 幼儿园体育活动和亲子运动会。核对适宜的室内外场地及体育设施器材、适龄体育活动和年度亲子运动会次数 -/
def kindergartenFitnessUnderArt30
    (suitableIndoorOutdoorVenues suitableFacilitiesAndEquipment ageAppropriateActivities : Bool)
    (annualFamilySportsMeets : Nat) : Bool :=
  suitableIndoorOutdoorVenues && suitableFacilitiesAndEquipment && ageAppropriateActivities &&
    decide (1 ≤ annualFamilySportsMeets)

theorem kindergartenRequiresAnnualFamilySportsMeet :
    kindergartenFitnessUnderArt30 true true true 0 = false := by decide

example : kindergartenFitnessUnderArt30 true true true 1 = true := by decide
example : kindergartenFitnessUnderArt30 false true true 2 = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市全民健身条例»
