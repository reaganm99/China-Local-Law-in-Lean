import Std

/- 《杭州城市大脑赋能城市治理促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州城市大脑赋能城市治理促进条例»

/- 原文
第十一条　应用场景是依托中枢，通过线上业务连接和数据协同计算，实现流程简化优化的综合系统。
公共管理和服务机构应当坚持"最多跑一次"改革理念，加强应用场景建设，依法推动跨业务、跨系统、跨部门、跨地域、跨层级的改革，实现公共管理和服务便民直达、惠企直达、基层治理单位直达。
-/

/- 应用场景定义。应用场景依托中枢，结合线上业务连接和数据协同计算，实现流程简化优化。 -/
def isApplicationScenario (hub online collaborative simplifies optimizes : Bool) : Bool :=
  hub && online && collaborative && (simplifies && optimizes)

theorem scenarioRequiresCollaborativeComputation (hub online simplifies optimizes : Bool) :
    isApplicationScenario hub online false simplifies optimizes = false := by
  simp [isApplicationScenario]

example : isApplicationScenario true true true true true = true := by decide
example : isApplicationScenario true true false true true = false := by decide

/- 原文
第十二条　公共管理和服务机构在推进城市大脑赋能城市治理工作中，应当关注低收入人群、残疾人、老年人等群体利益，确保决策和公共服务资源配置透明可释、公平合理，并完善线下服务和救济渠道，保障公民选择服务方式包括传统服务方式的权利。
-/

/- 线下服务和救济。推进城市治理工作时，应完善线下服务和救济渠道，并保障服务方式选择权。 -/
def serviceAccessRequirements (offline remedy choice : Bool) : Bool :=
  offline && remedy && choice

theorem serviceChannelsDoNotReplaceChoice :
    serviceAccessRequirements true true false = false := by decide

example : serviceAccessRequirements true true true = true := by decide
example : serviceAccessRequirements true false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州城市大脑赋能城市治理促进条例»
