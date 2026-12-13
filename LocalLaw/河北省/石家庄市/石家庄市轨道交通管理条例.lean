import Std

/- 《石家庄市轨道交通管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-11-29，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市轨道交通管理条例»

/- 原文
第十五条　轨道交通沿线及设施周边用地已经出让或者划拨的，建设项目因与轨道交通的出入口、地下空间、通风亭、冷却塔等设施整体设计造成建筑面积增加，可以不计入土地出让合同约定或者规划条件规定的容积率计算范围。
-/

/- 沿线及设施周边用地的新增面积。已出让或者划拨的用地因设施整体设计增加建筑面积时，可以排除该新增面积 -/
def mayExcludeAddedArea (granted allocated integratedDesignIncrease : Bool) : Bool :=
  (granted || allocated) && integratedDesignIncrease

theorem allocated_site_requires_integrated_design_increase (granted increase : Bool) :
    mayExcludeAddedArea granted true increase = increase := by
  simp [mayExcludeAddedArea]

example : mayExcludeAddedArea false true true = true := by decide
example : mayExcludeAddedArea true false false = false := by decide

/- 原文
第二十二条　轨道交通建设需要迁移市政基础设施的，产权单位应当配合，所需费用由轨道交通经营单位承担，另有约定的除外。因产权单位或者规划要求提高现行标准或者增加相关管线容量、数量的，增加的费用由产权单位承担。
与轨道交通相配套的市政工程，应当列入市城建计划，与轨道交通设施同步设计、同步建设。
-/

/- 第一款所涉基础设施迁移费用。迁移费用的经营单位承担默认规则受另有约定限制，提高标准或增加容量、数量的新增费用由产权单位承担 -/
def operatorBearsMigrationCost (relocation separateAgreement : Bool) : Bool :=
  relocation && !separateAgreement

def ownerBearsIncrementalCost
    (relocation ownerRequests planningRequires qualifyingUpgrade : Bool) : Bool :=
  relocation && (ownerRequests || planningRequires) && qualifyingUpgrade

theorem qualifying_upgrade_preserves_default_migration_cost
    (ownerRequests planningRequires : Bool)
    (h : (ownerRequests || planningRequires) = true) :
    operatorBearsMigrationCost true false = true ∧
      ownerBearsIncrementalCost true ownerRequests planningRequires true = true := by
  simp [operatorBearsMigrationCost, ownerBearsIncrementalCost, h]

example : ownerBearsIncrementalCost true false true true = true := by decide
example : operatorBearsMigrationCost true true = false := by decide
example : ownerBearsIncrementalCost true false false true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市轨道交通管理条例»
