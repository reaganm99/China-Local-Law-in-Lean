import Std

/- 《衢州市海绵城市建设管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2024-10-11，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市海绵城市建设管理条例»

/- 原文
第十四条　需要供应建设用地的建设项目，住房和城乡建设主管部门应当将海绵城市建设要求纳入该项目建设条件。
不涉及供应建设用地的建设项目或者改造项目，建设单位应当按照有关规定和海绵城市专项规划落实海绵城市建设要求。
-/

/- 海绵城市建设要求的落实主体。根据项目是否需要供应建设用地区分义务主体与落实方式 -/
inductive SpongeRequirementRoute where
  | constructionConditionsByHousingAuthority
  | implementationByDeveloperUnderRulesAndPlan
  deriving DecidableEq

def spongeRequirementRoute (needsConstructionLandSupply : Bool) : SpongeRequirementRoute :=
  if needsConstructionLandSupply then .constructionConditionsByHousingAuthority
  else .implementationByDeveloperUnderRulesAndPlan

theorem landSupplyDeterminesImplementation (needsSupply : Bool) :
    spongeRequirementRoute needsSupply = .constructionConditionsByHousingAuthority ↔
      needsSupply = true := by
  cases needsSupply <;> decide

example : spongeRequirementRoute true = .constructionConditionsByHousingAuthority := rfl
example : spongeRequirementRoute false = .implementationByDeveloperUnderRulesAndPlan := rfl
example : spongeRequirementRoute false ≠ .constructionConditionsByHousingAuthority := by decide

/- 原文
第十五条　海绵城市设施应当与建设项目主体工程同步规划、同步设计、同步施工、同步竣工验收、同步投入使用。
-/

/- 海绵城市设施与主体工程的同步要求。规划、设计、施工、竣工验收、投入使用五个环节均须同步 -/
def spongeFacilitySynchronized
    (planning design construction finalAcceptance entryIntoUse : Bool) : Bool :=
  planning && design && construction && finalAcceptance && entryIntoUse

theorem constructionDelayBreaksSynchronization
    (planning design finalAcceptance entryIntoUse : Bool) :
    spongeFacilitySynchronized planning design false finalAcceptance entryIntoUse = false := by
  simp [spongeFacilitySynchronized]

example : spongeFacilitySynchronized true true true true true = true := rfl
example : spongeFacilitySynchronized true true true false true = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市海绵城市建设管理条例»
