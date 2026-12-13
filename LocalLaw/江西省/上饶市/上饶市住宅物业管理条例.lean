import Std

/- 《上饶市住宅物业管理条例》
上饶市人民代表大会常务委员会 · 索引公布日 2024-06-19，施行日 2024-06-19
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市住宅物业管理条例»

/- 原文
第七十二条　市、县（市、区）人民政府应当建立物业管理联席会议制度，召集住房和城乡建设、城市管理、公安等部门，街道办事处（乡镇人民政府）、居（村）民委员会、业主委员会、业主代表和物业服务企业等方面的代表召开物业管理联席会议，研究解决物业管理工作中的下列重大问题：
（一）业主委员会未依法履行职责的问题；
（二）业主委员会换届过程中出现的问题；
（三）履行物业服务合同中出现的重大问题；
（四）物业服务企业在退出和交接过程中出现的问题；
（五）物业管理与相关专业经营单位协调和配合的问题；
（六）需要协调解决的其他物业管理问题。
-/

/- 物业管理联席会议所处理的重大问题。市、县（市、区）政府建立联席会议制度。本模型列明会议研究解决的重大问题，包括需要协调解决的其他物业管理问题 -/
def propertyMeetingScope
    (isMajor committeeDuty committeeElection contract handover serviceProvider otherCoordination : Bool) : Bool :=
  isMajor && (committeeDuty || committeeElection || contract || handover || serviceProvider || otherCoordination)

theorem contractOrHandoverIssueInMeetingScope
    (duty election contract handover provider other : Bool)
    (issue : contract = true ∨ handover = true) :
    propertyMeetingScope true duty election contract handover provider other = true := by
  rcases issue with h | h <;> simp [propertyMeetingScope, h]

example : propertyMeetingScope true false false false false false true = true := by decide
example : propertyMeetingScope false false false true false false false = false := by decide

/- 原文
第八十六条　上饶经济技术开发区、三清山风景名胜区和上饶高铁经济试验区的管理机构在辖区范围内履行对物业管理活动的监督管理职责。
-/

/- 三个指定区域内物业管理监督。三个指定区域的管理机构在各自辖区内承担物业管理活动的监督管理职责 -/
inductive PropertyOversightArea where
  | economicDevelopment
  | sanqingMountain
  | highSpeedRailEconomicPilot
  deriving DecidableEq

def areaAgencyHasOversight
    (agencyArea activityArea : PropertyOversightArea) (propertyManagementActivity : Bool) : Bool :=
  decide (agencyArea = activityArea) && propertyManagementActivity

theorem jurisdictionAloneDoesNotTriggerArticle86 (area : PropertyOversightArea) :
    areaAgencyHasOversight area area false = false := by simp [areaAgencyHasOversight]

example : areaAgencyHasOversight .sanqingMountain .sanqingMountain true = true := by decide
example : areaAgencyHasOversight .economicDevelopment .sanqingMountain true = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市住宅物业管理条例»
