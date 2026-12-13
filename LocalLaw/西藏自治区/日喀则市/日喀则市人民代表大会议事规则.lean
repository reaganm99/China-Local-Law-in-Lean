import Std

/- 《日喀则市人民代表大会议事规则》
日喀则市人民代表大会 · 索引公布日 2024-03-30，施行日 2024-03-30
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
-/

namespace LocalLaw.«西藏自治区».«日喀则市».«日喀则市人民代表大会议事规则»

/- 原文
第二十四条　市人民代表大会会议运用现代信息技术，为代表履职提供便利和服务。
-/

/- 市人民代表大会会议的代表履职支持。会议应运用现代信息技术，为代表履职提供便利和服务。 -/
def article24MeetingSupport (modernIT convenience services : Bool) : Bool :=
  modernIT && convenience && services

theorem article24_technology_requires_services (convenience : Bool) :
    article24MeetingSupport true convenience false = false := by
  cases convenience <;> rfl

example : article24MeetingSupport true true true = true := rfl
example : article24MeetingSupport false true true = false := rfl

end LocalLaw.«西藏自治区».«日喀则市».«日喀则市人民代表大会议事规则»
