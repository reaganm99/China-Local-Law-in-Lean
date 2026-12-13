import Std

/- 《玉林市北流河流域生态环境保护条例》
玉林市人民代表大会常务委员会 · 索引公布日 2023-08-09，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市北流河流域生态环境保护条例»

/- 原文
第三条　北流河流域生态环境保护坚持生态优先、科学规划、防治结合、公众参与、合理利用的原则。
-/

/- 北流河流域生态环境保护的原则。以条文列出的五项原则共同纳入治理安排作为判断条件。 -/
def beiliuPrinciples (ecologyPriority scientificPlanning combinedPreventionAndControl publicParticipation reasonableUse : Bool) : Bool :=
  ecologyPriority && scientificPlanning && combinedPreventionAndControl && publicParticipation && reasonableUse

theorem beiliuPrinciplesRequiresParticipation (ecologyPriority scientificPlanning combinedPreventionAndControl reasonableUse : Bool) :
    beiliuPrinciples ecologyPriority scientificPlanning combinedPreventionAndControl false reasonableUse = false := by
  simp [beiliuPrinciples]

example : beiliuPrinciples true true true true true = true := by decide
example : beiliuPrinciples true true true false true = false := by decide

/- 原文
第十三条　禁止在北流河流域河道管理范围内弃置或者倾倒渣土、煤灰、垃圾和其他废弃物，禁止侵占河道、围垦河库以及法律、法规禁止的其他活动。
-/

/- 北流河流域河道管理范围内的禁止活动。范围内禁止弃置、倾倒废弃物、侵占河道、围垦河库及法律法规禁止的其他活动。 -/
inductive RiverAct where
  | discardWaste | dumpWaste | occupyChannel | reclaimRiverOrReservoir | otherwiseProhibited | other

def riverActProhibited (withinManagedArea : Bool) (act : RiverAct) : Bool :=
  withinManagedArea && (match act with | .other => false | _ => true)

theorem riverOccupationProhibited : riverActProhibited true .occupyChannel = true := by rfl

example : riverActProhibited true .dumpWaste = true := by decide
example : riverActProhibited false .dumpWaste = false := by decide

/- 原文
第十六条　在北流河干流岸线外侧五百米范围内，一级、二级支流岸线外侧二百米范围内，禁止新建下列设施、项目：
（一）剧毒物质、危险化学品的贮存、输送设施；固体废物转运、集中处置等设施、项目；
（二）造纸、制革、印染、染料、含磷洗涤用品、炼焦、炼硫、炼砷、炼汞、炼铅锌、炼油、电镀、酿造、农药、石棉、水泥、玻璃、钢铁、火电等生产项目；
（三）其他严重污染生态环境的设施、项目。
在现有工业园区内新建符合产业规划和环境控制要求的前款规定的生产项目除外。
改建、扩建本条例实施前已合法建成、符合国家产业政策的第一款规定的设施、项目的，不得增加排污量。
-/

/- 岸线距离范围内的项目限制与已建项目的排污约束。按岸线级别适用五百米或二百米限制。现有工业园区内符合两项要求的生产项目适用例外。符合规定的既有项目改建或扩建不得增加排污量。 -/
inductive Shoreline where
  | mainRiver | firstOrSecondTributary | other

def withinRestrictedDistance (shore : Shoreline) (outsideDistance : Nat) : Bool :=
  match shore with
  | .mainRiver => decide (outsideDistance ≤ 500)
  | .firstOrSecondTributary => decide (outsideDistance ≤ 200)
  | .other => false

inductive RestrictedProject where
  | listedFacilityOrOtherSeverePolluter | listedProduction | other

def newProjectProhibited (shore : Shoreline) (outsideDistance : Nat)
    (project : RestrictedProject) (existingIndustrialPark meetsIndustryPlan meetsEnvironmentalControls : Bool) : Bool :=
  withinRestrictedDistance shore outsideDistance &&
    (match project with
     | .listedFacilityOrOtherSeverePolluter => true
     | .listedProduction => !(existingIndustrialPark && meetsIndustryPlan && meetsEnvironmentalControls)
     | .other => false)

def existingProjectIncreaseProhibited
    (listedProject lawfullyBuiltBeforeEffective compliantWithNationalIndustryPolicy rebuildingOrExpanding : Bool)
    (oldDischarge newDischarge : Nat) : Bool :=
  listedProject && lawfullyBuiltBeforeEffective && compliantWithNationalIndustryPolicy &&
    rebuildingOrExpanding && decide (oldDischarge < newDischarge)

theorem eligibleParkProductionExempt :
    newProjectProhibited .firstOrSecondTributary 200 .listedProduction true true true = false := by decide

example : newProjectProhibited .mainRiver 500 .listedProduction true false true = true := by decide
example : newProjectProhibited .mainRiver 501 .listedProduction false false false = false := by decide
example : existingProjectIncreaseProhibited true true true true 5 6 = true := by decide
example : existingProjectIncreaseProhibited true true true true 5 5 = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市北流河流域生态环境保护条例»
