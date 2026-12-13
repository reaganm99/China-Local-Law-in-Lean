import Std

/- 《晋中市餐厨废弃物管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市餐厨废弃物管理条例»

/- 原文
第三条　本条例所称餐厨废弃物，是指除居民家庭生活以外从事餐饮服务、单位供餐、食品生产加工等活动中产生的食物残余、食品废料和废弃食用油脂等。
餐厨废弃物产生单位是指在生产、经营过程中产生餐厨废弃物的单位和个体经营户。
-/

/- 第一款餐厨废弃物分类。食物残余、食品废料、废弃食用油脂等须产生于居民家庭生活以外的餐饮服务、单位供餐、食品生产加工等活动 -/
def isKitchenWaste (householdLife coveredActivity coveredResidue : Bool) : Bool :=
  !householdLife && coveredActivity && coveredResidue

theorem householdExcluded (coveredActivity coveredResidue : Bool) :
    isKitchenWaste true coveredActivity coveredResidue = false := rfl

example : isKitchenWaste false true true = true := by decide
example : isKitchenWaste true true true = false := by decide
example : isKitchenWaste false false true = false := by decide

/- 原文
第十七条　市、县（市、区）人民政府可以根据餐厨废弃物管理实际需要，定期组织市容环境卫生管理、食品药品监管、工商、质监、公安、环境保护、卫生、畜牧等部门开展联合执法。
-/

/- 按实际管理需要组织定期联合执法。符合餐厨废弃物管理实际需要时，市或县级人民政府可以定期组织相关部门联合执法 -/
inductive OrganizingGovernment where
  | city | countyLevel | other
  deriving DecidableEq

def mayOrganizePeriodicJointEnforcement
    (government : OrganizingGovernment) (managementNeed : Bool) : Bool :=
  (decide (government = .city) || decide (government = .countyLevel)) && managementNeed

theorem bothLocalLevelsMayCoordinate :
    mayOrganizePeriodicJointEnforcement .city true = true ∧
    mayOrganizePeriodicJointEnforcement .countyLevel true = true := by decide

example : mayOrganizePeriodicJointEnforcement .countyLevel true = true := by decide
example : mayOrganizePeriodicJointEnforcement .city false = false := by decide
example : mayOrganizePeriodicJointEnforcement .other true = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市餐厨废弃物管理条例»


/- 《晋中市餐厨废弃物管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市餐厨废弃物管理条例».Extra30

/- 原文
第三十条　废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物，包括煎炸过食品不能再食用的油脂、餐厨废弃物中的油脂和油水混合物以及经油水分离器、隔油池等分离处理后产生的油脂等。
-/

/- 全文。废弃食用油脂包括已不可食用的动植物油脂和各类油水混合物。 -/
def discardedCookingFat30 (inedible animalFat plantFat oilWaterMixture : Bool) : Bool := inedible && (animalFat || plantFat || oilWaterMixture)
theorem discardedCookingFat30Positive : discardedCookingFat30 true false false true = true := rfl
example : discardedCookingFat30 true false false true = true := rfl
example : discardedCookingFat30 false true false false = false := rfl

end LocalLaw.«山西省».«晋中市».«晋中市餐厨废弃物管理条例».Extra30
