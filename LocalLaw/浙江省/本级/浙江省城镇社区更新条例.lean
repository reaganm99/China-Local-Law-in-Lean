import Std

/- 《浙江省城镇社区更新条例》
浙江省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
-/

namespace LocalLaw.«浙江省».«本级».«浙江省城镇社区更新条例»

/- 原文
第八条　县（市、区）住房城乡建设主管部门应当会同自然资源、教育、民政、卫生健康、文化广电旅游、体育等部门，依据国民经济和社会发展规划纲要、国土空间总体规划，结合城镇社区体检结果，组织编制城镇社区更新专项规划，报本级人民政府批准。
设区的市可以以全部或者部分市辖区为范围，编制城镇社区更新专项规划。
-/

/- 县（市、区）住房城乡建设主管部门编制城镇社区更新专项规划。县级住房城乡建设主管部门应会同有关部门，依据两类规划并结合体检结果组织编制，报同级政府批准。 -/
def compliantCountyRenewalPlanning
    (jointPreparation developmentPlan spatialPlan examination sameLevelSubmission : Bool) : Bool :=
  jointPreparation && developmentPlan && spatialPlan && examination && sameLevelSubmission

theorem submission_requires_both_planning_bases
    (jointPreparation developmentPlan spatialPlan examination sameLevelSubmission : Bool)
    (h : compliantCountyRenewalPlanning jointPreparation developmentPlan spatialPlan
      examination sameLevelSubmission = true) :
    developmentPlan = true ∧ spatialPlan = true := by
  simp [compliantCountyRenewalPlanning] at h
  exact ⟨h.1.1.1.2, h.1.1.2⟩

example : compliantCountyRenewalPlanning true true true true true = true := rfl
example : compliantCountyRenewalPlanning true true false true true = false := rfl

/- 原文
第二十九条　经业主依法表决同意并按照经认定或者批准的项目实施方案，利用小区内空地、拆除违法建筑腾空土地等增设共用设施用房的，可以不计入小区建筑容积率、不增收土地价款。
-/

/- 城镇社区更新增设共用设施用房的容积率和土地价款。业主依法表决同意且按经认定或批准的方案，使用小区内符合条件的土地增设共用设施用房，可不计容积率、不增收土地价款。 -/
def commonFacilityConcessions
    (lawfulOwnerVote recognizedPlan approvedPlan followsPlan eligibleLand sharedFacility : Bool) :
    Bool :=
  lawfulOwnerVote && (recognizedPlan || approvedPlan) && followsPlan &&
    eligibleLand && sharedFacility

theorem owner_vote_alone_does_not_qualify
    (followsPlan eligibleLand sharedFacility : Bool) :
    commonFacilityConcessions true false false followsPlan eligibleLand sharedFacility =
      false := by
  simp [commonFacilityConcessions]

example : commonFacilityConcessions true false true true true true = true := rfl
example : commonFacilityConcessions false true false true true true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省城镇社区更新条例»
