import Std

/- 《黑河市网格化管理服务条例》
黑河市人民代表大会常务委员会 · 索引公布日 2023-05-09，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市网格化管理服务条例»

/- 原文
第十四条　网格管理服务工作主要包括下列事项：
（一）宣传党的方针政策、法律法规以及居民公约、村规民约，弘扬社会主义核心价值观，倡导社会文明风尚；
（二）采集、录入网格内人、地、物、事、组织等基础数据、动态信息；
（三）通过走访巡查等方式，了解收集社情民意，反映群众诉求；
（四）排查、上报网格内各类矛盾纠纷，并协助有关部门和组织做好矛盾预防和化解工作；
（五）配合有关部门做好网格内社会治安防控、公共安全隐患排查，协助开展反间谍、反邪教等安全防范，协助开展公共卫生、自然灾害等突发事件预防处置；
（六）排查走访网格内弱势群体和特殊人群，并协同有关部门和组织开展心理疏导、救助和帮扶；
（七）为网格内居(村)民提供劳动就业、社会保险、社会救助、社会福利、卫生健康等事项的咨询、引导等服务；
（八）通过网格管理服务信息系统数据，分析研判本辖区社会治理态势，为党委政府决策提供参考；
（九）协助开展网格内民族团结进步、平安建设和文明实践创建等活动；
（十）其他管理服务事项。
-/

/- 网格管理服务的普通行政事项。列举宣传倡导、基础信息维护、反映民意、纠纷协调、救助帮扶、就业社保等咨询、治理决策参考、民族团结和文明实践协助。按事项内容分类，保留其他管理服务事项的开放性 -/
inductive GridServiceActivity where
  | publicizePoliciesLawsAndCommunityRules
  | maintainGridBasicAndDynamicInformation
  | gatherCommunityViews
  | relayResidentsRequests
  | reportDisputes
  | assistDisputeResolution
  | coordinateReliefAndSupport
  | adviseOnEmploymentSocialInsuranceReliefOrWelfare
  | analyzeGovernanceForDecisionSupport
  | assistEthnicUnityOrCivilPractice
  | otherGridManagementOrService
  | independentlyIssuePlanningPermit
  deriving DecidableEq

def gridServiceArticle14Item : GridServiceActivity → Option Nat
  | .publicizePoliciesLawsAndCommunityRules => some 1
  | .maintainGridBasicAndDynamicInformation => some 2
  | .gatherCommunityViews | .relayResidentsRequests => some 3
  | .reportDisputes | .assistDisputeResolution => some 4
  | .coordinateReliefAndSupport => some 6
  | .adviseOnEmploymentSocialInsuranceReliefOrWelfare => some 7
  | .analyzeGovernanceForDecisionSupport => some 8
  | .assistEthnicUnityOrCivilPractice => some 9
  | .otherGridManagementOrService => some 10
  | .independentlyIssuePlanningPermit => none

theorem publicFeedbackAndDisputeReportingHaveDistinctItems :
    gridServiceArticle14Item .relayResidentsRequests = some 3 ∧
    gridServiceArticle14Item .reportDisputes = some 4 ∧
    gridServiceArticle14Item .relayResidentsRequests ≠
      gridServiceArticle14Item .reportDisputes := by
  decide

example : gridServiceArticle14Item .adviseOnEmploymentSocialInsuranceReliefOrWelfare =
    some 7 := by
  rfl

example : gridServiceArticle14Item .independentlyIssuePlanningPermit ≠ some 10 := by
  decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市网格化管理服务条例»
