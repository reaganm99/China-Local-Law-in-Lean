import Std

/- 《山西省机关运行保障条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
-/

namespace LocalLaw.«山西省».«本级».«山西省机关运行保障条例»

/- 原文
第六条　县级以上机关事务管理部门是机关运行保障工作的主管部门，负责本级机关运行保障的组织实施，指导下级机关运行保障工作。
省机关事务管理部门制定全省机关运行保障制度、标准和集中统一管理事项指导目录，对全省机关运行保障工作进行统筹指导和监督管理。
县级以上人民政府发展和改革、财政、自然资源、住房和城乡建设等部门根据职责分工，负责机关运行保障相关工作。
-/

/- 机关事务主管职责。县级以上机关事务管理部门组织实施本级机关运行保障并指导下级 -/
inductive GovernmentTier where
  | township | county | prefecture | province
  deriving DecidableEq

inductive SupportRole where
  | implement | guide
  deriving DecidableEq

inductive SupportLevel where
  | same | lower | other
  deriving DecidableEq

def hasSupportRole (tier : GovernmentTier) (agencyAffairs : Bool)
    (role : SupportRole) (level : SupportLevel) : Bool :=
  tier != .township && agencyAffairs &&
    ((role == .implement && level == .same) || (role == .guide && level == .lower))

theorem county_and_province_support_roles :
    hasSupportRole .county true .implement .same = true ∧
    hasSupportRole .province true .guide .lower = true := by decide

example : hasSupportRole .prefecture true .guide .lower = true := by decide
example : hasSupportRole .township true .implement .same = false := by decide
example : hasSupportRole .county false .implement .same = false := by decide

/- 原文
第二十一条　机关公务用车实行统一制度规范，分级分类管理。县级以上机关事务管理部门对本级机关公务用车的编制、配备、更新、使用、处置等实行集中统一管理，推动公务出行本级统一服务保障和异地联动服务保障。
-/

/- 公务用车集中管理。县级以上机关事务管理部门集中统一管理本级机关公务用车的编制、配备、更新、使用和处置 -/
inductive VehicleMatter where
  | quota | allocation | replacement | use | disposal | other

def centrallyManagedVehicleMatter (tier : GovernmentTier) (agencyAffairs
    sameLevel officialVehicle : Bool) (matter : VehicleMatter) : Bool :=
  let listed := match matter with
    | .quota | .allocation | .replacement | .use | .disposal => true
    | .other => false
  tier != .township && agencyAffairs && sameLevel && officialVehicle && listed

theorem same_level_official_vehicle_management (tier : GovernmentTier)
    (eligible : tier ≠ .township) :
    centrallyManagedVehicleMatter tier true true true .replacement = true ∧
    centrallyManagedVehicleMatter tier true true true .disposal = true := by
  cases tier <;> first | exact (eligible rfl).elim | decide

example : centrallyManagedVehicleMatter .county true true true .allocation = true := by decide
example : centrallyManagedVehicleMatter .province true false true .use = false := by decide

end LocalLaw.«山西省».«本级».«山西省机关运行保障条例»
