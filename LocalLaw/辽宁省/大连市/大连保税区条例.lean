import Std

/- 《大连保税区条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
-/

namespace LocalLaw.«辽宁省».«大连市».«大连保税区条例»

/- 原文
第三条　大连保税区管理委员会（以下简称管委会）依据授权或者委托履行保税区开发建设、产业发展、投资促进等相关经济管理和服务职责。管委会实行企业化管理、市场化运作，不以营利为目的。
除依法应当由市人民政府管理或者需要全市统筹的重大事项外，市人民政府及其有关部门应当依法依规将与保税区相关的市级管理权限授权或者委托管委会行使，具体事项由市人民政府规定，向社会公布并实行动态调整。
除法律、行政法规规定实行垂直领导的以外，市人民政府相关部门不在保税区设立派出机构。
-/

/- 第二款。相关市级权限依法依规授权或委托，依法由市政府管理及需要全市统筹的重大事项除外 -/
def delegationRequired (zoneRelated cityLevel lawful cityGovernmentReserved
    majorCitywideCoordination : Bool) : Bool :=
  zoneRelated && cityLevel && lawful && !(cityGovernmentReserved || majorCitywideCoordination)

theorem reservedPowerExcluded (related level lawful reserved coordinated : Bool)
    (h : reserved = true ∨ coordinated = true) :
    delegationRequired related level lawful reserved coordinated = false := by
  rcases h with h | h <;> simp [delegationRequired, h]

example : delegationRequired true true true false false = true := by decide
example : delegationRequired true true true false true = false := by decide

/- 原文
第八条　保税区实施商事主体登记确认制。登记机关根据申请人的申请，依法通过登记确认商事主体资格和一般经营资格，签发营业执照，并予以公示。
-/

/- 登记确认。登记机关依申请依法登记，确认主体资格和一般经营资格，并发照和公示 -/
inductive RegistrationEffect where
  | confirmEntity | confirmGeneralOperations | issueLicense | publish
  deriving DecidableEq

def registrationEffects (applied lawful : Bool) : List RegistrationEffect :=
  if applied && lawful then [.confirmEntity, .confirmGeneralOperations, .issueLicense, .publish]
  else []

theorem eligibleApplicationHasAllEffects (effect : RegistrationEffect) :
    effect ∈ registrationEffects true true := by
  cases effect <;> decide

example : RegistrationEffect.publish ∈ registrationEffects true true := by decide
example : RegistrationEffect.issueLicense ∉ registrationEffects false true := by decide
example : RegistrationEffect.confirmGeneralOperations ∉ registrationEffects true false := by decide

/- 原文
第十二条　进出保税区的交通运输工具、货物及其外包装、集装箱、物品以及保税区内企业，应当依法接受海关监管。
-/

/- 海关监管适用范围。列举对象进出保税区，或企业位于区内时，应依法接受海关监管 -/
inductive CustomsSubject where
  | vehicle | goods | packaging | container | article | enterprise | other

def customsDuty (subject : CustomsSubject) (crossesBoundary inZone : Bool) : Bool :=
  match subject with
  | .vehicle | .goods | .packaging | .container | .article => crossesBoundary
  | .enterprise => inZone
  | .other => false

theorem vehicleCrossingTriggersSupervision (inside : Bool) :
    customsDuty .vehicle true inside = true := by rfl

example : customsDuty .enterprise false true = true := by decide
example : customsDuty .enterprise true false = false := by decide
example : customsDuty .container false true = false := by decide

/- 原文
第二十条　管委会应当推进中国（辽宁）自由贸易试验区大连片区建设发展任务在保税区有效落实。
经综合评估后，保税区可以率先复制推广中国（辽宁）自由贸易试验区其他片区以及国内其他自由贸易试验区的改革试点经验。
-/

/- 第二款。综合评估后，可以率先复制推广其他指定范围自贸试验区的改革试点经验 -/
inductive PilotSource where
  | otherLiaoningArea | otherDomesticPilotZone | outsideSpecifiedScope

def pilotReplicationPermitted (source : PilotSource)
    (reformPilotExperience assessmentCompleted : Bool) : Bool :=
  match source with
  | .otherLiaoningArea | .otherDomesticPilotZone => reformPilotExperience && assessmentCompleted
  | .outsideSpecifiedScope => false

theorem assessmentRequiredForPilotReplication (source : PilotSource) (experience : Bool) :
    pilotReplicationPermitted source experience false = false := by
  cases source <;> simp [pilotReplicationPermitted]

example : pilotReplicationPermitted .otherDomesticPilotZone true true = true := by decide
example : pilotReplicationPermitted .otherLiaoningArea true false = false := by decide
example : pilotReplicationPermitted .outsideSpecifiedScope true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连保税区条例»


/- 《大连保税区条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
-/

namespace LocalLaw.«辽宁省».«大连市».«大连保税区条例».Extra2

/- 原文
第二条　经国务院批准设立的大连保税区（以下简称保税区）是海关监管下的综合性对外开放的特定经济区域，重点发展国际贸易、转口贸易、商品展示、信息咨询、国际中转、加工和仓储等业务。
-/

/- 保税区性质及发展重点。以国务院批准、海关监管及开放区域属性描述保税区，枚举明列发展重点。 -/
structure BondedZoneStatus where
  approvedByStateCouncil : Bool
  underCustomsOversight : Bool
  comprehensiveOpenSpecialEconomicArea : Bool
def hasArticle2Status (z : BondedZoneStatus) : Bool :=
  z.approvedByStateCouncil && z.underCustomsOversight && z.comprehensiveOpenSpecialEconomicArea
inductive Business where
  | internationalTrade | entrepotTrade | exhibition | informationConsulting
  | internationalTransit | processing | storage | unlisted
def namedPriority : Business → Bool
  | .unlisted => false
  | _ => true
theorem tradeAndStorageAreNamedPriorities :
    namedPriority .internationalTrade = true ∧ namedPriority .storage = true := by decide
example : hasArticle2Status ⟨true, true, true⟩ = true := by decide
example : hasArticle2Status ⟨true, false, true⟩ = false := by decide
example : namedPriority .unlisted = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连保税区条例».Extra2
