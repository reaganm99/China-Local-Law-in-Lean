import Std

/- 《长春市农村供水条例》
长春市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
-/

namespace LocalLaw.«吉林省».«长春市».«长春市农村供水条例»

/- 原文
第十三条　农村供水工程应当按照规定配备净化消毒设施设备或者采取必要的净化消毒措施。
-/

/- 全文。农村供水工程依法配备净化消毒设备或采取必要措施。 -/
def waterSupplyDuty13 (ruralWaterProject legallyEquipped necessaryMeasures : Bool) : Bool := ruralWaterProject && (legallyEquipped || necessaryMeasures)
theorem waterSupplyDuty13Positive : waterSupplyDuty13 true false true = true := rfl
example : waterSupplyDuty13 true false true = true := rfl
example : waterSupplyDuty13 true false false = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市农村供水条例»
