import Std

/- 《唐山市港口条例》
唐山市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市港口条例»

/- 原文
第八条　市海洋口岸和港航行政管理部门负责组织编制港口总体规划。编制港口总体规划应当根据经济社会发展的需要，贯彻“一港双城”战略部署，体现港口可持续发展原则，发挥港口的龙头带动作用，与国土空间规划相衔接，依法保护和合理利用岸线资源，留足港口建设用地，建设世界一流综合贸易大港，实现港产城融合发展。
编制港口总体规划应当组织专家论证，征求发展和改革、自然资源和规划、交通运输、铁路、水利、海事等管理部门（机构）、军事机关的意见，并依法进行环境影响评价。
-/

/- 第二款专家论证和环境影响评价。编制港口总体规划时必须组织专家论证并依法进行环境影响评价，此处仅检查这两项 -/
def completesExpertAndEnvironmentalSteps
    (expertReview lawfulEnvironmentalAssessment : Bool) : Bool :=
  expertReview && lawfulEnvironmentalAssessment

theorem twoPlanningStepsIncludeEnvironmentalReview (expertReview : Bool) :
    completesExpertAndEnvironmentalSteps expertReview false = false := by
  cases expertReview <;> rfl

example : completesExpertAndEnvironmentalSteps true true = true := by decide
example : completesExpertAndEnvironmentalSteps false true = false := by decide

/- 原文
第四十一条　港口投资人或者经营人违反本条例规定的行为，《中华人民共和国港口法》及其他有关法律、法规已有法律责任规定的，从其规定。
-/

/- 既有责任规定的适用。港口投资人或者经营人违反本条例且其他有关法律、法规已有法律责任规定时从其规定 -/
def followsExistingLiability
    (portInvestor portOperator violatesRegulation existingLiability : Bool) : Bool :=
  (portInvestor || portOperator) && violatesRegulation && existingLiability

theorem existingLiabilityAppliesToOperatorViolation (portInvestor : Bool) :
    followsExistingLiability portInvestor true true true = true := by
  cases portInvestor <;> rfl

example : followsExistingLiability true false true true = true := by decide
example : followsExistingLiability false true true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市港口条例»


/- 《唐山市港口条例》
唐山市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市港口条例».Extra17

/- 原文
第十七条　港口建设项目的安全设施、环境保护设施和职业病防护设施，应当与主体工程同时设计、同时施工、同时投入使用。
-/

/- 港口建设附属设施的同步建设义务。所列附属设施应当与主体工程同时设计、施工和投入使用 -/
def portProjectParallelObligations (portConstructionProject coveredAncillaryFacility simultaneousDesign simultaneousConstruction simultaneousUse : Bool) : Bool :=
  portConstructionProject && coveredAncillaryFacility && simultaneousDesign && simultaneousConstruction && simultaneousUse

theorem portProjectParallelObligationsBoundary :
    portProjectParallelObligations true true true true true = true ∧ portProjectParallelObligations true true true true false = false := by decide

example : portProjectParallelObligations true true true true true = true := by decide
example : portProjectParallelObligations true true true true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市港口条例».Extra17
