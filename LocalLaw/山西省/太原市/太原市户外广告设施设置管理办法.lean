import Std

/- 《太原市户外广告设施设置管理办法》
太原市人民代表大会常务委员会 · 施行日 2007-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
-/

namespace LocalLaw.«山西省».«太原市».«太原市户外广告设施设置管理办法»

/- 原文
第十五条　公开出让的户外广告设施阵地使用期限按照公开出让时确定的期限执行。
户外广告设施阵地使用期满后，设置人不继续使用的应当自行拆除。
-/

/- 阵地期满后的自行拆除。公开出让时确定使用期限。此处建模期满后设置人不继续使用时的自行拆除义务。 -/
def selfRemovalRequired (termExpired continuedUse : Bool) : Bool :=
  termExpired && !continuedUse

theorem removalAtExpiry (continuedUse : Bool) :
    selfRemovalRequired true continuedUse = !continuedUse := by
  simp [selfRemovalRequired]

example : selfRemovalRequired true false = true := by decide
example : selfRemovalRequired true true = false := by decide
example : selfRemovalRequired false false = false := by decide

/- 原文
第三十三条　户外广告设施阵地发生倒塌、坠落等，造成他人人身伤害或者财产损失的，设置人应当依法承担责任。
-/

/- 设施事件造成损害时的责任条件。设置人责任以设施倒塌、坠落等事件造成他人人身伤害或财产损失为条件。 -/
def liabilityTriggered (qualifyingFacilityIncident causedInjuryToAnother
    causedPropertyLossToAnother : Bool) : Bool :=
  qualifyingFacilityIncident && (causedInjuryToAnother || causedPropertyLossToAnother)

theorem propertyLossTriggersLiability (causedInjuryToAnother : Bool) :
    liabilityTriggered true causedInjuryToAnother true = true := by
  simp [liabilityTriggered]

example : liabilityTriggered true true false = true := by decide
example : liabilityTriggered true false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市户外广告设施设置管理办法»


/- 《太原市户外广告设施设置管理办法》
太原市人民代表大会常务委员会 · 施行日 2007-11-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
-/

namespace LocalLaw.«山西省».«太原市».«太原市户外广告设施设置管理办法».Extra5

/- 原文
第五条　第三条、第四条规定的建筑物、构筑物、场地及其空间、交通工具统称为阵地，依附阵地设置的户外广告设施统称为户外广告设施阵地，户外广告设施阵地分为经营性和非经营性。
-/

/- 全文。依附法定阵地设置的户外广告设施阵地分经营与非经营。 -/
def outdoorAdvertisingSite5 (statutoryBase attachedOutdoorAdvertising commercial noncommercial : Bool) : Bool := statutoryBase && attachedOutdoorAdvertising && (commercial || noncommercial)
theorem outdoorAdvertisingSite5Positive : outdoorAdvertisingSite5 true true false true = true := rfl
example : outdoorAdvertisingSite5 true true false true = true := rfl
example : outdoorAdvertisingSite5 true false false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市户外广告设施设置管理办法».Extra5
