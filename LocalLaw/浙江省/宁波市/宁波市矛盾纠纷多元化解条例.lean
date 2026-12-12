import Std

/- 《宁波市矛盾纠纷多元化解条例》
宁波市人民代表大会常务委员会 · 索引公布日 2025-04-08，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市矛盾纠纷多元化解条例»

/- 原文
第二十一条　具有行政调解职责的行政机关应当规范行政调解程序，可以设立行政调解组织，在司法行政部门指导下建立并公开行政调解事项清单，明确依法可以调解的纠纷范围，化解相关行政争议和民事纠纷。
-/

/- 行政调解事项清单程序。具有行政调解职责的行政机关应当在司法行政部门指导下建立并公开行政调解事项清单。 -/
def administrativeMediationListDutyUnmet
    (hasMediationDuty guided listEstablished listPublished : Bool) : Bool :=
  hasMediationDuty && !(guided && listEstablished && listPublished)

theorem unpublishedListLeavesDutyUnmet :
    administrativeMediationListDutyUnmet true true true false = true := by decide

example : administrativeMediationListDutyUnmet true false true true = true := by decide
example : administrativeMediationListDutyUnmet true true true true = false := by decide
example : administrativeMediationListDutyUnmet false false false false = false := by decide

/- 原文
第二十八条　人民检察院在办理案件过程中，对符合和解法定条件或者依法可以调解的案件，可以引导当事人通过和解或者调解方式化解，必要时可以组织召开听证会，邀请相关组织、人员参与，促成矛盾纠纷化解。
人民检察院依法通过提出检察建议、支持起诉、提起诉讼等方式履行公益诉讼职能，预防和化解矛盾纠纷。
-/

/- 人民检察院办理案件时引导当事人和解或者调解。办理案件过程中，符合和解法定条件或者依法可以调解的案件，可以引导当事人通过相应方式化解。 -/
def mayGuideResolution (handlingCase legallyEligibleForSettlement legallyMediable : Bool) :
    Bool :=
  handlingCase && (legallyEligibleForSettlement || legallyMediable)

theorem mediationAloneCanQualifyDuringCaseHandling :
    mayGuideResolution true false true = true := by decide

example : mayGuideResolution true true false = true := by decide
example : mayGuideResolution true false false = false := by decide
example : mayGuideResolution false true true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市矛盾纠纷多元化解条例»
