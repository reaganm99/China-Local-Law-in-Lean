import Std

/- 《齐齐哈尔市住宅物业管理条例》
齐齐哈尔市人民代表大会常务委员会 · 索引公布日 2024-07-01，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市住宅物业管理条例»

/- 原文
第五条　物业管理实行联席会议制度。物业管理联席会议应当由市、县（市）区物业行政主管部门、街道办事处、乡镇人民政府负责召集，社区（村）党组织、居（村）民委员会、公安派出所、物业服务人、业主委员会或者物业管理委员会、有关行政主管部门、专业经营单位等参加。
物业管理联席会议主要协调下列事项：
（一）业主委员会或者物业管理委员会、有关部门不依法履行职责的情况；
（二）物业服务人减少服务内容、降低服务质量，或者在履行退出程序时出现的问题；
（三）物业管理区域内的突发事件；
（四）物业管理与社区管理的衔接和配合；
（五）需要协调的其他物业管理事项。
物业服务人包括物业服务企业和其他管理人。
-/

/- 物业管理联席会议的召集主体。市、县（市）区物业行政主管部门、街道办事处和乡镇政府负责召集物业管理联席会议。 -/
inductive MeetingParticipant where
  | municipalPropertyAuthority | countyPropertyAuthority | streetOffice
  | townshipGovernment | ownersCommittee | propertyServiceProvider

def convenesJointMeeting : MeetingParticipant → Bool
  | .municipalPropertyAuthority | .countyPropertyAuthority
  | .streetOffice | .townshipGovernment => true
  | _ => false

theorem streetOfficeConvenesJointMeeting : convenesJointMeeting .streetOffice = true := by decide

example : convenesJointMeeting .townshipGovernment = true := by decide
example : convenesJointMeeting .ownersCommittee = false := by decide

/- 原文
第二十三条　业主或者物业使用人长期空置物业的，应当告知物业服务人，与其就专有部分的维修、养护、管理等事项进行协商约定，并在出行前与回归后，通知燃气经营单位入户安全检查。
-/

/- 长期空置时告知物业服务人及协商。业主或使用人长期空置物业时须告知物业服务人，并就专有部分的维修、养护、管理等事项协商约定。 -/
def vacancyPropertyManagementRequirementsMet
    (longVacant providerNotified privateAreaAgreement : Bool) : Bool :=
  !longVacant || (providerNotified && privateAreaAgreement)

theorem noticeAloneInsufficientForLongVacancy :
    vacancyPropertyManagementRequirementsMet true true false = false := by decide

example : vacancyPropertyManagementRequirementsMet true true true = true := by decide
example : vacancyPropertyManagementRequirementsMet true false true = false := by decide

/- 原文
第三十三条　本条例自2024年8月1日起施行。2018年11月27日齐齐哈尔市第十六届人民代表大会常务委员会第十八次会议通过的《齐齐哈尔市物业管理条例》同时废止。
-/

/- 施行日。本条例自2024年8月1日起施行，2018年11月27日通过的旧条例同时废止。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencementReached (dateCode : Nat) : Bool := 20240801 ≤ dateCode

def previousOrdinanceRepealReached (dateCode : Nat) : Bool := 20240801 ≤ dateCode

theorem commencementAndRepealShareBoundary :
    commencementReached 20240801 = true ∧ previousOrdinanceRepealReached 20240801 = true := by decide

example : commencementReached 20240731 = false := by decide
example : previousOrdinanceRepealReached 20240731 = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市住宅物业管理条例»
