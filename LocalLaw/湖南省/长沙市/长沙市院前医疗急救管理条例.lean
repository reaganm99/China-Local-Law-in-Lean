import Std

/- 《长沙市院前医疗急救管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2015-04-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市院前医疗急救管理条例»

/- 原文
第六条　按照"统筹规划、整合资源、合理配置、提高效能"的原则，本市建立以120急救（指挥）中心和承担院前医疗急救任务的医院（以下简称急救网络医院）为主体、社会共同参与的院前医疗急救体系。
-/

/- 院前医疗急救体系的组织构成。指挥中心和承担任务的网络医院为主体，社会共同参与。体系按统筹规划、整合资源、合理配置和提高效能的原则建立。 -/
inductive SystemParticipant where
  | commandCenter | networkHospital | community

def isCoreParticipant : SystemParticipant → Bool
  | .commandCenter | .networkHospital => true
  | .community => false

def participatesInSystem : SystemParticipant → Bool
  | .commandCenter | .networkHospital | .community => true

def meetsSystemPlanningPrinciples
    (coordinatedPlanning resourcesIntegrated rationalAllocation efficiencyImproved : Bool) : Bool :=
  coordinatedPlanning && resourcesIntegrated && rationalAllocation && efficiencyImproved

theorem systemPlanningRequiresResourceIntegration (planning allocation efficiency : Bool) :
    meetsSystemPlanningPrinciples planning false allocation efficiency = false := by
  cases planning <;> rfl

example : meetsSystemPlanningPrinciples true true true true = true := by decide
example : meetsSystemPlanningPrinciples true true false true = false := by decide

theorem centerAndNetworkHospitalsAreCore :
    isCoreParticipant .commandCenter = true ∧
    isCoreParticipant .networkHospital = true ∧
    participatesInSystem .community = true := by decide

example : isCoreParticipant .networkHospital = true := by decide
example : isCoreParticipant .community = false := by decide

/- 原文
第十八条　"120"为本市行政区域内统一的院前医疗急救呼叫号码。
120急救（指挥）中心设置"120"呼叫受理系统和指挥中心，其他任何单位和个人不得设置"120"呼叫号码。
120急救体系纳入本市社会应急联动系统，与110、119、122等应急体系实现信息和资源共享。
-/

/- 统一呼叫号码及设置主体。120是行政区域内的统一院前医疗急救呼叫号码，由急救指挥中心设置呼叫受理系统和指挥中心。 -/
inductive NumberOperator where
  | commandCenter | otherOrganization | individual

def isUnifiedCallNumber (number : Nat) : Bool :=
  number == 120

def maySetUnifiedCallNumber : NumberOperator → Bool
  | .commandCenter => true
  | .otherOrganization | .individual => false

def meetsCallCenterSetupRequirement (hasCallIntake hasCommandCenter : Bool) : Bool :=
  hasCallIntake && hasCommandCenter

theorem callIntakeAloneDoesNotCompleteSetup :
    meetsCallCenterSetupRequirement true false = false := by decide

example : meetsCallCenterSetupRequirement true true = true := by decide
example : meetsCallCenterSetupRequirement false true = false := by decide

theorem otherActorsCannotSetOfficialNumber :
    maySetUnifiedCallNumber .otherOrganization = false ∧
    maySetUnifiedCallNumber .individual = false := by decide

example : isUnifiedCallNumber 120 && maySetUnifiedCallNumber .commandCenter = true := by decide
example : isUnifiedCallNumber 119 = false := by decide

/- 原文
第三十七条　院前医疗急救过程中发生的医疗纠纷，按照相关法律、法规的规定处理。
6.  附则
-/

/- 医疗纠纷处理的规范转引。院前医疗急救过程中发生的医疗纠纷按照相关法律、法规处理。 -/
def refersDisputeToRelevantLaws (duringPrehospitalCare medicalDispute : Bool) : Bool :=
  duringPrehospitalCare && medicalDispute

theorem disputeReferralRequiresBothConditions (duringPrehospitalCare medicalDispute : Bool) :
    refersDisputeToRelevantLaws duringPrehospitalCare medicalDispute = true ↔
      duringPrehospitalCare = true ∧ medicalDispute = true := by
  cases duringPrehospitalCare <;> cases medicalDispute <;> decide

example : refersDisputeToRelevantLaws true true = true := by decide
example : refersDisputeToRelevantLaws true false = false := by decide

/- 原文
第三十八条　在突发事件中，公民、法人和其他组织实施的医疗急救行为适用其他相关法律、法规。
-/

/- 突发事件中社会主体急救行为的规范转引。突发事件中公民、法人和其他组织实施的医疗急救行为适用其他相关法律、法规。 -/
inductive CivilActor where
  | citizen | legalPerson | otherOrganization

def refersCivilFirstAidToOtherLaws
    (actor : CivilActor) (duringEmergency performsFirstAid : Bool) : Bool :=
  match actor with
  | .citizen | .legalPerson | .otherOrganization => duringEmergency && performsFirstAid

theorem emergencyReferralCoversListedActors (actor : CivilActor) :
    refersCivilFirstAidToOtherLaws actor true true = true := by
  cases actor <;> decide

example : refersCivilFirstAidToOtherLaws .legalPerson true true = true := by decide
example : refersCivilFirstAidToOtherLaws .citizen false true = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市院前医疗急救管理条例»
