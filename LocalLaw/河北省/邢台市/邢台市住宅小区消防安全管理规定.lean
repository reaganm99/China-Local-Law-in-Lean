import Std

/- 《邢台市住宅小区消防安全管理规定》
邢台市人民代表大会常务委员会 · 索引公布日 2026-10-15，施行日 2026-11-09
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市住宅小区消防安全管理规定»

/- 原文
第五条　市、县级人民政府应急管理部门对本行政区域内住宅小区的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
市、县级人民政府住房和城乡建设、公安、市场监管、自然资源和规划等其他有关部门按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，在各自职责范围内做好住宅小区消防安全工作。
-/

/- 第五条监督管辖。市、县级应急管理部门对本行政区域内住宅小区的消防工作实施监督管理。 -/
inductive Level where
  | city | county | other
  deriving DecidableEq

def emergencySupervision (level : Level) (withinArea residentialCommunity : Bool) : Bool :=
  (level == .city || level == .county) && withinArea && residentialCommunity

theorem county_emergency_supervision :
    emergencySupervision .county true true = true := by decide

example : emergencySupervision .city true true = true := by decide
example : emergencySupervision .county false true = false := by decide

/- 原文
第九条　实行物业管理的住宅小区，物业服务人应当依法依约对管理区域内的共用消防设施进行维护管理，提供消防安全防范服务。物业服务人包括物业服务企业和其他管理人。
未实行物业管理的住宅小区，应当明确各方消防安全责任，并确定责任人对共用疏散通道、安全出口、建筑消防设施和消防车通道进行统一管理。
-/

/- 第九条责任归属。实行物业管理时由物业服务人承担规定职责，其他管理人也可属物业服务人。未实行物业管理时应明确各方责任并确定责任人。 -/
inductive ResponsibleParty where
  | serviceEnterprise | otherManager | designatedPerson
  deriving DecidableEq

def requiredRole (managedByPropertyService : Bool) (role : ResponsibleParty) : Bool :=
  if managedByPropertyService then role != .designatedPerson
  else role == .designatedPerson

theorem unmanaged_requires_designation :
    requiredRole false .designatedPerson = true := by decide

example : requiredRole true .otherManager = true := by decide
example : requiredRole false .serviceEnterprise = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市住宅小区消防安全管理规定»
