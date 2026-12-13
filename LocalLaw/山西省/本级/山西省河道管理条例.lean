import Std

/- 《山西省河道管理条例》
山西省人民代表大会常务委员会 · 索引公布日 2023-07-29，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
-/

namespace LocalLaw.«山西省».«本级».«山西省河道管理条例»

/- 原文
第十条　省管河道的护堤地宽度为堤防外坡脚线向外水平延伸十米至二十米，其他河道的护堤地宽度为堤防外坡脚线向外水平延伸五米至十米。
-/

/- 护堤地宽度。从堤防外坡脚线向外水平计量，省管河道为十至二十米，其他河道为五至十米 -/
def embankmentProtectionWidth (provinciallyManaged : Bool) (meters : Nat) : Prop :=
  if provinciallyManaged then 10 ≤ meters ∧ meters ≤ 20
  else 5 ≤ meters ∧ meters ≤ 10

theorem sharedEmbankmentProtectionWidth (meters : Nat)
    (provincial : embankmentProtectionWidth true meters)
    (other : embankmentProtectionWidth false meters) : meters = 10 :=
  Nat.le_antisymm other.2 provincial.1

example : embankmentProtectionWidth true 10 ∧ embankmentProtectionWidth false 10 := by
  unfold embankmentProtectionWidth
  decide

example : ¬ embankmentProtectionWidth false 11 := by
  unfold embankmentProtectionWidth
  decide

example : ¬ embankmentProtectionWidth true 9 := by
  unfold embankmentProtectionWidth
  decide

/- 原文
第十九条　在河道管理范围内进行下列活动，应当报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：
（一）采砂、取土、淘金、弃置砂石或者淤泥；
（二）爆破、钻探、挖筑鱼塘；
（三）在河道滩地存放物料、修建厂房或者其他建筑设施；
（四）在河道滩地开采地下资源以及进行考古发掘。
-/

/- 河道滩地存放物料的审批。在河道管理范围内的河道滩地存放物料须经水行政主管部门批准，涉及其他部门时由水行政主管部门会同有关部门批准 -/
inductive FloodplainStorageApproval where
  | outsideProvision
  | waterAuthority
  | jointlyWithOtherDepartments
  deriving DecidableEq

def floodplainStorageApproval
    (inManagedArea onFloodplain involvesOtherDepartments : Bool) : FloodplainStorageApproval :=
  if inManagedArea && onFloodplain then
    if involvesOtherDepartments then .jointlyWithOtherDepartments else .waterAuthority
  else .outsideProvision

theorem floodplainStorageRequiresJointApproval
    (inManagedArea onFloodplain involvesOtherDepartments : Bool)
    (inArea : inManagedArea = true) (isFloodplain : onFloodplain = true)
    (otherDepartments : involvesOtherDepartments = true) :
    floodplainStorageApproval inManagedArea onFloodplain involvesOtherDepartments =
      .jointlyWithOtherDepartments := by
  simp [floodplainStorageApproval, inArea, isFloodplain, otherDepartments]

example : floodplainStorageApproval true true false = .waterAuthority := rfl
example : floodplainStorageApproval true false true = .outsideProvision := rfl
example : floodplainStorageApproval false true true = .outsideProvision := rfl

end LocalLaw.«山西省».«本级».«山西省河道管理条例»
