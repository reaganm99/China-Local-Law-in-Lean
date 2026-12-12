import Std

/- 《连云港市乡村清洁条例》
连云港市人民代表大会常务委员会 · 索引公布日 2019-12-10，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市乡村清洁条例»

/- 原文
第十六条　实行生活垃圾分类管理的区域，单位和个人应当按照分类管理的规定将生活垃圾投放在相应的垃圾收集设施内，不得乱倒、乱放。
废弃含汞荧光灯、铅酸蓄电池、含汞温度计、电子类产品等有毒有害垃圾应当单独收集，运送至相关废物处理中心或者按有关规定处理。
-/

/- 有毒有害垃圾的收集处理。要求单独收集，再运送至相关废物处理中心或者按有关规定处理 -/
def hazardousWasteRequirementsMet
    (separatelyCollected deliveredToCenter otherwiseHandledAsPrescribed : Bool) : Bool :=
  separatelyCollected && (deliveredToCenter || otherwiseHandledAsPrescribed)

theorem deliveryWithoutSeparateCollectionFails :
    hazardousWasteRequirementsMet false true false = false := by decide

example : hazardousWasteRequirementsMet true true false = true := by decide
example : hazardousWasteRequirementsMet true false true = true := by decide
example : hazardousWasteRequirementsMet true false false = false := by decide

/- 原文
第二十九条　涉农街道、开发园区的乡村清洁活动，参照本条例执行。
-/

/- 涉农街道或开发园区内的乡村清洁活动。活动属于乡村清洁且位于涉农街道或开发园区的，参照本条例执行 -/
def appliesByReference (ruralCleaning agriculturalSubdistrict developmentPark : Bool) : Bool :=
  ruralCleaning && (agriculturalSubdistrict || developmentPark)

theorem parkActivityMustBeRuralCleaning (agriculturalSubdistrict : Bool) :
    appliesByReference false agriculturalSubdistrict true = false := rfl

example : appliesByReference true false true = true := by decide
example : appliesByReference true true false = true := by decide
example : appliesByReference true false false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市乡村清洁条例»
