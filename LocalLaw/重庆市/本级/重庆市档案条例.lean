import Std

/- 《重庆市档案条例》
重庆市人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
-/

namespace LocalLaw.«重庆市».«重庆市档案条例»

/- 原文
第十六条　机关、团体、企业事业单位和其他组织应当加强建设项目档案、科学技术研究档案的收集、整理和归档，按照规定进行档案验收、鉴定，并向有关档案馆或者单位移交档案。
市、区县（自治县）重点建设项目、重大科学技术研究项目，有关主管部门或者单位应当自通过验收、鉴定之日起六个月内，将档案管理情况向同级档案主管部门报告。
-/

/- 重点建设及重大科研项目的档案报告。市、区县重点建设项目或重大科技研究项目通过验收、鉴定后，有关主管部门或者单位须在六个月内向同级档案主管部门报告档案管理情况。 -/
def specialProjectReportDue (keyConstruction majorResearch passedReview : Bool) : Bool :=
  (keyConstruction || majorResearch) && passedReview

def specialProjectReportCompliant (sameLevel : Bool) (monthsElapsed : Nat) : Bool :=
  sameLevel && decide (monthsElapsed ≤ 6)

theorem keyProjectReportFailsAfterSixMonths (months : Nat) (h : 6 < months) :
    specialProjectReportDue true false true = true ∧
      specialProjectReportCompliant true months = false := by
  simp [specialProjectReportDue, specialProjectReportCompliant, Nat.not_le_of_lt h]

example : specialProjectReportCompliant true 6 = true := by decide
example : specialProjectReportCompliant true 7 = false := by decide
example : specialProjectReportDue false true false = false := by decide
example : specialProjectReportCompliant false 6 = false := by decide

/- 原文
第二十条　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，形成鉴定工作报告。
经鉴定仍需继续保存的档案，应当重新划定保管期限并作出标注。经鉴定需要销毁的档案，应当按照国家有关规定予以销毁。
禁止篡改、损毁、伪造档案。禁止擅自销毁档案。
-/

/- 鉴定后继续保存。经鉴定仍需保存的档案，应同时重新划定保管期限并作出标注。 -/
def continuedRetentionCompliant (newPeriodSet marked : Bool) : Bool :=
  newPeriodSet && marked

theorem redeterminedRetentionStillRequiresMarking (marked : Bool)
    (h : continuedRetentionCompliant true marked = true) : marked = true := by
  simpa [continuedRetentionCompliant] using h

example : continuedRetentionCompliant true true = true := by decide
example : continuedRetentionCompliant true false = false := by decide
example : continuedRetentionCompliant false true = false := by decide

/- 原文
第二十三条　地方国家档案馆应当创新档案利用服务形式，提高档案利用服务质量，为馆藏档案利用提供快捷便利的服务。机关、团体、企业事业单位和其他组织应当发挥主体作用，对保存的档案依法有序进行开发利用。
向档案馆移交、捐献、寄存档案的单位和个人，可以优先利用该档案，并可以对该档案中不宜向社会开放的部分提出限制利用的意见，档案馆应当予以支持，提供便利。
-/

/- 档案提供者的优先利用及限制意见。移交、捐献或寄存档案的人可以优先利用同一档案，并可对其中不宜开放的部分提出限制利用意见。 -/
def archiveUsePriority (transferred donated deposited : Bool) : Bool :=
  transferred || donated || deposited

def maySuggestRestrictedUse (transferred donated deposited unsuitableForOpening : Bool) : Bool :=
  archiveUsePriority transferred donated deposited && unsuitableForOpening

theorem priorityDoesNotAloneQualifyForRestriction (transferred donated deposited : Bool) :
    maySuggestRestrictedUse transferred donated deposited false = false := by
  simp [maySuggestRestrictedUse]

example : maySuggestRestrictedUse false true false true = true := by decide
example : maySuggestRestrictedUse false false true false = false := by decide
example : maySuggestRestrictedUse false false false true = false := by decide

/- 原文
第二十五条　公布属于国家所有的档案应当符合法律法规的规定，未经档案馆或者有关机关同意，任何单位和个人无权公布。
-/

/- 国家所有档案的公布条件。公布国家所有档案须符合法律法规规定，并取得档案馆或者有关机关同意。 -/
def stateArchivePublicationConditions (lawful archiveConsent authorityConsent : Bool) : Bool :=
  lawful && (archiveConsent || authorityConsent)

theorem archiveConsentDoesNotReplaceLegalCompliance (authorityConsent : Bool) :
    stateArchivePublicationConditions false true authorityConsent = false := by
  simp [stateArchivePublicationConditions]

example : stateArchivePublicationConditions true false true = true := by decide
example : stateArchivePublicationConditions true false false = false := by decide
example : stateArchivePublicationConditions false true false = false := by decide

end LocalLaw.«重庆市».«重庆市档案条例»
