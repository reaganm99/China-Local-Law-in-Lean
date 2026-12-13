import Std

/- 《延安市延河流域水污染防治条例》
延安市人民代表大会常务委员会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
-/

namespace LocalLaw.«陕西省».«延安市».«延安市延河流域水污染防治条例»

/- 原文
第六条　市、县（区）、乡（镇）实行河长制。河长定期巡河，分级分段组织领导本行政区域延河流域水污染防治工作。
街道办事处在其派出的人民政府领导下履行河长制有关职责。
-/

/- 街道办事处履行河长制职责。街道办事处在派出它的人民政府领导下履行有关职责。 -/
def streetOfficeResponsibilityRule (streetOffice : Bool) (underSendingGovernment : Bool) : Bool :=
  streetOffice && underSendingGovernment

theorem streetOfficeResponsibility : streetOfficeResponsibilityRule true true = true := by decide

example : streetOfficeResponsibilityRule true true = true := by decide
example : streetOfficeResponsibilityRule true false = false := by decide

end LocalLaw.«陕西省».«延安市».«延安市延河流域水污染防治条例»
