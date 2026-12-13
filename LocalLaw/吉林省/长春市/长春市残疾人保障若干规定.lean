import Std

/- 《长春市残疾人保障若干规定》
长春市人民代表大会常务委员会 · 索引公布日 2015-03-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
-/

namespace LocalLaw.«吉林省».«长春市».«长春市残疾人保障若干规定»

/- 原文
第六条　市、县（市)区人民政府应当有计划地开展残疾预防工作，建立残疾儿童随报及早预防、早筛查、早治疗、早康复的工作机制。
针对遗传、疾病、药物、事故、灾害、环境污染和其他致残因素，组织社会力量，采取措施，预防残疾的发生和发展。
-/

/- 残疾预防工作中的政府规划责任。市、县（市）区人民政府应有计划地开展残疾预防工作，并针对致残因素组织社会力量采取预防措施 -/
inductive PreventionActor where
  | cityGovernment | countyGovernment | districtGovernment | socialOrganization

def owesPlannedPrevention : PreventionActor → Bool
  | .cityGovernment | .countyGovernment | .districtGovernment => true
  | .socialOrganization => false

theorem countyGovernmentPlansPrevention :
    owesPlannedPrevention .countyGovernment = true := rfl

example : owesPlannedPrevention .districtGovernment = true := rfl
example : owesPlannedPrevention .socialOrganization = false := rfl

def preventionAdministrationSatisfied (actor : PreventionActor)
    (plannedWork socialForcesOrganized preventionMeasuresAdopted : Bool) : Bool :=
  !owesPlannedPrevention actor ||
    (plannedWork && socialForcesOrganized && preventionMeasuresAdopted)

example : preventionAdministrationSatisfied .cityGovernment true true true = true := rfl
example : preventionAdministrationSatisfied .cityGovernment true false true = false := rfl

/- 原文
第七条　市、县（市)区人民政府应当建立和完善残疾人康复服务体系，将残疾人康复纳入社会保障制度、基本医疗卫生和基层医疗卫生服务范围，并为残疾人康复提供下列救助和服务：
（一）将符合规定的残疾人康复医疗项目纳入城镇职工基本医疗保险、城镇居民基本医疗保险和新型农村合作医疗制度保障范围，并依托各类专业机构完善残疾人医疗康复服务体系；
（二）对为贫困残疾人提供康复训练的机构给予补贴；
（三）对贫困残疾人辅助器具适配、假肢安装或者更换给予补贴；
（四）对六周岁以下残疾儿童抢救性治疗和康复费用给予全额补贴。对六周岁以上家庭贫困残疾儿童的抢救性治疗和康复费用给予适当补贴；
（五）享受公共财政支持的康复机构，对接受康复训练的农村"五保"供养对象中的残疾人和享受城乡最低生活保障的残疾人，免收康复训练费；
（六）城乡基本医疗卫生服务机构，免费为残疾人提供康复指导服务；
（七）法律、法规规定的其他救助和服务事项。
-/

/- 康复机构补贴及康复训练费减免、辅助器具补贴及免费指导。财政支持的康复机构对接受训练且享受五保供养或城乡低保的残疾人免收训练费。为贫困残疾人提供康复训练的机构享有补贴。贫困残疾人符合条件可获得辅助器具补贴。城乡基本医疗卫生服务机构免费提供康复指导 -/
def trainingFeeWaived
    (publiclyFunded disabled receivingTraining fiveGuarantees minimumIncome : Bool) : Bool :=
  publiclyFunded && disabled && receivingTraining && (fiveGuarantees || minimumIncome)

def trainingProviderSubsidized (providesTraining servesPoorDisabledPeople : Bool) : Bool :=
  providesTraining && servesPoorDisabledPeople

theorem fiveGuaranteesTrainingWaiver :
    trainingFeeWaived true true true true false = true := rfl

example : trainingFeeWaived true true true false true = true := rfl
example : trainingFeeWaived false true true true true = false := rfl
example : trainingProviderSubsidized true true = true := rfl

inductive DeviceSupport where
  | deviceFitting | prosthesisInstallation | prosthesisReplacement | other

def deviceSubsidyEligible (disabled livingInPoverty : Bool) : DeviceSupport → Bool
  | .deviceFitting | .prosthesisInstallation | .prosthesisReplacement =>
    disabled && livingInPoverty
  | .other => false

def freeGuidanceDuty (basicHealthServiceProvider disabled : Bool) : Bool :=
  basicHealthServiceProvider && disabled

example : deviceSubsidyEligible true true .prosthesisReplacement = true := rfl
example : deviceSubsidyEligible false true .prosthesisReplacement = false := rfl
example : freeGuidanceDuty true true = true := rfl
example : freeGuidanceDuty false true = false := rfl

/- 原文
第八条　市、县（市)区人民政府应当对残疾人参加城镇居民基本医疗保险或者新型农村合作医疗的费用给予补贴。
低保残疾人、农村"五保"残疾人、重度残疾人、低保边缘残疾人参加城镇居民基本医疗保险或者新型农村合作医疗的费用，由当地人民政府全额承担。对经医疗保险报销后承担医疗费仍有困难的，市、县（市)区人民政府按照有关规定给予救助。
-/

/- 残疾人参保补贴与报销后困难救助。为参加条款明列制度的残疾人补贴。四类残疾人由当地政府全额承担参保费用。报销后仍有困难的按有关规定救助 -/
inductive InsuranceScheme where
  | urbanResident | ruralCooperative | other

def participationSubsidy (disabled : Bool) : InsuranceScheme → Bool
  | .urbanResident | .ruralCooperative => disabled
  | .other => false

def fullContributionCoverage (disabled : Bool) (scheme : InsuranceScheme)
    (minimumIncome fiveGuarantees severe nearMinimumIncome : Bool) : Bool :=
  participationSubsidy disabled scheme &&
    (minimumIncome || fiveGuarantees || severe || nearMinimumIncome)

def postReimbursementAid (difficulty meetsApplicableRules : Bool) : Bool :=
  difficulty && meetsApplicableRules

theorem severeDisabilityContributionCovered :
    fullContributionCoverage true .urbanResident false false true false = true := rfl

example : fullContributionCoverage true .other true true true true = false := rfl
example : participationSubsidy true .ruralCooperative = true := rfl
example : postReimbursementAid true true = true := rfl
example : postReimbursementAid false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市残疾人保障若干规定»
