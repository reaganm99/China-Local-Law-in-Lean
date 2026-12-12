import Std

/- 《浙江省水文管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2020-11-27
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
-/

namespace LocalLaw.«浙江省».«本级».«浙江省水文管理条例»

/- 原文
第二十一条　县级以上水文机构应当按照规定存储、保管水文监测资料，建立水文数据库，为公众查询和获得水文监测资料提供服务。
基本水文监测资料应当依法公开，属于国家秘密的部分除外。
-/

/- 基本水文监测资料公开。对基本水文监测资料按资料部分判断公开义务，排除属于国家秘密的部分。 -/
def disclosureRequired (basicData stateSecret : Prop) : Prop :=
  basicData ∧ ¬ stateSecret

theorem basicMonitoringDisclosureBySecrecy {basicData stateSecret : Prop}
    (basic : basicData) :
    disclosureRequired basicData stateSecret ↔ ¬ stateSecret :=
  ⟨fun obligation => obligation.2, fun nonsecret => ⟨basic, nonsecret⟩⟩

example : disclosureRequired True False := by
  unfold disclosureRequired
  decide

example : ¬ disclosureRequired True True := by
  unfold disclosureRequired
  decide

/- 原文
第二十三条　在水文监测环境保护范围内，除《中华人民共和国水文条例》规定禁止从事的活动外，禁止设置网箱、锚锭等阻水障碍物。
水文监测人员在通航水域、桥梁进行水文监测作业时，应当按照国家有关规定设置警示标志；船舶、车辆通过时，应当减速或者避让。
-/

/- 第一款水文监测环境保护范围内的禁止行为。在水文监测环境保护范围内，本条禁止设置阻水障碍物，并保留上位条例已规定的禁止行为。 -/
def prohibitedInMonitoringZone (withinRange upstreamProhibition blockingObstruction : Prop) : Prop :=
  withinRange ∧ (upstreamProhibition ∨ blockingObstruction)

theorem obstructionProhibitedWithinProtectedRange
    {withinRange upstreamProhibition blockingObstruction : Prop}
    (within : withinRange) (obstruction : blockingObstruction) :
    prohibitedInMonitoringZone withinRange upstreamProhibition blockingObstruction :=
  ⟨within, Or.inr obstruction⟩

example : prohibitedInMonitoringZone True False True := by
  unfold prohibitedInMonitoringZone
  decide

example : ¬ prohibitedInMonitoringZone False True True := by
  unfold prohibitedInMonitoringZone
  decide

end LocalLaw.«浙江省».«本级».«浙江省水文管理条例»
