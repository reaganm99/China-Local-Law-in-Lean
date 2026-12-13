import Std

/- 《菏泽市水污染防治条例》
菏泽市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
-/

namespace LocalLaw.«山东省».«菏泽市».«菏泽市水污染防治条例»

/- 原文
第三十一条　饮用水水源保护区所在地县（区）人民政府应当加强饮用水水源地保护区地理界标、警示标志以及隔离防护设施的建设。在饮用水水源保护区的边界应当设立明确的地理界标和明显的警示标志，在一级保护区周边人类活动频繁的区域设置隔离防护设施。
禁止损毁、涂改或者擅自移动前款规定的地理界标、警示标志和隔离防护设施。
-/

/- 饮用水水源保护区边界标识。保护区边界应同时设立明确的地理界标和明显的警示标志。 -/
def meetsBoundarySignageDuty (clearMarker visibleWarning : Bool) : Bool :=
  clearMarker && visibleWarning

theorem missingWarningFailsBoundaryRule : meetsBoundarySignageDuty true false = false := by decide

example : meetsBoundarySignageDuty true true = true := by decide
example : meetsBoundarySignageDuty false true = false := by decide

/- 原文
第三十二条　饮用水水源一级保护区、二级保护区、准保护区内的禁止行为以及农村饮用水水源保护、治理和水质监测，依照有关法律、法规的规定执行。
-/

/- 禁止行为及农村饮用水水源事项的适用依据。一级、二级及准保护区内的禁止行为，以及农村饮用水水源保护、治理和水质监测，依照有关法律、法规执行。 -/
inductive SourceArea where
  | primary | secondary | quasi | outside
  deriving DecidableEq

inductive WaterSourceMatter where
  | prohibitedConduct | protection | remediation | qualityMonitoring

def waterSourceRefersToOtherLaw
    (area : SourceArea) (rural : Bool) (matter : WaterSourceMatter) : Bool :=
  match matter with
  | .prohibitedConduct => decide (area ≠ .outside)
  | .protection | .remediation | .qualityMonitoring => rural

theorem quasiZoneProhibitionRefersToOtherLaw :
    waterSourceRefersToOtherLaw .quasi false .prohibitedConduct = true := by decide

example : waterSourceRefersToOtherLaw .outside true .prohibitedConduct = false := by decide
example : waterSourceRefersToOtherLaw .outside true .qualityMonitoring = true := by decide
example : waterSourceRefersToOtherLaw .primary false .qualityMonitoring = false := by decide

end LocalLaw.«山东省».«菏泽市».«菏泽市水污染防治条例»
