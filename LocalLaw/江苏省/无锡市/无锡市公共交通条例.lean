import Std

/- 《无锡市公共交通条例》
无锡市人民代表大会 · 索引公布日 2016-03-30，施行日 2016-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市公共交通条例»

/- 原文
第八条　市、县级市交通运输行政主管部门应当会同城乡规划、建设、国土、公安、环境保护等部门，根据城市总体规划和土地利用总体规划编制公共交通规划，报本级人民政府批准后实施。
县级市公共交通规划应当报市交通运输行政主管部门备案。
-/

/- 公共交通规划批准和备案。市、县级市公共交通规划须经本级人民政府批准后实施。县级市规划另须报市交通运输行政主管部门备案。 -/
inductive TransitPlanningLevel where
  | city
  | countyLevelCity

def transitApprovalAndFilingSatisfied (level : TransitPlanningLevel)
    (approvedBeforeImplementation filedWithCityTransportAuthority : Bool) : Bool :=
  approvedBeforeImplementation && (match level with
    | .city => true
    | .countyLevelCity => filedWithCityTransportAuthority)

theorem countyApprovalDoesNotDischargeFiling (filed : Bool) :
    transitApprovalAndFilingSatisfied .countyLevelCity true filed = filed := by
  cases filed <;> decide

example : transitApprovalAndFilingSatisfied .countyLevelCity true true = true := by decide
example : transitApprovalAndFilingSatisfied .countyLevelCity true false = false := by decide
example : transitApprovalAndFilingSatisfied .city true false = true := by decide
example : transitApprovalAndFilingSatisfied .countyLevelCity false true = false := by decide

/- 原文
第十二条　新建、改建或者扩建交通枢纽、商业中心、住宅小区、产业集中区、旅游景点、学校、医院等人员密集场所，需要配套建设公共交通设施的，应当在规划条件中明确；规划条件应当作为土地出让合同或者划拨决定书的附件，并不得擅自变更。
-/

/- 人员密集场所配套公交设施规划条件。人员密集场所的新建、改建或扩建需要配套公交设施的，须在规划条件中明确，规划条件须附于适用的供地文书且不得擅自变更。 -/
def transitFacilityPlanningApplies (constructionOrAlterationOrExpansion
    crowdedSite needsSupportingTransitFacilities : Bool) : Bool :=
  constructionOrAlterationOrExpansion && crowdedSite && needsSupportingTransitFacilities

def transitFacilityPlanningCompliant (projectWork crowdedSite needsFacilities
    statedInPlanningConditions attachedToApplicableLandDocument unauthorizedChange : Bool) :
    Bool :=
  !transitFacilityPlanningApplies projectWork crowdedSite needsFacilities ||
    (statedInPlanningConditions && attachedToApplicableLandDocument && !unauthorizedChange)

theorem missingLandDocumentAttachmentFails (unauthorizedChange : Bool) :
    transitFacilityPlanningCompliant true true true true false unauthorizedChange = false := by
  cases unauthorizedChange <;> decide

example : transitFacilityPlanningCompliant true true true true true false = true := by decide
example : transitFacilityPlanningCompliant true true true true true true = false := by decide
example : transitFacilityPlanningCompliant true true false false false false = true := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市公共交通条例»
