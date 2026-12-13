import Std

/- 《荆门市既有住宅加装电梯条例》
荆门市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市既有住宅加装电梯条例»

/- 原文
第七条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯意愿征询工作。
村民委员会、居民委员会、业主委员会等，协助业主征求所在住宅单元其他业主意见。
-/

/- 意愿征询的启动。一户申请即可启动所属住宅单元的意愿征询。 -/
def triggersUnitConsultation (householdApplied sameResidentialUnit : Bool) : Bool :=
  householdApplied && sameResidentialUnit

theorem triggersUnitConsultationRequiresSameResidentialUnit (householdApplied : Bool) :
    triggersUnitConsultation householdApplied false = false := by
  cases householdApplied <;> rfl

example : triggersUnitConsultation true true = true := by decide
example : triggersUnitConsultation true false = false := by decide

/- 原文
第二十九条　阻挠、破坏既有住宅加装电梯活动，构成违反治安管理行为的，由公安机关依法处理。
-/

/- 移由公安机关依法处理。阻挠或破坏活动且构成违反治安管理行为的，由公安机关依法处理。 -/
def triggersPoliceHandling (obstructsOrDamagesActivity constitutesPublicOrderViolation : Bool) : Bool :=
  obstructsOrDamagesActivity && constitutesPublicOrderViolation

theorem triggersPoliceHandlingRequiresConstitutesPublicOrderViolation (obstructsOrDamagesActivity : Bool) :
    triggersPoliceHandling obstructsOrDamagesActivity false = false := by
  cases obstructsOrDamagesActivity <;> rfl

example : triggersPoliceHandling true true = true := by decide
example : triggersPoliceHandling true false = false := by decide

end LocalLaw.«湖北省».«荆门市».«荆门市既有住宅加装电梯条例»
