import Std

/- 《焦作市养老服务促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2022-11-03，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市养老服务促进条例»

/- 原文
第六条　市、县（市）人民政府民政部门应当会同自然资源和规划、发展改革等部门，根据老年人口分布、公共服务资源、养老服务需求等因素，编制养老服务设施专项规划，报同级人民政府批准后组织实施。
养老服务设施专项规划应当符合国民经济和社会发展规划、国土空间总体规划，明确养老服务设施的总体布局、用地规模、建设标准和规范要求等内容。
-/

/- 养老服务设施专项规划的内容及实施。专项规划须符合两项上位规划，并明确总体布局、用地规模、建设标准及规范要求。经同级政府批准后组织实施。 -/
def specialPlanReady (economic spatial layout land standards specifications approved : Bool) : Bool :=
  economic && spatial && layout && land && standards && specifications && approved

theorem specialPlanCannotProceedUnapproved (economic spatial layout land standards specifications : Bool) :
    specialPlanReady economic spatial layout land standards specifications false = false := by
  simp [specialPlanReady]

example : specialPlanReady true true true true true true true = true := by decide
example : specialPlanReady true false true true true true true = false := by decide

/- 原文
第二十七条　市、县（市）、区人民政府应当建立完善养老服务联席会议制度，定期分析养老服务发展状况，研究推进养老服务改革发展的各项政策措施，协调解决推进养老服务工作中的重点难点问题，讨论确定养老服务年度重点工作并督促落实。
-/

/- 养老服务联席会议制度。联席会议制度包括定期分析发展状况、研究政策措施、协调重点难点、讨论确定年度重点并督促落实。 -/
def meetingDutiesMet (review research coordinate setPriorities followThrough : Bool) : Bool :=
  review && research && coordinate && setPriorities && followThrough

theorem annualPrioritiesNeedFollowThrough (review research coordinate : Bool) :
    meetingDutiesMet review research coordinate true false = false := by
  simp [meetingDutiesMet]

example : meetingDutiesMet true true true true true = true := by decide
example : meetingDutiesMet true true false true true = false := by decide

end LocalLaw.«河南省».«焦作市».«焦作市养老服务促进条例»


/- 《焦作市养老服务促进条例》
焦作市人民代表大会常务委员会 · 索引公布日 2022-11-03，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa
-/

namespace LocalLaw.«河南省».«焦作市».«焦作市养老服务促进条例».Extra20

/- 原文
第二十条　承担基本公共卫生服务项目的基层医疗卫生机构应当为老年人提供下列服务：
（一）加强老年人健康管理，建立个人健康档案，为老年人提供定期免费体检、健康评估、医疗咨询、疾病防治等服务；
（二）完善基层用药管理制度，保证基层医疗卫生机构药品配备，为老年人治疗用药提供方便；
（三）健全家庭医生签约制度，为患常见病、慢性病的老年人提供跟踪防治服务，为行动不便的老年人提供上门巡诊服务；
（四）法律、法规规定的其他公共卫生服务。
-/

/- 第一项个人健康档案部分。承担基本公共卫生服务项目的基层医疗卫生机构应为老年人建立个人健康档案。 -/
def elderlyHealthRecord (primaryInstitutionWithBasicPublicHealthProject : Bool) ( olderPerson : Bool) ( createPersonalRecord : Bool) : Bool :=
  !(primaryInstitutionWithBasicPublicHealthProject && olderPerson) || createPersonalRecord

theorem elderlyHealthRecord_when_applicable (createPersonalRecord : Bool) :
    elderlyHealthRecord true true createPersonalRecord = true ↔ createPersonalRecord = true := by
  rfl

example : elderlyHealthRecord true true true = true := by decide
example : elderlyHealthRecord true true false = false := by decide
example : elderlyHealthRecord true false false = true := by decide

end LocalLaw.«河南省».«焦作市».«焦作市养老服务促进条例».Extra20
