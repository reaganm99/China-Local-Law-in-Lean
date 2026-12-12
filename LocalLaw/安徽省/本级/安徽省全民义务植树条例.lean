import Std

/- 《安徽省全民义务植树条例》
安徽省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161283dde477d5b
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dde477d5b
-/

namespace LocalLaw.«安徽省».«本级».«安徽省全民义务植树条例»

/- 原文
第十三条　在国有土地上义务栽植的树木、花草，归土地的使用单位所有；没有明确使用单位的，其所有权由县（市）人民政府确定。在集体土地上义务栽植的树木、花草，归集体所有者所有。如另有协议或者合同的，按协议或者合同确定。
林权确定后，由县级以上人民政府发给权属证书。
-/

/- 义务栽植物的所有权确定。另有协议或者合同的按约定确定；否则按土地性质及国有土地使用单位是否明确分流。 -/
inductive PlantingOwnershipBasis where
  | agreement | landUser | countyOrCityDecision | collectiveOwner
  deriving DecidableEq

def plantingOwnership (agreement stateOwned identifiedUser : Bool) : PlantingOwnershipBasis :=
  if agreement then .agreement
  else if stateOwned then
    if identifiedUser then .landUser else .countyOrCityDecision
  else .collectiveOwner

theorem agreementOverridesOwnershipDefaults (stateOwned identifiedUser : Bool) :
    plantingOwnership true stateOwned identifiedUser = .agreement := rfl

example : plantingOwnership false true false = .countyOrCityDecision := by decide
example : plantingOwnership false true true = .landUser := by decide
example : plantingOwnership false false false = .collectiveOwner := by decide
example : plantingOwnership true false false ≠ .collectiveOwner := by decide

/- 原文
第十八条　违反本条例，有下列行为之一的，由绿化委员会或者乡（镇）人民政府给予处理：
（一）符合本条例规定的在职职工和其他从事工商业的经营者、劳动者，无故不履行植树义务的，应进行批评教育，责令限期补植；
（二）单位无故未按规定完成义务植树任务的，责令限期完成，逾期不完成的，依法给予单位直接负责的主管人员和其他直接责任人员处分；
（三）违反本条例第十四条规定的，责令管护者补栽补种。
损伤义务植树树木、花草的，应当赔偿损失。
-/

/- 单位无故未完成义务植树任务的处理。单位无故未完成规定任务时责令限期完成；该期限届满仍未完成时依法处分单位直接负责的主管人员及其他直接责任人员。 -/
def completionOrderRequired (unjustifiedInitialFailure : Prop) : Prop :=
  unjustifiedInitialFailure

def responsibleStaffDisciplineRequired
    (unjustifiedInitialFailure failureAfterOrderedDeadline : Prop) : Prop :=
  completionOrderRequired unjustifiedInitialFailure ∧ failureAfterOrderedDeadline

theorem disciplineRequiresOrderAndOverdueFailure
    {initialFailure overdueFailure : Prop}
    (h : responsibleStaffDisciplineRequired initialFailure overdueFailure) :
    completionOrderRequired initialFailure ∧ overdueFailure := h

example : responsibleStaffDisciplineRequired True True := ⟨True.intro, True.intro⟩
example : ¬ responsibleStaffDisciplineRequired True False := fun h => h.2
example : ¬ responsibleStaffDisciplineRequired False True := fun h => h.1

end LocalLaw.«安徽省».«本级».«安徽省全民义务植树条例»
