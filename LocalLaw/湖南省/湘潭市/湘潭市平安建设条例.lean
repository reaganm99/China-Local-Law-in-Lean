import Std

/- 《湘潭市平安建设条例》
湘潭市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市平安建设条例»

/- 原文
第三条　平安建设遵循总体国家安全观，坚持以人民为中心，完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，形成共建共治共享的社会治理格局。
-/

/- 社会治理原则。治理体系包括民主协商和公众参与 -/
def governance (party government consultation cooperation publicParticipation legalSupport technology : Bool) : Bool :=
  party && government && consultation && cooperation && publicParticipation && legalSupport && technology

theorem governanceNeedsPublicParticipation (a b c d e f : Bool) :
    governance a b c d false e f = false := by simp [governance]

example : governance true true true true true true true = true := by decide
example : governance true true true true false true true = false := by decide

/- 原文
第十三条　市、县（市、区）人民政府、乡（镇）人民政府、街道办事处应当对重大社会风险隐患及时挂牌督办，对引发突发事件的，做好应急响应。
-/

/- 重大社会风险隐患督办。列明的地方政府和街道办事处须及时挂牌督办重大社会风险隐患 -/
inductive RiskAuthority where
  | cityGovernment | countyLevelGovernment | townshipGovernment | streetOffice | other

def timelyListedSupervision (authority : RiskAuthority) (majorRisk : Bool) : Bool :=
  match authority with
  | .other => false
  | _ => majorRisk

theorem streetOfficeSupervisesMajorRisk :
    timelyListedSupervision .streetOffice true = true := rfl

example : timelyListedSupervision .townshipGovernment true = true := by decide
example : timelyListedSupervision .other true = false := by decide

/- 原文
第二十二条　公安、网信、文旅广体、金融监管、工业和信息化等主管部门应当按照职责加强网络监管和治理，建立健全网络综合防控体系，开展网络安全宣传教育，加强公民个人信息保护，预防和惩治网络违法犯罪行为。
网络运营者应当履行网络安全主体责任，制定网络安全应急预案，保障网络数据安全和用户信息安全，防范网络安全风险。
-/

/- 主管部门个人信息保护职责。列举的主管部门按职责加强公民个人信息保护 -/
inductive InformationAuthority where
  | publicSecurity | cyberspace | cultureTourismSports | financialRegulation | industryInformation

def personalInformationProtection (authority : InformationAuthority) (withinDuties : Bool) : Bool :=
  match authority with
  | .publicSecurity | .cyberspace | .cultureTourismSports | .financialRegulation | .industryInformation =>
    withinDuties

theorem cyberspaceAuthorityProtectsPersonalInformation :
    personalInformationProtection .cyberspace true = true := rfl

example : personalInformationProtection .financialRegulation true = true := by decide
example : personalInformationProtection .industryInformation false = false := by decide

/- 原文
第三十四条　工会、共青团、妇联、残联、工商联等群团组织和人民团体，以及消保委、商会、行业协会、民办非企业单位等，结合各自职责协助有关部门维护社会治安秩序，参与纠纷解决。
-/

/- 社会组织参与纠纷解决。群团组织、人民团体及所列其他组织结合职责参与纠纷解决 -/
inductive DisputeOrganization where
  | massOrganization | peoplesGroup | consumerCouncil | chamberOfCommerce
  | industryAssociation | privateNonEnterprise | outsideListedCategories

def participatesInDisputeResolution (organization : DisputeOrganization)
    (withinDuties : Bool) : Bool :=
  match organization with
  | .outsideListedCategories => false
  | _ => withinDuties

theorem industryAssociationParticipatesInDisputeResolution :
    participatesInDisputeResolution .industryAssociation true = true := rfl

example : participatesInDisputeResolution .consumerCouncil true = true := by decide
example : participatesInDisputeResolution .industryAssociation false = false := by decide

/- 原文
第三十八条　物业服务企业应当协助公安和其他有关部门做好其服务区域内的安全防范工作，可以根据相关单位的委托，协助开展治安巡查、居住登记、社区治理等平安建设工作，并依照物业服务合同履行维护公共秩序的职责。
-/

/- 受委托协助社区治理。物业服务企业可以根据相关单位委托协助社区治理 -/
def mayAssistCommunityGovernance (propertyServiceEnterprise entrustedByRelevantUnit : Bool) : Bool :=
  propertyServiceEnterprise && entrustedByRelevantUnit

theorem communityGovernancePermissionNeedsEntrustment (enterprise : Bool) :
    mayAssistCommunityGovernance enterprise false = false := by simp [mayAssistCommunityGovernance]

example : mayAssistCommunityGovernance true true = true := by decide
example : mayAssistCommunityGovernance true false = false := by decide

/- 原文
第四十八条　有关单位未依法履行平安建设责任，有下列情形之一的，市、县（市、区）平安建设组织协调机构根据情节轻重，分别采取通报、约谈、督办等形式进行督导，督促其限期整改。
（一）不重视平安建设，相关工作措施落实不力，本地区本系统本单位基层基础工作薄弱，治安秩序严重混乱或者社会矛盾突出的；
（二）本地区本系统本单位在较短时间内连续发生重大刑事案件、群体性事件、公共安全事件的；
（三）本地区本系统本单位发生特别重大刑事案件、群体性事件、公共安全事件的；
（四）本地区本单位平安建设工作考核评价不合格、不达标的；
（五）对群众反映强烈的社会治安重点地区和突出公共安全、治安问题等，没有采取有效措施或者出现反弹的；
（六）其他需要督促整改的情形。
-/

/- 考核评价未达标的整改程序。有关单位未依法履责并且考核评价不合格或不达标时，市、县级协调机构督促限期整改 -/
def evaluationGroundForRectification (cityOrCountyCoordinator failedLegalDuty
    evaluationUnqualified evaluationBelowStandard : Bool) : Bool :=
  cityOrCountyCoordinator && failedLegalDuty && (evaluationUnqualified || evaluationBelowStandard)

theorem evaluationGroundRequiresFailureOfDuty (authority unqualified belowStandard : Bool) :
    evaluationGroundForRectification authority false unqualified belowStandard = false := by
  simp [evaluationGroundForRectification]

example : evaluationGroundForRectification true true false true = true := by decide
example : evaluationGroundForRectification true true false false = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市平安建设条例»


/- 《湘潭市平安建设条例》
湘潭市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市平安建设条例».Extra17

/- 原文
第十七条　反恐怖主义工作领导机构成员单位、工作联系单位以及其他有关单位应当建立健全反恐怖主义工作机制和预案，组织防范技能培训和应对处置演练，开展反恐怖主义安全隐患排查和风险评估，指导落实安全防范措施，依法严厉打击暴力恐怖活动。
-/

/- 节选建制职责，核验反恐怖主义工作机制与预案。反恐怖主义工作领导机构成员单位、工作联系单位和其他有关单位应当建立健全工作机制与预案。仅核验这两项制度是否建立健全。 -/
inductive UnitRole where
  | leadershipBodyMember
  | liaisonUnit
  | otherRelevantUnit
  | outsideCoveredUnits

def administrativeFrameworkRequired (role : UnitRole) : Bool :=
  match role with
  | .outsideCoveredUnits => false
  | _ => true

def administrativeFrameworkStandardMet
    (role : UnitRole) (mechanismEstablishedAndImproved planEstablishedAndImproved : Bool) :
    Bool :=
  !administrativeFrameworkRequired role ||
    (mechanismEstablishedAndImproved && planEstablishedAndImproved)

theorem liaisonUnitNeedsBothMechanismAndPlan :
    administrativeFrameworkStandardMet .liaisonUnit true false = false := rfl

example : administrativeFrameworkStandardMet .leadershipBodyMember true true = true := rfl
example : administrativeFrameworkStandardMet .otherRelevantUnit false true = false := rfl
example : administrativeFrameworkRequired .outsideCoveredUnits = false := rfl

end LocalLaw.«湖南省».«湘潭市».«湘潭市平安建设条例».Extra17
