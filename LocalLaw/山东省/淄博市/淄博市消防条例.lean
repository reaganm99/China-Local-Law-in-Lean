import Std

/- 《淄博市消防条例》
淄博市人民代表大会常务委员会 · 索引公布日 2012-06-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市消防条例»

/- 原文
第八条　各级人民政府及相关部门主要负责人是本行政区域、本部门消防安全第一责任人，对消防安全工作负领导责任；分管负责人对消防安全工作负直接领导责任。
-/

/- 各级政府及相关部门领导责任。主要负责人为消防安全第一责任人并负领导责任，分管负责人负直接领导责任 -/
inductive FireLeadershipRole where
  | principal | supervising | other

inductive FireLeadershipDuty where
  | firstAndLeadership | directLeadership | unspecified
  deriving DecidableEq

def fireLeadershipDuty (governmentOrRelevantDepartment : Bool)
    (role : FireLeadershipRole) : FireLeadershipDuty :=
  if governmentOrRelevantDepartment then
    match role with
    | .principal => .firstAndLeadership
    | .supervising => .directLeadership
    | .other => .unspecified
  else .unspecified

theorem supervisingOfficialBearsDirectLeadershipResponsibility :
    fireLeadershipDuty true .supervising = .directLeadership := by decide

example : fireLeadershipDuty true .principal = .firstAndLeadership := by decide
example : fireLeadershipDuty false .principal = .unspecified := by decide

/- 原文
第二十七条　建设工程施工现场的消防安全管理由施工单位负责，建设单位协助。
-/

/- 施工现场管理分工。施工单位负责建设工程施工现场消防安全管理，建设单位协助 -/
inductive ConstructionParty where
  | contractor | projectOwner

inductive SiteFireDuty where
  | manage | assist | unspecified
  deriving DecidableEq

def siteFireDuty (constructionSite : Bool) (party : ConstructionParty) : SiteFireDuty :=
  if constructionSite then
    match party with
    | .contractor => .manage
    | .projectOwner => .assist
  else .unspecified

theorem contractorManagesConstructionSiteFireSafety :
    siteFireDuty true .contractor = .manage := by decide

example : siteFireDuty true .projectOwner = .assist := by decide
example : siteFireDuty false .contractor = .unspecified := by decide

end LocalLaw.«山东省».«淄博市».«淄博市消防条例»
