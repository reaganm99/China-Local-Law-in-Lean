import Std

/- 《石家庄市滹沱河保护条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2022-10-04，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市滹沱河保护条例»

/- 原文
第十条　任何组织和个人都有义务保护滹沱河，有权对破坏河道及其设施、损害或者污染滹沱河生态环境的行为进行举报和投诉。
水行政等主管部门接到投诉举报后，应当依法处理，并将处理结果及时反馈投诉举报人。
2.  水体保护
-/

/- 第二款投诉举报处理和反馈。主管部门接到属于第一款范围的投诉举报后，须依法处理并及时向投诉举报人反馈结果 -/
def complaintDutiesMet (receivedInScope handledLawfully promptlyFedBack : Bool) : Bool :=
  !receivedInScope || (handledLawfully && promptlyFedBack)

theorem complaintWithoutFeedbackFails (handledLawfully : Bool) :
    complaintDutiesMet true handledLawfully false = false := by
  cases handledLawfully <;> rfl

example : complaintDutiesMet true true true = true := by decide
example : complaintDutiesMet true true false = false := by decide
example : complaintDutiesMet false false false = true := by decide

/- 原文
第三十七条　严格审批穿、跨、临滹沱河建筑物和设施建设，确需建设的重大项目和民生工程，应当符合国土空间规划和滹沱河水域岸线分区管理要求并科学论证，严格执行工程建设方案审查、环境影响评价等制度。
-/

/- 确需建设的穿、跨、临河重大项目和民生工程。核对规划与岸线分区要求、科学论证、工程建设方案审查和环境影响评价五项要求 -/
def riverProjectRequirementsMet
    (spatialPlan zoning reasoning engineeringReview environmentalAssessment : Bool) : Bool :=
  spatialPlan && zoning && reasoning && engineeringReview && environmentalAssessment

theorem riverProjectWithoutAssessmentFails
    (spatialPlan zoning reasoning engineeringReview : Bool) :
    riverProjectRequirementsMet spatialPlan zoning reasoning engineeringReview false = false := by
  simp [riverProjectRequirementsMet]

example : riverProjectRequirementsMet true true true true true = true := by decide
example : riverProjectRequirementsMet true true true true false = false := by decide
example : riverProjectRequirementsMet true false true true true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市滹沱河保护条例»


/- 《石家庄市滹沱河保护条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2022-10-04，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市滹沱河保护条例».Extra24

/- 原文
第二十四条　除执行紧急任务的警车、消防救援车、急救医疗车、防汛抢险车、工程抢险车和河务管理巡护等车辆外，禁止其他机动车在滨水慢行路（绿道）通行。
-/

/- 滨水绿道机动车禁行与例外。机动车原则上禁行绿道，本条所列紧急任务车辆及河务管理巡护等车辆除外 -/
def riverGreenwayMotorVehicleBan (motorVehicle riverGreenway listedEmergencyVehicle activeEmergencyTask riverPatrolVehicle : Bool) : Bool :=
  motorVehicle && riverGreenway && !(listedEmergencyVehicle && activeEmergencyTask) && !riverPatrolVehicle

theorem riverGreenwayMotorVehicleBanBoundary :
    riverGreenwayMotorVehicleBan true true true false false = true ∧ riverGreenwayMotorVehicleBan true true true true false = false := by decide

example : riverGreenwayMotorVehicleBan true true true false false = true := by decide
example : riverGreenwayMotorVehicleBan true true true true false = false := by decide

/- 原文
第三十五条　加强公共服务设施的建设与管理，按照相关规定设置文化娱乐、体育健身、休憩、停车、照明、垃圾箱、卫生间等公共服务设施，以及消防、医疗急救、无障碍设施和应急避难场所等。
-/

/- 公共服务设施建设和管理职责。依法加强沿河文化娱乐健身休憩等公共服务设施及公共保障设施建设管理 -/
def hutuoPublicServiceFacilities (withinRegulatedRiverArea listedPublicFacility statutoryConstructionAndManagement : Bool) : Bool :=
  withinRegulatedRiverArea && listedPublicFacility && statutoryConstructionAndManagement

theorem hutuoPublicServiceFacilitiesBoundary :
    hutuoPublicServiceFacilities true true true = true ∧ hutuoPublicServiceFacilities true true false = false := by decide

example : hutuoPublicServiceFacilities true true true = true := by decide
example : hutuoPublicServiceFacilities true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市滹沱河保护条例».Extra24
