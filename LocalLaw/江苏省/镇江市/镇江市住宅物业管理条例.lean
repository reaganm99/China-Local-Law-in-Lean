import Std

/- 《镇江市住宅物业管理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-06-09
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市住宅物业管理条例»

/- 原文
第二条　本市行政区域内的住宅物业管理及其监督管理活动适用本条例。
本条例所称住宅物业管理（以下简称物业管理），是指住宅物业、住宅小区内的非住宅物业以及与住宅楼结构相连的非住宅物业的业主，通过选聘物业服务企业或者业主自行对物业服务区域内的建筑物、构筑物以及配套的设施设备和相关场地进行维修、养护、管理，维护环境卫生和相关秩序的活动。
-/

/- 条例中的物业管理活动定义。活动须由相应物业业主以选聘物业服务企业或自行管理的方式进行，并具备法定活动和目的。 -/
inductive PropertyType where
  | residential | nonResidentialInCommunity | structurallyConnected | other
  deriving DecidableEq

def propertyManagement (kind : PropertyType) (byOwners hiredProvider selfManaged
    managesPremises maintainsSanitationAndOrder : Bool) : Prop :=
  kind ≠ .other ∧ byOwners = true ∧ (hiredProvider = true ∨ selfManaged = true) ∧
    managesPremises = true ∧ maintainsSanitationAndOrder = true

theorem propertyManagementRequiresActivity (kind : PropertyType)
    (owners hired self order : Bool) :
    ¬ propertyManagement kind owners hired self false order := by
  intro h
  cases h.2.2.2.1

example : propertyManagement .structurallyConnected true false true true true := by
  unfold propertyManagement
  decide

example : ¬ propertyManagement .residential true true false false true :=
  propertyManagementRequiresActivity _ _ _ _ _

/- 原文
第七十八条　业主委员会成员未按照本条例的规定履行职责，所在地的街道办镇政府可以责令其限期履行；逾期不履行的，向业主或者业主大会通报。
-/

/- 业主委员会成员逾期不履职的通报。通报以存在未履职、所在地机关责令限期履行且逾期仍未履行为前提。 -/
def noticeToOwners (failedDuty orderedByLocalAuthority deadlinePassed stillFailed : Bool) : Bool :=
  failedDuty && orderedByLocalAuthority && deadlinePassed && stillFailed

theorem noNoticeBeforeDeadline (failed ordered stillFailed : Bool) :
    noticeToOwners failed ordered false stillFailed = false := by
  cases failed <;> cases ordered <;> cases stillFailed <;> decide

example : noticeToOwners true true true true = true := by decide
example : noticeToOwners true false true true = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市住宅物业管理条例»
