import Std

/- 《安阳市海绵城市建设管理条例》
安阳市人民代表大会常务委员会 · 索引公布日 2024-08-16，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市海绵城市建设管理条例»

/- 原文
第三条　城市发展应当全面融入海绵城市建设理念，海绵城市建设管理应当遵循政府主导、社会参与，生态为本、自然循环，规划引领、统筹推进的原则。
-/

/- 建设管理原则。政府主导、社会参与均为海绵城市建设管理应遵循的原则。 -/
def meetsParticipationPrinciples (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem meetsParticipationPrinciplesBoundary (publicParticipation : Bool) : meetsParticipationPrinciples true publicParticipation = publicParticipation := by
  simp [meetsParticipationPrinciples]

example : meetsParticipationPrinciples true true = true := by decide
example : meetsParticipationPrinciples false true = false := by decide

/- 原文
第十七条　海绵城市设施按照下列规定确定运营维护责任人：
（一）政府投资建设的，由住房城乡建设、水利、城市管理等部门或其受托人负责运营维护；通过政府购买服务等模式建设的，按照合同约定确定运营维护责任人；
（二）社会投资建设的，由其所有权人或者受托人负责运营维护；
（三）运营维护责任人不明确的，按照谁使用、谁维护的原则确定。
-/

/- 无明确责任人的维护规则。运营维护责任人不明确的，由使用人按照谁使用谁维护的原则确定。 -/
def userMaintenanceFallback (responsiblePartyKnown isUser : Bool) : Bool :=
  !responsiblePartyKnown && isUser

theorem userMaintenanceFallbackBoundary (isUser : Bool) : userMaintenanceFallback false isUser = isUser := by
  simp [userMaintenanceFallback]

example : userMaintenanceFallback false true = true := by decide
example : userMaintenanceFallback true true = false := by decide

/- 原文
第十八条　海绵城市设施运营维护责任人应当建立海绵城市设施运营维护管理制度和操作规程，明确管理人员；充分利用数字化信息技术等手段，定期对海绵城市设施进行监测评估，开展检查、巡查、维护，确保海绵城市设施正常运行。
-/

/- 运营维护管理责任。运营维护责任人应建立管理制度与操作规程并明确管理人员。 -/
def maintenanceGovernanceReady (managementSystem procedures namedManagers : Bool) : Bool :=
  managementSystem && procedures && namedManagers

theorem maintenanceGovernanceReadyBoundary (namedManagers : Bool) : maintenanceGovernanceReady true true namedManagers = namedManagers := by
  simp [maintenanceGovernanceReady]

example : maintenanceGovernanceReady true true true = true := by decide
example : maintenanceGovernanceReady true true false = false := by decide

end LocalLaw.«河南省».«安阳市».«安阳市海绵城市建设管理条例»
