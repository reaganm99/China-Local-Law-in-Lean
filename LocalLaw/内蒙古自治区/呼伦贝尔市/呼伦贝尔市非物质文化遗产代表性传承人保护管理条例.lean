import Std

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市非物质文化遗产代表性传承人保护管理条例»

/- 原文
第三条　非物质文化遗产代表性传承人的保护管理工作，坚持党委领导、政府负责、部门协同、社会参与、保护为主、传承发展的原则。
-/

/- 第三条保护管理工作的原则。用六项条件共同描述对工作原则的满足。 -/
def followsManagementPrinciples (partyLeadership governmentResponsibility
    departmentCoordination publicParticipation protectionPriority transmissionDevelopment : Bool) :
    Bool :=
  partyLeadership && governmentResponsibility && departmentCoordination &&
    publicParticipation && protectionPriority && transmissionDevelopment

theorem coordinationRequired (leadership responsibility participation priority development : Bool) :
    followsManagementPrinciples leadership responsibility false participation priority development =
      false := by
  simp [followsManagementPrinciples]

example : followsManagementPrinciples true true true true true true = true := by decide
example : followsManagementPrinciples true true true false true true = false := by decide

/- 原文
第二十四条　因身体健康状况等客观原因丧失传承、传播实践能力，本人提出申请终止传承活动的，经市、旗（市、区）人民政府文化主管部门核实后，保留其市级、旗（市、区）级非物质文化遗产代表性传承人称号，传习补助经费自核实年度次年起终止支付。
-/

/- 第二十四条终止传承活动后的称号及补助。客观原因导致丧失传承、传播实践能力、本人申请和主管部门核实均满足时，保留称号并于核实次年起停付补助。 -/
def retainsTitle (lostCapacity applied verified : Bool) : Bool :=
  lostCapacity && applied && verified

def subsidyStops (lostCapacity applied verified : Bool) (verificationYear year : Nat) : Bool :=
  retainsTitle lostCapacity applied verified && decide (verificationYear + 1 ≤ year)

theorem stopsFromFollowingYear (verificationYear year : Nat)
    (h : verificationYear + 1 ≤ year) :
    subsidyStops true true true verificationYear year = true := by
  simp [subsidyStops, retainsTitle, h]

example : subsidyStops true true true 2025 2026 = true := by decide
example : subsidyStops true true true 2025 2025 = false := by decide
example : subsidyStops true false true 2025 2026 = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市非物质文化遗产代表性传承人保护管理条例»
