import Std

/- 《双鸭山市住宅物业管理条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2021-06-25，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市住宅物业管理条例»

/- 原文
第十九条　有下列情形之一的，街道办事处或者乡镇人民政府负责组建物业管理委员会，业主自行管理的除外：
（一）不具备成立业主大会条件的；
（二）具备成立业主大会条件但因各种原因未成立的；
（三）业主大会会议召开后，未能选举产生业主委员会的；
（四）需要重新选举业主委员会，经物业所在地街道办事处或者乡镇人民政府指导、协助后仍不能选举产生业主委员会的。
物业管理委员会的业主代表应当符合法律、法规有关业主委员会委员条件的规定。
第3章  前期物业管理
-/

/- 物业管理委员会组建。四项组建事由任一成立且业主未自行管理时，应组建委员会 -/
def committeeRequired (selfManaged ineligible unformed failedElection failedReelection : Bool) :
    Prop :=
  selfManaged = false ∧
    (ineligible = true ∨ unformed = true ∨ failedElection = true ∨ failedReelection = true)

theorem selfManagementPrecludesCommitteeDuty (a b c d : Bool) :
    ¬ committeeRequired true a b c d := by
  intro h
  cases h.1

example : committeeRequired false false false false true := ⟨rfl, Or.inr (Or.inr (Or.inr rfl))⟩
example : ¬ committeeRequired true true false false false :=
  selfManagementPrecludesCommitteeDuty true false false false

/- 原文
第二十条　新建住宅物业实行前期物业管理。
建设单位应当依法完成前期物业服务人招标工作：
（一）预售商品房项目，应当在办理商品房预售许可之前完成；
（二）现售商品房项目，应当在办理现售备案前完成；
（三）非出售的新建物业项目，应当在交付使用前完成。
-/

/- 新建住宅项目前期物业招标时点。根据项目类别选择招标完成的截止事项 -/
inductive HousingProject where
  | presale | completedSale | notForSale

def tenderInTime (project : HousingProject) (completion permit filing delivery : Nat) : Prop :=
  match project with
  | .presale => completion < permit
  | .completedSale => completion < filing
  | .notForSale => completion < delivery

theorem presaleTenderPrecedesPermit (completion permit filing delivery : Nat)
    (h : tenderInTime .presale completion permit filing delivery) :
    completion < permit := h

example : tenderInTime .completedSale 3 2 4 1 := by unfold tenderInTime; decide
example : ¬ tenderInTime .notForSale 4 9 9 4 := by unfold tenderInTime; decide

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市住宅物业管理条例»


/- 《双鸭山市住宅物业管理条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2021-06-25，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市住宅物业管理条例».Extra12

/- 原文
第十二条　业主大会通过的管理规约和作出的决定，对全体业主、物业使用人具有约束力。
-/

/- 管理规约和决定的约束力。业主大会通过的管理规约和作出的决定，对全体业主及物业使用人有约束力。 -/
inductive AssociationInstrument where
  | rulesAdoptedByAssembly
  | decisionMadeByAssembly
  | other

def assemblyInstrumentBinds
    (instrument : AssociationInstrument) (owner propertyUser : Bool) : Bool :=
  match instrument with
  | .rulesAdoptedByAssembly | .decisionMadeByAssembly => owner || propertyUser
  | .other => false

theorem assembly_decision_binds_owners_and_users :
    assemblyInstrumentBinds .decisionMadeByAssembly true false = true ∧
    assemblyInstrumentBinds .decisionMadeByAssembly false true = true := by decide

example : assemblyInstrumentBinds .rulesAdoptedByAssembly false true = true := by decide
example : assemblyInstrumentBinds .decisionMadeByAssembly false false = false := by decide
example : assemblyInstrumentBinds .other true true = false := by decide

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市住宅物业管理条例».Extra12
