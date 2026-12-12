import Std

/- 《徐州市农村公路保护条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-01-31，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市农村公路保护条例»

/- 原文
第十四条　县（市）、铜山区、贾汪区人民政府应当合理设置卸（驳）载点。
对超载、违法超限运输的车辆，公安机关交通管理部门、交通运输主管部门应当责令承运人自行卸（驳）载超载、超限物品；拒不卸（驳）载的，可以组织代为卸（驳）载，所需费用由承运人承担。
-/

/- 农村公路超载或违法超限运输的代为卸载条件。对超载或违法超限运输车辆应责令承运人自行卸载或驳载，承运人拒绝依法责令的自行卸载或驳载时可组织代为实施，费用由承运人承担。 -/
def SubstituteUnloadingPermitted
    (overloaded unlawfullyOverLimit refusedOrderedUnloading : Bool) : Prop :=
  (overloaded = true ∨ unlawfullyOverLimit = true) ∧ refusedOrderedUnloading = true

theorem refusalAllowsSubstituteUnloadingForTransportViolation
    (overloaded unlawfullyOverLimit refusedOrderedUnloading : Bool)
    (refused : refusedOrderedUnloading = true) :
    SubstituteUnloadingPermitted overloaded unlawfullyOverLimit refusedOrderedUnloading ↔
      overloaded = true ∨ unlawfullyOverLimit = true := by
  simp [SubstituteUnloadingPermitted, refused]

example : SubstituteUnloadingPermitted false true true := by
  unfold SubstituteUnloadingPermitted
  decide

example : ¬ SubstituteUnloadingPermitted true false false := by
  unfold SubstituteUnloadingPermitted
  decide

/- 原文
第二十三条　违反本条例规定，有下列行为之一的，各级人民政府及其交通运输主管部门应当按照管理权限对责任单位予以通报批评，责令限期整改；情节严重的，对其直接负责的主管人员和其他直接责任人员依法给予处分：
（一）未按照规定及时筹集农村公路管理、养护自筹资金的；
（二）截留、挪用、挤占农村公路管理、养护资金的；
（三）未按照规范要求进行管理、养护，造成农村公路严重损坏，影响安全通行，造成恶劣影响的。
-/

/- 通报批评和限期整改所列的管理养护行为。未按规定及时筹集自筹资金或截留、挪用、挤占养护管理资金可触发该款。未按规范管理或养护的路径须同时造成农村公路严重损坏、影响安全通行并造成恶劣影响。 -/
def RuralRoadRectificationRequired
    (lateFunding improperFundHandling noncompliantMaintenance
      severeDamage impairedSafePassage adverseImpact : Bool) : Prop :=
  lateFunding = true ∨ improperFundHandling = true ∨
    (noncompliantMaintenance = true ∧ severeDamage = true ∧
      impairedSafePassage = true ∧ adverseImpact = true)

theorem maintenanceViolationRequiresAllListedConsequences
    (noncompliantMaintenance severeDamage impairedSafePassage adverseImpact : Bool) :
    RuralRoadRectificationRequired false false noncompliantMaintenance
        severeDamage impairedSafePassage adverseImpact ↔
      noncompliantMaintenance = true ∧ severeDamage = true ∧
        impairedSafePassage = true ∧ adverseImpact = true := by
  simp [RuralRoadRectificationRequired]

example : RuralRoadRectificationRequired false false true true true true := by
  unfold RuralRoadRectificationRequired
  decide

example : ¬ RuralRoadRectificationRequired false false true true true false := by
  unfold RuralRoadRectificationRequired
  decide

example : RuralRoadRectificationRequired false true false false false false := by
  unfold RuralRoadRectificationRequired
  decide

end LocalLaw.«江苏省».«徐州市».«徐州市农村公路保护条例»
