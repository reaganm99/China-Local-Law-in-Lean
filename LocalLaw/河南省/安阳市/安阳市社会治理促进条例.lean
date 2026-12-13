import Std

/- 《安阳市社会治理促进条例》
安阳市人民代表大会常务委员会 · 索引公布日 2022-08-25，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市社会治理促进条例»

/- 原文
第六条　加强与周边城市社会治理工作合作交流，推动社会治理平台互联互通，在跨市生态环境保护、重大灾害事故、传染病疫情防控和公共服务等领域实现共保联治、联防联控、便利共享，促进区域社会治理一体化建设。
-/

/- 跨市生态环境保护和公共服务的合作目标。推动社会治理平台互联互通，在跨市生态环境保护方面共保联治，在公共服务方面便利共享。 -/
def selectedRegionalGoalsMet (platformsConnected environmentalCoordination servicesShared : Bool) : Bool :=
  platformsConnected && environmentalCoordination && servicesShared

theorem regionalCooperationNeedsPlatformConnection
    (environmentalCoordination servicesShared : Bool) :
    selectedRegionalGoalsMet false environmentalCoordination servicesShared = false := rfl

example : selectedRegionalGoalsMet true true true = true := rfl
example : selectedRegionalGoalsMet false true true = false := rfl

end LocalLaw.«河南省».«安阳市».«安阳市社会治理促进条例»
