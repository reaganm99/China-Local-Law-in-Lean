import Std

/- 《河北省渔业条例》
河北省人民代表大会常务委员会 · 索引公布日 2013-09-27，施行日 2013-09-27
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
-/

namespace LocalLaw.«河北省».«本级».«河北省渔业条例»

/- 原文
第十二条　按照水域综合利用规划在国家所有的水域、滩涂从事养殖生产的单位和个人，应当向水域、滩涂所在地县级以上人民政府渔业行政主管部门申领养殖证。
集体所有的或者全民所有由农业集体经济组织使用的水域、滩涂，可以由个人或者集体承包，从事养殖生产。
使用跨地区的水域从事养殖生产的单位和个人，应当向水域所在地县、市的共同上一级人民政府渔业行政主管部门申领养殖证。
-/

/- 养殖证申请机关。对符合水域综合利用规划、使用国家所有水域或滩涂的养殖申请，跨地区水域应向共同上一级渔业行政主管部门申领养殖证，其他应向所在地县级以上渔业行政主管部门申领 -/
inductive AquacultureApplicationOffice where
  | localCountyOrAbove | commonSuperior
  deriving DecidableEq

def plannedStateWaterApplicationOffice
    (inPlan stateOwned crossRegionWater : Bool) : Option AquacultureApplicationOffice :=
  if inPlan && stateOwned then
    some (if crossRegionWater then .commonSuperior else .localCountyOrAbove)
  else none

theorem cross_region_uses_common_superior (crossRegionWater : Bool) :
    plannedStateWaterApplicationOffice true true crossRegionWater = some .commonSuperior ↔
      crossRegionWater = true := by
  cases crossRegionWater <;> decide

example : plannedStateWaterApplicationOffice true true false = some .localCountyOrAbove := by decide
example : plannedStateWaterApplicationOffice true false false = none := by decide
example : plannedStateWaterApplicationOffice true true true = some .commonSuperior := by decide

/- 原文
第十四条　核发养殖证应当优先安排以下当地渔业生产者：
（一）主要依靠毗邻的养殖水域、滩涂维持基本生活的；
（二）因渔业生产结构调整从捕捞业转产从事养殖业的；
（三）因养殖规划调整需要另行安排养殖场所的。
-/

/- 养殖证核发优先安排。当地渔业生产者具有临近水域基本生活依赖、结构调整转产、规划调整另行安排场所三种事由之一时，应当优先安排 -/
def hasAquaculturePriority
    (localProducer dependsOnAdjacentWaters switchedFromFishing needsRelocation : Bool) : Bool :=
  localProducer && (dependsOnAdjacentWaters || switchedFromFishing || needsRelocation)

theorem relocation_qualifies_local_producer (dependsOnAdjacentWaters switchedFromFishing : Bool) :
    hasAquaculturePriority true dependsOnAdjacentWaters switchedFromFishing true = true := by
  simp [hasAquaculturePriority]

example : hasAquaculturePriority true false true false = true := by decide
example : hasAquaculturePriority true false false false = false := by decide
example : hasAquaculturePriority false true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省渔业条例»
