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
