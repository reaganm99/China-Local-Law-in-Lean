import Std

/- 《杭州市促进具身智能机器人产业发展条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市促进具身智能机器人产业发展条例»

/- 原文
第三十一条　市、区县（市）人民政府应当发挥财政资金和政府投资基金引导作用，支持依法设立投早、投小、投长期、投硬科技的创业投资类政府投资基金，带动金融资本、社会资本投资具身智能机器人产业。
探索投补联动、投贷联动、高风险研发补偿机制等支持方式，完善具身智能机器人财政金融科创支持体系。
-/

/- 创业投资类政府投资基金设立支持。刻画依法设立及四项投资取向 -/
def fundFitsSupport (lawful early small longTerm hardTech : Bool) : Bool :=
  lawful && early && small && longTerm && hardTech

theorem unlawfulFundFails (early small longTerm hardTech : Bool) :
    fundFitsSupport false early small longTerm hardTech = false := rfl

example : fundFitsSupport true true true true true = true := rfl
example : fundFitsSupport true true true false true = false := rfl

/- 原文
第四十二条　从事具身智能机器人研发、生产、应用及服务活动的单位和个人，应当遵守相关法律、法规，执行相关强制性技术标准。
-/

/- 从事列举的具身智能机器人活动时的义务。以任一活动为触发条件，分别检查法律法规和强制性技术标准义务 -/
def activityRequirementsMet (research production application service
    obeysLaw obeysMandatoryStandards : Bool) : Bool :=
  !(research || production || application || service) ||
    (obeysLaw && obeysMandatoryStandards)

theorem productionNeedsMandatoryStandards (research application service obeysLaw : Bool) :
    activityRequirementsMet research true application service obeysLaw false = false := by
  cases research <;> cases obeysLaw <;> rfl

example : activityRequirementsMet false false true false true true = true := rfl
example : activityRequirementsMet false false false true false true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市促进具身智能机器人产业发展条例»


/- 《杭州市促进具身智能机器人产业发展条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市促进具身智能机器人产业发展条例».Extra36

/- 原文
第三十六条　市应急管理、公安等部门应当推动具身智能机器人在应急救援、危险环境作业、安保巡逻、侦查安检、反恐防暴、巡检测绘等领域的应用，提升应急处置和安全防护能力。
-/

/- 应急管理等部门的中性行政职责。市应急管理公安等部门推动具身智能机器人在应急救援等法定领域应用 -/
def publicServiceRoboticsPromotion (listedMunicipalDepartment embodiedRobot emergencyRescue hazardousEnvironmentWork inspectionSurveying : Bool) : Bool :=
  listedMunicipalDepartment && embodiedRobot && (emergencyRescue || hazardousEnvironmentWork || inspectionSurveying)

theorem publicServiceRoboticsPromotionBoundary :
    publicServiceRoboticsPromotion true true true true true = true ∧ publicServiceRoboticsPromotion true false true true true = false := by decide

example : publicServiceRoboticsPromotion true true true true true = true := by decide
example : publicServiceRoboticsPromotion true false true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市促进具身智能机器人产业发展条例».Extra36
