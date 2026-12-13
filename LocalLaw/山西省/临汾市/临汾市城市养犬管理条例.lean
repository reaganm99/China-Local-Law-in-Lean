import Std

/- 《临汾市城市养犬管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市城市养犬管理条例»

/- 原文
第二十一条　养犬人不得携带犬只进入党政机关、事业单位办公场所，教育机构办学场所，医疗机构诊疗场所（动物诊疗机构除外），文化体育场所以及设置明显犬只禁入标识的其他公共场所。
-/

/- 公共场所禁入。对列举场所及有明显犬只禁入标识的其他公共场所建模，动物诊疗机构适用列举项的例外 -/
inductive Venue where
  | governmentOffice | school | humanClinic | animalClinic | culturalOrSports
  | otherPublic (visiblyMarked : Bool)

def dogEntryBarred : Venue → Bool
  | .governmentOffice | .school | .humanClinic | .culturalOrSports => true
  | .animalClinic => false
  | .otherPublic visiblyMarked => visiblyMarked

theorem animalClinicException : dogEntryBarred .animalClinic = false := rfl

example : dogEntryBarred .humanClinic = true := rfl
example : dogEntryBarred (.otherPublic false) = false := rfl
example : dogEntryBarred (.otherPublic true) = true := rfl

/- 原文
第二十二条　除开设专门的犬只服务区域外，不得携带犬只进入商场、超市等公共场所。
携带犬只乘坐出租车、网约车，应当事先征得驾驶员的同意。
-/

/- 商场超市及出租车网约车。在所列场景中分别检查专门犬只服务区域及驾驶员事先同意 -/
inductive DogAccess where
  | shoppingVenue (hasDedicatedDogArea : Bool)
  | taxiOrRideHail (driverPreviouslyAgreed : Bool)

def satisfiesAccessCondition : DogAccess → Bool
  | .shoppingVenue hasDedicatedDogArea => hasDedicatedDogArea
  | .taxiOrRideHail driverPreviouslyAgreed => driverPreviouslyAgreed

theorem rideRequiresPriorConsent (priorConsent : Bool)
    (h : satisfiesAccessCondition (.taxiOrRideHail priorConsent) = true) :
    priorConsent = true := h

example : satisfiesAccessCondition (.shoppingVenue true) = true := rfl
example : satisfiesAccessCondition (.shoppingVenue false) = false := rfl
example : satisfiesAccessCondition (.taxiOrRideHail false) = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市城市养犬管理条例»


/- 《临汾市城市养犬管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市城市养犬管理条例».Extra16

/- 原文
第十六条　养犬人应当承担犬只狂犬病免疫接种和管理服务费用，费用标准由农业农村部门、公安机关会同发展改革、财政部门核定，并向社会公布。
-/

/- 费用与核定。养犬人承担免疫接种和管理服务费；农业农村、公安会同发展改革和财政核定费用标准并向社会公布。 -/
def dogServiceChargeArrangement (keeperPaysImmunizationCharge keeperPaysManagementFee agricultureAndPoliceSetStandard developmentAndFinanceConsulted standardMadePublic : Bool) : Bool :=
  keeperPaysImmunizationCharge && keeperPaysManagementFee && agricultureAndPoliceSetStandard && developmentAndFinanceConsulted && standardMadePublic

theorem dogServiceChargeArrangementIff (keeperPaysImmunizationCharge keeperPaysManagementFee agricultureAndPoliceSetStandard developmentAndFinanceConsulted standardMadePublic : Bool) :
    dogServiceChargeArrangement keeperPaysImmunizationCharge keeperPaysManagementFee agricultureAndPoliceSetStandard developmentAndFinanceConsulted standardMadePublic = true ↔ keeperPaysImmunizationCharge = true ∧ keeperPaysManagementFee = true ∧ agricultureAndPoliceSetStandard = true ∧ developmentAndFinanceConsulted = true ∧ standardMadePublic = true := by
  simp [dogServiceChargeArrangement, Bool.and_eq_true, and_assoc]

example : dogServiceChargeArrangement true true true true true = true := by decide
example : dogServiceChargeArrangement false true true true true = false := by decide
example : dogServiceChargeArrangement true false true true true = false := by decide
example : dogServiceChargeArrangement true true false true true = false := by decide
example : dogServiceChargeArrangement true true true false true = false := by decide
example : dogServiceChargeArrangement true true true true false = false := by decide

/- 原文
第二十四条　任何人发现犬只感染或者疑似感染狂犬病的，应当向农业农村部门报告，由农业农村部门会同城市管理部门、公安机关按照有关规定迅速处置。
-/

/- 报告与行政处置。发现犬只感染或疑似感染时任何人向农业农村部门报告，由其会同城管、公安依规定迅速处置。 -/
def suspectedDogRabiesReportArrangement (reportToAgricultureAuthority agricultureCoordinates urbanManagementParticipates policeParticipates timelyLawfulResponse : Bool) : Bool :=
  reportToAgricultureAuthority && agricultureCoordinates && urbanManagementParticipates && policeParticipates && timelyLawfulResponse

theorem suspectedDogRabiesReportArrangementIff (reportToAgricultureAuthority agricultureCoordinates urbanManagementParticipates policeParticipates timelyLawfulResponse : Bool) :
    suspectedDogRabiesReportArrangement reportToAgricultureAuthority agricultureCoordinates urbanManagementParticipates policeParticipates timelyLawfulResponse = true ↔ reportToAgricultureAuthority = true ∧ agricultureCoordinates = true ∧ urbanManagementParticipates = true ∧ policeParticipates = true ∧ timelyLawfulResponse = true := by
  simp [suspectedDogRabiesReportArrangement, Bool.and_eq_true, and_assoc]

example : suspectedDogRabiesReportArrangement true true true true true = true := by decide
example : suspectedDogRabiesReportArrangement false true true true true = false := by decide
example : suspectedDogRabiesReportArrangement true false true true true = false := by decide
example : suspectedDogRabiesReportArrangement true true false true true = false := by decide
example : suspectedDogRabiesReportArrangement true true true false true = false := by decide
example : suspectedDogRabiesReportArrangement true true true true false = false := by decide

/- 原文
第二十五条　犬只死亡的，养犬人应当按照动物防疫相关规定，将犬只尸体送至无害化处理场所处理。
-/

/- 送交义务。犬只死亡时由养犬人按动物防疫规定送往无害化处理场所。 -/
def deceasedDogTransferCompliance (dogDied deliveredToDesignatedFacility followsAnimalHealthRules : Bool) : Bool :=
  !dogDied || (deliveredToDesignatedFacility && followsAnimalHealthRules)

theorem deceasedDogCustodianDuty (deliveredToDesignatedFacility followsAnimalHealthRules : Bool) :
    deceasedDogTransferCompliance true deliveredToDesignatedFacility followsAnimalHealthRules = true ↔
    deliveredToDesignatedFacility = true ∧ followsAnimalHealthRules = true := by
  simp [deceasedDogTransferCompliance, Bool.and_eq_true]

example : deceasedDogTransferCompliance true true true = true := by decide
example : deceasedDogTransferCompliance true false true = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市城市养犬管理条例».Extra16
