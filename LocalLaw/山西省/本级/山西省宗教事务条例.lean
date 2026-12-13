import Std

/- 《山西省宗教事务条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-03-31，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
-/

namespace LocalLaw.«山西省».«本级».«山西省宗教事务条例»

/- 原文
第十四条　宗教活动场所筹备设立、扩建、异地重建的，或者在宗教活动场所内新建、改建建筑物的，应当依法办理规划、建设、消防、环保、文物等相关手续。
宗教活动场所应当根据国家和省有关规定，建立健全与其规模相适应的人员、财务、资产、会计、治安、消防、文物保护、卫生防疫等管理制度，维护宗教活动场所正常秩序和安全。
-/

/- 第十四条第一款规划手续。列举的场所变更或场所内建筑变更触发依法办理相关规划手续的要求。 -/
def planningProceduresTriggered (preparatoryEstablishment expansion
    relocationReconstruction onSiteNewBuilding onSiteAlteration : Bool) : Bool :=
  preparatoryEstablishment || expansion || relocationReconstruction ||
    onSiteNewBuilding || onSiteAlteration

theorem expansionAndOnSiteAlterationTriggerPlanning :
    planningProceduresTriggered false true false false false = true ∧
    planningProceduresTriggered false false false false true = true := by
  decide

example : planningProceduresTriggered false false true false false = true := rfl
example : planningProceduresTriggered false false false false false = false := rfl

/- 原文
第十九条　宗教教职人员跨设区的市担任宗教活动场所主要教职的，应当由拟任用地的宗教活动场所征得场所所在地的宗教团体同意后，经县（市、区）宗教事务部门报设区的市宗教事务部门，设区的市宗教事务部门征求该宗教教职人员所在地设区的市宗教事务部门意见后，予以备案。
宗教教职人员跨省、自治区、直辖市担任宗教活动场所主要教职的，应当由拟任用地的宗教活动场所征得该场所所在地的宗教团体同意后，报县（市、区）宗教事务部门。县（市、区）宗教事务部门逐级报省宗教事务部门，省宗教事务部门征求该宗教教职人员所在地省宗教事务部门意见后，予以备案。
-/

/- 第十九条跨区域担任场所主要教职的备案前置条件。两类跨区域情形均须征得拟任用场所所在地宗教团体同意，并由相应层级的宗教事务部门征求人员所在地同级部门意见。 -/
structure AppointmentFilingFacts where
  localGroupConsent : Bool
  originCityConsulted : Bool
  originProvinceConsulted : Bool

def modeledFilingConditions (crossProvince : Bool) (facts : AppointmentFilingFacts) : Bool :=
  facts.localGroupConsent &&
    (if crossProvince then facts.originProvinceConsulted else facts.originCityConsulted)

theorem bothFilingRoutesRequireConsentAndConsultation (crossProvince : Bool)
    (facts : AppointmentFilingFacts) (ready : modeledFilingConditions crossProvince facts = true) :
    facts.localGroupConsent = true ∧
    (if crossProvince then facts.originProvinceConsulted else facts.originCityConsulted) = true := by
  exact Bool.and_eq_true_iff.mp ready

example : modeledFilingConditions false ⟨true, true, false⟩ = true := rfl
example : modeledFilingConditions true ⟨true, true, false⟩ = false := rfl
example : modeledFilingConditions true ⟨false, true, true⟩ = false := rfl

end LocalLaw.«山西省».«本级».«山西省宗教事务条例»
