import Std

/- 《廊坊市餐厨废弃物管理条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2024-04-09，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市餐厨废弃物管理条例»

/- 原文
第三条　本条例所称餐厨废弃物，是指除居民日常生活以外的食品加工、餐饮服务、集体供餐等活动中产生的食物残余、过期食品和废弃食用油脂等废弃物。
废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物。
-/

/- 来源排除与废弃油脂。居民日常生活来源排除，油水混合物列入废弃食用油脂 -/
def discardedCookingOil (inedibleAnimalOrPlantOil oilWaterMixture : Bool) : Bool :=
  inedibleAnimalOrPlantOil || oilWaterMixture

def kitchenWaste (residentDailyLife coveredActivity foodResidue expiredFood discardedOil : Bool) : Bool :=
  !residentDailyLife && coveredActivity && (foodResidue || expiredFood || discardedOil)

theorem residentOilWaterExcluded (activity oil : Bool) :
    kitchenWaste true activity false false (discardedCookingOil oil true) = false := by
  rfl

example : kitchenWaste false true false false (discardedCookingOil false true) = true := by decide
example : kitchenWaste true true false false (discardedCookingOil false true) = false := by decide

/- 原文
第二十条　市、县（市、区）人民政府相关管理部门及其工作人员违反本条例规定，在餐厨废弃物管理工作中滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。
-/

/- 行政纠正与责任处分。部门及工作人员的三类违规行为触发责令改正，对负有责任人员另有处分 -/
def managementCorrection (withinManagement abuse neglect favoritism : Bool) : Bool :=
  withinManagement && (abuse || neglect || favoritism)

def managementDiscipline (withinManagement abuse neglect favoritism responsible : Bool) : Bool :=
  managementCorrection withinManagement abuse neglect favoritism && responsible

theorem correctionWithoutIndividualResponsibility (abuse neglect favoritism : Bool)
    (h : (abuse || neglect || favoritism) = true) :
    managementCorrection true abuse neglect favoritism = true ∧
    managementDiscipline true abuse neglect favoritism false = false := by
  simp [managementCorrection, managementDiscipline, h]

example : managementDiscipline true false true false true = true := by decide
example : managementDiscipline true false true false false = false := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市餐厨废弃物管理条例»
