import Std

/- 《辽宁省消防条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2022-07-27，施行日 2022-11-09
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省消防条例»

/- 原文
第九条　消防救援机构应当依法履行下列消防安全职责：
（一）开展公众聚集场所投入使用、营业前的消防安全检查；
（二）实施消防监督检查，查处消防安全违法行为；
（三）组织消防安全培训，指导消防救援队伍建设；
（四）对消防技术服务机构、消防产品进行监督管理；
（五）组织灭火救援和依照国家规定参加其他应急救援工作；
（六）调查火灾事故，统计火灾损失；
（七）法律、法规规定的其他工作职责。
-/

/- 第三项和第六项。本条将组织培训、指导队伍建设、调查火灾事故与统计损失列为消防救援机构职责。 -/
def fulfillsInvestigationAndStatistics (investigated countedLosses : Bool) : Bool :=
  investigated && countedLosses

theorem investigationDutyRequiresLossStatistics (investigated : Bool) :
    fulfillsInvestigationAndStatistics investigated false = false := by
  simp [fulfillsInvestigationAndStatistics]

example : fulfillsInvestigationAndStatistics true true = true := by decide
example : fulfillsInvestigationAndStatistics true false = false := by decide

/- 原文
第十一条　公安机关应当依法履行下列消防安全职责：
（一）查处职权范围内的消防安全违法行为；
（二）协助维护消防救援现场秩序，协助保护火灾事故现场；
（三）参与火灾事故调查处理工作；
（四）法律、法规规定的其他工作职责。
公安派出所按照国务院公安部门消防监督检查的有关规定，负责日常消防监督检查，开展消防宣传教育。
-/

/- 第一款第一项。公安机关依法查处职权范围内的消防安全违法行为。 -/
def publicSecurityEnforcementDuty (fireSafetyViolation withinAuthority : Bool) : Bool :=
  fireSafetyViolation && withinAuthority

theorem publicSecurityEnforcementRequiresAuthority
    (fireSafetyViolation withinAuthority : Bool)
    (duty : publicSecurityEnforcementDuty fireSafetyViolation withinAuthority = true) :
    withinAuthority = true := by
  cases withinAuthority <;> simp_all [publicSecurityEnforcementDuty]

example : publicSecurityEnforcementDuty true true = true := by decide
example : publicSecurityEnforcementDuty true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省消防条例»
