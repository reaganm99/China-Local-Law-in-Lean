import Std

/- 《南京市旅游条例》
南京市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
-/

namespace LocalLaw.«江苏省».«南京市».«南京市旅游条例»

/- 原文
第十三条　市、区旅游行政主管部门应当会同有关部门，根据全域旅游发展规划和旅游专项规划，制定旅游形象宣传计划，建立旅游宣传网络，加强对城市形象和旅游产品的宣传推广。
-/

/- 市、区旅游形象宣传工作。市、区旅游行政主管部门会同有关部门，以全域旅游发展规划和旅游专项规划为依据制定宣传计划，建立宣传网络，并加强城市形象与旅游产品宣传。 -/
def tourismPromotionMeetsRequirements
    (otherDepartments wholeAreaPlan specialTourismPlan publicityPlan
      publicityNetwork promotesCity promotesProducts : Bool) : Bool :=
  otherDepartments && wholeAreaPlan && specialTourismPlan && publicityPlan &&
    publicityNetwork && promotesCity && promotesProducts

theorem promotionWithoutSpecialPlanFails
    (otherDepartments publicityPlan publicityNetwork promotesCity promotesProducts : Bool) :
    tourismPromotionMeetsRequirements otherDepartments true false publicityPlan
      publicityNetwork promotesCity promotesProducts = false := by
  simp [tourismPromotionMeetsRequirements]

example : tourismPromotionMeetsRequirements true true true true true true true = true := by decide
example : tourismPromotionMeetsRequirements true true true true true true false = false := by decide
example : tourismPromotionMeetsRequirements false true true true true true true = false := by decide

/- 原文
第四十六条　加强乡村旅游区域公共厕所、垃圾收集和集中处置等环境卫生基础设施建设、改造和管理。推行生活、餐厨垃圾分类处理。
乡村旅游区域的生活和餐饮污水应当经处理后达标排放，逐步推进所有污水纳入村级生活污水处理设施集中处理。
-/

/- 乡村旅游区域的生活污水与餐饮污水排放。生活和餐饮污水均应经处理后达标排放。这里只建模达标排放要求。 -/
def ruralTourismDischargeAllowed
    (domesticOrCatering treated meetsDischargeStandard : Bool) : Bool :=
  !domesticOrCatering || (treated && meetsDischargeStandard)

theorem treatedButNoncompliantDischargeFails :
    ruralTourismDischargeAllowed true true false = false := by decide

example : ruralTourismDischargeAllowed true true true = true := by decide
example : ruralTourismDischargeAllowed true false true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市旅游条例»
