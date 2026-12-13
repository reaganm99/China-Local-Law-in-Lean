import Std

/- 《石家庄市医疗卫生设施规划建设管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市医疗卫生设施规划建设管理条例»

/- 原文
第五条　任何单位和个人有权举报违反医疗卫生设施规划、建设和管理的行为，相关部门应当及时受理并组织查处。
-/

/- 举报受理与查处。对违反医疗卫生设施规划、建设和管理行为的举报，相关部门应及时受理并组织查处 -/
def reportResponseComplete (timelyAcceptance investigationOrganized : Bool) : Bool :=
  timelyAcceptance && investigationOrganized

theorem timelyAcceptanceAloneInsufficient :
    reportResponseComplete true false = false := by decide

example : reportResponseComplete true true = true := by decide
example : reportResponseComplete false true = false := by decide

/- 原文
第八条　编制医疗卫生设施规划，应当充分调查研究，综合考虑规划行政区域内的城乡发展、人口居住状况、医疗需求等因素，合理规划医疗卫生资源的分配和布局。
-/

/- 规划编制中的调查与列举因素。编制规划应充分调查研究，并综合考虑城乡发展、人口居住状况、医疗需求等因素 -/
def planningResearchAndFactors
    (research development residentialConditions demand : Bool) : Bool :=
  research && development && residentialConditions && demand

theorem planningRequiresDemandConsideration
    (research development residentialConditions : Bool) :
    planningResearchAndFactors research development residentialConditions false = false := by
  cases research <;> cases development <;> cases residentialConditions <;> decide

example : planningResearchAndFactors true true true true = true := by decide
example : planningResearchAndFactors false true true true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市医疗卫生设施规划建设管理条例»


/- 《石家庄市医疗卫生设施规划建设管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市医疗卫生设施规划建设管理条例».Extra18

/- 原文
第十八条　建设医疗卫生设施应当远离下列场所和设施：
（一）易燃易爆、剧毒、腐蚀性等危险化学品生产、储存、使用、经营场所或者设施；
（二）饲养、屠宰畜禽等场所或者设施；
（三）废弃物收集、储存、处理场所或者设施；
（四）高污染、高噪音的生产、加工、经营场所或者设施；
（五）其他可能危害医疗卫生设施安全或环境的场所或者设施。
-/

/- 医疗卫生项目的避让义务。医疗卫生设施建设应远离条列存在安全卫生或环境影响的场所 -/
def healthFacilitySitingSeparation (healthFacilityProject hazardousChemicalSite livestockSite wasteFacility highPollutionOrNoise otherEligibleHazard : Bool) : Bool :=
  healthFacilityProject && (hazardousChemicalSite || livestockSite || wasteFacility || highPollutionOrNoise || otherEligibleHazard)

theorem healthFacilitySitingSeparationBoundary :
    healthFacilitySitingSeparation true true true true true true = true ∧ healthFacilitySitingSeparation false true true true true true = false := by decide

example : healthFacilitySitingSeparation true true true true true true = true := by decide
example : healthFacilitySitingSeparation false true true true true true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市医疗卫生设施规划建设管理条例».Extra18
