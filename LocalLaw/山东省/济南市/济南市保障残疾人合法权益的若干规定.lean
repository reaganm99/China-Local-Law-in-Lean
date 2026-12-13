import Std

/- 《济南市保障残疾人合法权益的若干规定》
济南市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
-/

namespace LocalLaw.«山东省».«济南市».«济南市保障残疾人合法权益的若干规定»

/- 原文
第二十八条　卫生健康、教育、公安等部门和残疾人联合会，通过组织设立心理咨询服务室、心理咨询热线、引入专兼职心理工作者等方式，为残疾人及其家庭成员提供心理辅导、情绪疏解等心理健康服务。
-/

/- 服务主体和渠道。所列部门残联以服务室、热线或工作者方式服务残疾人及家庭。 -/
def disabilityPsychologicalSupport28 (healthEducationPolice disabilityFederation disabledPerson familyMember serviceRoom hotline specialistWorkers : Bool) : Bool := (healthEducationPolice || disabilityFederation) && (disabledPerson || familyMember) && (serviceRoom || hotline || specialistWorkers)
theorem disabilityPsychologicalSupport28Positive : disabilityPsychologicalSupport28 false true false true false true false = true := rfl
example : disabilityPsychologicalSupport28 false true false true false true false = true := rfl
example : disabilityPsychologicalSupport28 false false false true false true false = false := rfl

end LocalLaw.«山东省».«济南市».«济南市保障残疾人合法权益的若干规定»
