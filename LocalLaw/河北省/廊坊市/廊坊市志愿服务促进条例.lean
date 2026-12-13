import Std

/- 《廊坊市志愿服务促进条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2023-04-14，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市志愿服务促进条例»

/- 原文
第二十条　志愿服务组织开展志愿服务活动前应当对志愿者进行相关培训，告知在志愿服务过程中可能出现的风险。
-/

/- 志愿服务活动开始前的准备义务。志愿服务组织开展活动前应完成相关培训与风险告知。 -/
def activityPreparationComplete (trained riskDisclosed : Bool) : Bool :=
  trained && riskDisclosed

theorem PreparationRequiresTrainingAndDisclosure (trained riskDisclosed : Bool) :
    activityPreparationComplete trained riskDisclosed = true ↔
      trained = true ∧ riskDisclosed = true := by
  cases trained <;> cases riskDisclosed <;> decide

example : activityPreparationComplete true true = true := by decide
example : activityPreparationComplete true false = false := by decide
example : activityPreparationComplete false true = false := by decide

/- 原文
第三十一条　志愿服务组织应当为志愿者参与志愿服务活动提供必要的安全、卫生等防护条件，可以提供交通、食宿、通讯等保障。
-/

/- 志愿者参加志愿服务活动的防护条件。志愿服务组织应提供必要的安全、卫生等防护条件，交通、食宿、通讯等保障属可选项。 -/
def requiredProtectionProvided (safety hygiene : Bool)
    (_transport _roomAndBoard _communications : Bool) : Bool :=
  safety && hygiene

theorem RequiredProtectionIndependentOfOptionalSupport
    (safety hygiene transport roomAndBoard communications : Bool) :
    requiredProtectionProvided safety hygiene transport roomAndBoard communications =
      requiredProtectionProvided safety hygiene false false false := rfl

example : requiredProtectionProvided true true false false false = true := by decide
example : requiredProtectionProvided false true true true true = false := by decide
example : requiredProtectionProvided true false true true true = false := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市志愿服务促进条例»


/- 《廊坊市志愿服务促进条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2023-04-14，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市志愿服务促进条例».Extra30

/- 原文
第三十条　市、县（市、区）人民政府相关部门开发建设志愿服务信息系统平台，逐步实现登记注册、活动发布、供需对接、服务记录的信息化管理。
-/

/- 志愿服务信息系统建设。市、县（市、区）政府相关部门开发建设信息系统平台，逐步实现登记注册、活动发布、供需对接和服务记录的信息化。 -/
inductive PlatformLevel where
  | city | countyLevel | township
inductive PlatformFunction where
  | registration | eventPublication | matching | serviceRecords | other
def article30PlatformDuty (level : PlatformLevel) (relevantDepartment : Bool) : Bool :=
  match level with
  | .city | .countyLevel => relevantDepartment
  | .township => false
def article30InformationGoal (level : PlatformLevel) (relevantDepartment : Bool) : PlatformFunction → Bool
  | .registration | .eventPublication | .matching | .serviceRecords =>
    article30PlatformDuty level relevantDepartment
  | .other => false
theorem countyPlatformCoversMatching : article30InformationGoal .countyLevel true .matching = true := rfl
example : article30InformationGoal .city true .serviceRecords = true := rfl
example : article30InformationGoal .township true .serviceRecords = false := rfl

end LocalLaw.«河北省».«廊坊市».«廊坊市志愿服务促进条例».Extra30
