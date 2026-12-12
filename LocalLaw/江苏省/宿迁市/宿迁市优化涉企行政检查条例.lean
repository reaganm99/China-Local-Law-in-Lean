import Std

/- 《宿迁市优化涉企行政检查条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市优化涉企行政检查条例»

/- 原文
第九条　行政检查主体实施行政检查时，采取下列手段可以达到检查目的的，应当优先采用非现场方式：
（一）通过政务数据、执法信息共享获取相关信息；
（二）依托在线监管系统实现远程监控；
（三）运用物联网、大数据等技术实施在线监测；
（四）国家和省规定的其他非现场检查方式。
-/

/- 涉企行政检查非现场方式的优先采用。列举的非现场手段中存在能够达到检查目的的方式时，应优先采用非现场方式。 -/
def prioritizeRemoteInspection (dataSharing remoteMonitoring onlineMonitoring otherPrescribed : Bool) : Bool :=
  dataSharing || remoteMonitoring || onlineMonitoring || otherPrescribed

theorem onlineMonitoringSufficesForRemotePriority (dataSharing remoteMonitoring otherPrescribed : Bool) :
    prioritizeRemoteInspection dataSharing remoteMonitoring true otherPrescribed = true := by
  cases dataSharing <;> cases remoteMonitoring <;> rfl

example : prioritizeRemoteInspection false false true false = true := rfl
example : prioritizeRemoteInspection false false false false = false := rfl

/- 原文
第十九条　行政执法监督机关对违反国家、省和本条例规定实施的涉企行政检查行为，应当及时责令改正；对行政检查主体负责人或者相关责任人，进行公开约谈；对企业反映强烈、社会影响恶劣的，直接督办并予以通报曝光；对涉嫌违纪或者职务违法犯罪的，依法移送纪检监察机关。
-/

/- 违规涉企行政检查的直接督办及通报曝光。违规涉企行政检查同时引起企业强烈反映并产生恶劣社会影响时，直接督办并予以通报曝光。 -/
def requireDirectSupervisionAndDisclosure
    (violatingInspection strongEnterpriseFeedback severeSocialImpact : Bool) : Bool :=
  violatingInspection && strongEnterpriseFeedback && severeSocialImpact

theorem severeImpactCompletesEscalationTrigger (severeSocialImpact : Bool) :
    requireDirectSupervisionAndDisclosure true true severeSocialImpact = severeSocialImpact := rfl

example : requireDirectSupervisionAndDisclosure true true true = true := rfl
example : requireDirectSupervisionAndDisclosure true true false = false := rfl
example : requireDirectSupervisionAndDisclosure true false true = false := rfl

end LocalLaw.«江苏省».«宿迁市».«宿迁市优化涉企行政检查条例»
