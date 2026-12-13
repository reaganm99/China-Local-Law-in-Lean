import Std

/- 《鄂尔多斯市生态环境保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市生态环境保护条例»

/- 原文
第五十二条　对危险特性不明确的固体废物，产生单位应当委托有资质机构对其危险特性进行鉴定，暂未确定危险特性的，应当妥善管理，防止污染环境。
-/

/- 固体废物鉴定与管理义务。固体废物危险特性不明确时，产生单位应委托有资质机构鉴定，待定期间应妥善管理。 -/
def wasteAssessmentRequired (solidWaste characteristicsInitiallyUnclear : Bool) : Bool :=
  solidWaste && characteristicsInitiallyUnclear

def pendingWasteManagementRequired (solidWaste characteristicsStillUndetermined : Bool) : Bool :=
  solidWaste && characteristicsStillUndetermined

theorem pendingAssessmentStillRequiresManagement (qualifiedAgencyCommissioned : Bool) :
    (qualifiedAgencyCommissioned && pendingWasteManagementRequired true true) =
      qualifiedAgencyCommissioned := by
  cases qualifiedAgencyCommissioned <;> rfl

example : wasteAssessmentRequired true true = true := rfl
example : pendingWasteManagementRequired true false = false := rfl

/- 原文
第五十七条　实行排污许可管理的企业事业单位和其他生产经营者拒不履行生态环境主管部门依法作出的责令限制生产、停产整治决定，继续违法生产的，由生态环境主管部门报经有批准权的人民政府批准，责令停业、关闭。
-/

/- 违规继续生产的停业关闭程序。排污许可管理对象拒不履行依法作出的限制生产或停产整治决定并继续违法生产时，由生态环境主管部门报经有批准权的政府批准后责令停业、关闭。 -/
def closureReferralRequired (permitManaged refusedLawfulDecision continuedUnlawfulProduction : Bool) :
    Bool :=
  permitManaged && refusedLawfulDecision && continuedUnlawfulProduction

def closureOrderConditions (permitManaged refusedLawfulDecision continuedUnlawfulProduction
    competentGovernmentApproved : Bool) : Bool :=
  closureReferralRequired permitManaged refusedLawfulDecision continuedUnlawfulProduction &&
    competentGovernmentApproved

theorem approvalRequiredForClosure (permitManaged refusal continuation : Bool) :
    closureOrderConditions permitManaged refusal continuation false = false := by
  simp [closureOrderConditions]

example : closureOrderConditions true true true true = true := rfl
example : closureOrderConditions true true false true = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市生态环境保护条例»


/- 《鄂尔多斯市生态环境保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市生态环境保护条例».Extra34

/- 原文
第三十四条　农村牧区生态环境保护坚持政府主导、分级负责、社会参与、群众自主的原则。
-/

/- 全文。农村牧区生态保护坚持政府主导分级负责、社会参与及群众自主。 -/
def ruralEcologyPrinciples34 (governmentLead tieredResponsibility publicParticipation residentsAutonomy : Bool) : Bool := governmentLead && tieredResponsibility && publicParticipation && residentsAutonomy
theorem ruralEcologyPrinciples34Positive : ruralEcologyPrinciples34 true true true true = true := rfl
example : ruralEcologyPrinciples34 true true true true = true := rfl
example : ruralEcologyPrinciples34 true true true false = false := rfl

/- 原文
第四十二条　各级人民政府要妥善处理好自然生态保护和保障群众利益的关系，引导、鼓励和支持干旱硬梁地区、缺水草牧场、水土流失严重的丘陵沟壑区、工矿采掘区等区域的居民进行生态移民，减轻自然生态承载压力。
-/

/- 全文。政府兼顾生态和群众利益，引导鼓励支持列举区域居民开展生态移民。 -/
def ecologicalRelocationPolicies42 (government residentsInListedAreas protectsResidentInterests supportsVoluntaryRelocation : Bool) : Bool := government && residentsInListedAreas && protectsResidentInterests && supportsVoluntaryRelocation
theorem ecologicalRelocationPolicies42Positive : ecologicalRelocationPolicies42 true true true true = true := rfl
example : ecologicalRelocationPolicies42 true true true true = true := rfl
example : ecologicalRelocationPolicies42 true true false true = false := rfl

/- 原文
第四十六条　实施沙漠治理工程，因地制宜植树种草，逐步提高沙地林草植被覆盖率。
-/

/- 全文。实施沙漠治理，因地恢复植被并提高覆盖。 -/
def desertRestorationGoals46 (desertControlProject localConditions vegetationRestoration improvesCoverage : Bool) : Bool := desertControlProject && localConditions && vegetationRestoration && improvesCoverage
theorem desertRestorationGoals46Positive : desertRestorationGoals46 true true true true = true := rfl
example : desertRestorationGoals46 true true true true = true := rfl
example : desertRestorationGoals46 true true false true = false := rfl

/- 原文
第四十九条　生产、运输、装卸、贮存、使用能够散发有毒有害气体或者粉尘的物质，必须采取有效防护措施，防止泄漏，污染大气和环境。
-/

/- 环境义务。生产运输装卸贮存使用可释放有害气体粉尘的物质，须落实泄漏和空气污染防范。 -/
def hazardousEmissionsDuty49 (coveredHandling emitsHarmfulGas emitsDust requiresLeakagePrevention : Bool) : Bool := coveredHandling && (emitsHarmfulGas || emitsDust) && requiresLeakagePrevention
theorem hazardousEmissionsDuty49Positive : hazardousEmissionsDuty49 true false true true = true := rfl
example : hazardousEmissionsDuty49 true false true true = true := rfl
example : hazardousEmissionsDuty49 true false false true = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市生态环境保护条例».Extra34
