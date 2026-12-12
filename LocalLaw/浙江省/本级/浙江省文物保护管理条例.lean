import Std

/- 《浙江省文物保护管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
-/

namespace LocalLaw.«浙江省».«本级».«浙江省文物保护管理条例»

/- 原文
第二十五条　非国有不可移动文物由所有人负责修缮、保养并承担相关费用。
非国有不可移动文物有损毁危险，所有人难以承担修缮义务的，可以向县级以上人民政府申请修缮资助，县级以上人民政府应当予以资助；所有人有能力承担修缮资金而拒不履行修缮义务的，所在地人民政府应当组织抢救修缮，所需费用由所有人承担。
非国有不可移动文物所有人转让非国有不可移动文物的，所在地人民政府可以优先购买，购买条件由双方协商确定。
-/

/- 非国有不可移动文物的危险修缮。有损毁危险且所有人难以承担修缮义务时，可以申请资助。能够承担修缮资金但拒不修缮时，由所在地政府组织抢救修缮，费用由所有人负担。 -/
def repairAidMayBeRequested (damageRisk ownerStruggles : Bool) : Bool :=
  damageRisk && ownerStruggles

def rescueRepairAtOwnersCost (damageRisk ownerCanFund ownerRefuses : Bool) : Bool :=
  damageRisk && ownerCanFund && ownerRefuses

theorem refusalTriggersRescue (refuses : Bool) :
    rescueRepairAtOwnersCost true true refuses = refuses := by
  cases refuses <;> rfl

example : repairAidMayBeRequested true true = true := rfl
example : repairAidMayBeRequested false true = false := rfl
example : rescueRepairAtOwnersCost true true true = true := rfl
example : rescueRepairAtOwnersCost true false true = false := rfl

/- 原文
第四十五条　国有文物保护单位在保证文物安全的前提下，可以向公众开放，其事业性收入用于文物保护事业。
对具有重要价值的国有文物保护单位实行旅游者、利用者容量控制制度。
-/

/- 国有文物保护单位的开放及容量管理。在保证文物安全时可以向公众开放国有文物保护单位，其事业性收入用于文物保护事业。具有重要价值的国有文物保护单位实行容量控制。 -/
def publicOpeningPermitted (stateOwned safetyEnsured : Bool) : Bool :=
  stateOwned && safetyEnsured

def visitorCapacityControlRequired (stateOwned significantValue : Bool) : Bool :=
  stateOwned && significantValue

theorem capacityControlWithUnsafeOpening (significantValue : Bool)
    (h : significantValue = true) :
    visitorCapacityControlRequired true significantValue = true ∧
    publicOpeningPermitted true false = false := by
  subst significantValue
  exact ⟨rfl, rfl⟩

example : publicOpeningPermitted true true = true := rfl
example : publicOpeningPermitted true false = false := rfl
example : visitorCapacityControlRequired true true = true := rfl
example : visitorCapacityControlRequired true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省文物保护管理条例»
