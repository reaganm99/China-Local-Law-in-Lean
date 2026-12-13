import Std

/- 《南平市户外广告设施和招牌设置管理办法》
南平市人民代表大会常务委员会 · 索引公布日 2021-04-07，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
-/

namespace LocalLaw.«福建省».«南平市».«南平市户外广告设施和招牌设置管理办法»

/- 原文
第二十一条　因发生重大突发事件或者公共利益需要，商业户外广告设施设置人应当按照要求，及时在商业户外广告设施上发布相关的公益广告。
-/

/- 商业户外广告设施设置人的公益广告发布义务。发生重大突发事件或公共利益需要时，设置人应按要求及时发布相关公益广告 -/
def mustPublishPublicInterestAd (commercialSetter majorEmergency publicNeed : Bool) : Bool :=
  commercialSetter && (majorEmergency || publicNeed)

theorem emergencyTriggersCommercialPublication (majorEmergency : Bool) :
    mustPublishPublicInterestAd true majorEmergency false = majorEmergency := by
  cases majorEmergency <;> decide

example : mustPublishPublicInterestAd true false true = true := by decide
example : mustPublishPublicInterestAd false true false = false := by decide

/- 原文
第二十二条　新建、改建、扩建商业建筑需要设置户外广告设施和招牌的，鼓励将其设置方案纳入建设工程设计方案同步设计，与建筑同步施工。
-/

/- 商业建筑建设中的设施和招牌设置。新建、改建、扩建商业建筑需要设置户外广告设施和招牌时，鼓励同步设计和施工 -/
def encouragesJointDesignAndConstruction
    (commercial newBuild alteration expansion needsInstallation : Bool) : Bool :=
  commercial && (newBuild || alteration || expansion) && needsInstallation

theorem expansionEncouragementRequiresCommercialUse (commercial : Bool) :
    encouragesJointDesignAndConstruction commercial false false true true = commercial := by
  cases commercial <;> decide

example : encouragesJointDesignAndConstruction true false true false true = true := by decide
example : encouragesJointDesignAndConstruction true true false false false = false := by decide

end LocalLaw.«福建省».«南平市».«南平市户外广告设施和招牌设置管理办法»
