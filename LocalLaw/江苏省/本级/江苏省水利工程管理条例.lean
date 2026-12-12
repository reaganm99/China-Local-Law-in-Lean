import Std

/- 《江苏省水利工程管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水利工程管理条例»

/- 原文
第七条　水利工程管理范围内属于国家所有的土地，由水利工程管理单位进行管理和使用。其中，已经县级以上地方人民政府批准，由其他单位或个人使用的，可继续由原单位或个人使用。属于集体所有的土地，其所有权和使用权不变。但以上所有从事生产经营的单位和个人，必须服从水利工程管理单位的安全监督，不得进行损害水利工程和设施的任何活动。
-/

/- 水利工程管理范围内国有土地的原使用人。其他单位或个人已经县级以上地方人民政府批准使用的，可以继续使用。 -/
def mayContinueUse (stateOwned inScope priorApproval countyOrAbove : Bool) : Bool :=
  stateOwned && inScope && priorApproval && countyOrAbove

theorem approvedUseMayContinue : mayContinueUse true true true true = true := by decide

example : mayContinueUse true true true false = false := by decide
example : mayContinueUse true true false true = false := by decide

/- 原文
第十五条　确因生产、工作需要，必须在水利工程管理范围内兴建工程设施和建筑物的，建设项目的工程建设方案应当经县级以上水利部门审查同意，工程设施和建筑物的位置和界限应当经县级以上水利部门审查批准。
在水利工程管理范围内，改变工程设施及建筑物的使用用途以及工程位置、布局、结构，应事先征得水利部门同意。
-/

/- 确因生产、工作需要在水利工程管理范围内新建设施和建筑物。建设方案须经县级以上水利部门审查同意，位置和界限须经该层级部门审查批准。 -/
def newWorksReviewSatisfied (planAgreed locationAndBoundaryApproved : Bool) : Bool :=
  planAgreed && locationAndBoundaryApproved

theorem newWorksRequireBothReviews (plan locationAndBoundary : Bool) :
    newWorksReviewSatisfied plan locationAndBoundary = true ↔
      plan = true ∧ locationAndBoundary = true := by
  cases plan <;> cases locationAndBoundary <;> decide

example : newWorksReviewSatisfied true true = true := by decide
example : newWorksReviewSatisfied true false = false := by decide

/- 原文
第三十二条　对违反本条例规定，造成国家、集体、个人经济损失的，受害人可以请求县级以上水利部门调解处理，也可以直接向人民法院提起民事诉讼。
-/

/- 违反条例并造成经济损失时的民事救济。受害人可以请求县级以上水利部门调解，也可以直接提起民事诉讼。 -/
inductive CivilRoute where
  | countyWaterMediation
  | directCivilSuit
  | townshipWaterMediation

def civilRouteAvailable (violation economicLoss : Bool) (route : CivilRoute) : Bool :=
  violation && economicLoss && (match route with
    | .countyWaterMediation | .directCivilSuit => true
    | .townshipWaterMediation => false)

theorem victimMayChooseEitherRoute :
    civilRouteAvailable true true .countyWaterMediation = true ∧
      civilRouteAvailable true true .directCivilSuit = true := by decide

example : civilRouteAvailable true true .directCivilSuit = true := by decide
example : civilRouteAvailable true false .directCivilSuit = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省水利工程管理条例»
