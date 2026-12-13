import Std

/- 《驻马店市城市供水条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市城市供水条例»

/- 原文
第十七条　城市公共供水企业和自建设施供水单位应当对其管理的供水设施定期检测，发现供水设施因老化、损坏等原因致使漏损或者供水水质、水压不符合标准的，应当及时维修、更新或者改造，确保供水设施安全运行。
-/

/- 供水设施管理单位的定期检测和维护。管理单位应定期检测。设施状况导致漏损、水质不达标或水压不达标时，应及时维修、更新或改造。 -/
def periodicInspectionRequired (coveredManager : Bool) : Bool :=
  coveredManager

def timelyResponseRequired (coveredManager causedByFacility leakage qualityFailure pressureFailure : Bool) : Bool :=
  coveredManager && causedByFacility && (leakage || qualityFailure || pressureFailure)

theorem pressure_failure_triggers_response (leakage qualityFailure : Bool) :
    timelyResponseRequired true true leakage qualityFailure true = true := by
  cases leakage <;> cases qualityFailure <;> decide

example : timelyResponseRequired true true true false false = true := by decide
example : timelyResponseRequired true false true false false = false := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市城市供水条例»
