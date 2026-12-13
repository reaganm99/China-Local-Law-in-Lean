import Std

/- 《绵阳市文明行为促进条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市文明行为促进条例»

/- 原文
第三条　本市文明行为促进工作实行党委统一领导、政府组织实施、社会协同推进、公众共同参与的工作机制，坚持德治、法治、自治相结合，形成共建、共治、共享的工作格局。
-/

/- 工作机制。党委统一领导、政府组织实施、社会协同推进、公众共同参与构成工作机制 -/
def civicWorkMechanism (partyLeadership governmentImplementation
    societalCoordination publicParticipation : Bool) : Bool :=
  partyLeadership && governmentImplementation && societalCoordination && publicParticipation

theorem civicMechanismNeedsPublicParticipation :
    civicWorkMechanism true true true false = false := by decide

example : civicWorkMechanism true true true true = true := by decide
example : civicWorkMechanism false true true true = false := by decide

/- 原文
第四条　市、县（市、区）精神文明建设委员会统筹推进本行政区域内的文明行为促进工作。
市、县（市、区）精神文明建设办事机构具体负责本行政区域内文明行为促进工作的规划实施、指导协调、督促检查等。
-/

/- 委员会与办事机构分工。委员会统筹推进，办事机构负责规划实施、指导协调、督促检查 -/
inductive CivicFunction where
  | overallCoordination | planningAndImplementation | guidance | inspection

def assignedToCivicOffice : CivicFunction → Bool
  | .overallCoordination => false
  | .planningAndImplementation | .guidance | .inspection => true

theorem inspectionAssignedToCivicOffice :
    assignedToCivicOffice .inspection = true := by decide

example : assignedToCivicOffice .guidance = true := by decide
example : assignedToCivicOffice .overallCoordination = false := by decide

/- 原文
第九条　参加社会公益活动，倡导和鼓励下列行为：
（一）尊崇英烈，拥军优属；
（二）见义勇为，抢险救灾；
（三）乐于助人，为他人提供力所能及的帮助；
（四）无偿献血；
（五）扶贫济困、服务社区、保护环境等学雷锋志愿服务活动；
（六）关爱失独家庭、留守儿童、空巢老人和残障人士等特殊群体；
（七）普及科学知识，传播科学思想和科学方法；
（八）其他公益行为。
-/

/- 社会公益倡导。倡导志愿服务中的扶贫济困、服务社区和环境保护 -/
inductive CivicActivity where
  | povertyRelief | communityService | environmentProtection | scienceOutreach

def listedVolunteerExample : CivicActivity → Bool
  | .povertyRelief | .communityService | .environmentProtection => true
  | .scienceOutreach => false

theorem communityServiceListed : listedVolunteerExample .communityService = true := by decide

example : listedVolunteerExample .environmentProtection = true := by decide
example : listedVolunteerExample .scienceOutreach = false := by decide

/- 原文
第十三条　维护公共卫生，遵守下列规范：
（一）维护公共场所干净、整洁，爱护和合理使用环境卫生设施；
（二）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有传染性呼吸道疾病时佩戴口罩；
（三）依法配合相关单位开展检验检测、隔离治疗等措施和流行病学调查，如实提供有关情况；
（四）文明如厕，保持公厕卫生；
（五）其他维护公共卫生的文明行为规范。
-/

/- 公共场所环境卫生。维护公共场所整洁，爱护并合理使用环卫设施，保持公厕卫生 -/
def civicPublicSanitation (spaceClean facilitiesProtected properUse toiletsClean : Bool) :
    Bool :=
  spaceClean && facilitiesProtected && properUse && toiletsClean

theorem facilitiesMustBeCaredFor :
    civicPublicSanitation true false true true = false := by decide

example : civicPublicSanitation true true true true = true := by decide
example : civicPublicSanitation true true true false = false := by decide

/- 原文
第四十七条　本条例自2021年6月1日起施行。
-/

/- 施行日期。按末条原文从2021年6月1日起施行，以有效日历日期为输入 -/
def civicCommencementReached (year month day : Nat) : Bool :=
  decide (20210601 ≤ year * 10000 + month * 100 + day)

theorem civicCommencementBoundary :
    civicCommencementReached 2021 6 1 = true ∧
    civicCommencementReached 2021 5 31 = false := by decide

example : civicCommencementReached 2021 7 1 = true := by decide
example : civicCommencementReached 2020 12 31 = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市文明行为促进条例»
