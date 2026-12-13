import Std

/- 《武汉市养老服务条例》
武汉市人民代表大会常务委员会 · 索引公布日 2025-06-25，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市养老服务条例»

/- 原文
第八条　本市加强与周边城市养老服务交流合作，推进区域养老服务一体化发展。
-/

/- 全文。本市与周边城市交流合作，推进养老服务一体化。 -/
def elderCareRegionalCooperation8 (municipalProgram nearbyCity serviceExchange serviceCooperation promotesIntegration : Bool) : Bool := municipalProgram && nearbyCity && (serviceExchange || serviceCooperation) && promotesIntegration
theorem elderCareRegionalCooperation8Positive : elderCareRegionalCooperation8 true true false true true = true := rfl
example : elderCareRegionalCooperation8 true true false true true = true := rfl
example : elderCareRegionalCooperation8 true false true true true = false := rfl

/- 原文
第六十条　本市建立养老服务供应链平台，推进新一代信息技术以及移动终端、可穿戴设备等智能设备在居家、社区、机构等养老场景集成应用，制定智慧健康养老产品以及服务推广目录，扶持安全防护、照料护理、健康促进、情感关爱等领域的智能产品、服务及支持平台，推动社区嵌入式、中心辐射式、统分结合式智慧养老服务融合发展。
-/

/- 行政支持措施。本市设立养老供应链平台、发布推广目录并扶持相关智能产品、服务与平台。 -/
def elderCareSupport60 (municipality supplyPlatform catalog supportsProducts supportsServices supportsPlatforms : Bool) : Bool := municipality && supplyPlatform && catalog && supportsProducts && supportsServices && supportsPlatforms
theorem elderCareSupport60Positive : elderCareSupport60 true true true true true true = true := rfl
example : elderCareSupport60 true true true true true true = true := rfl
example : elderCareSupport60 true true false true true true = false := rfl

end LocalLaw.«湖北省».«武汉市».«武汉市养老服务条例»
