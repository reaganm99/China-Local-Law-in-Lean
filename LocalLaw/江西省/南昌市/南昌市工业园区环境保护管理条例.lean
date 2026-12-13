import Std

/- 《南昌市工业园区环境保护管理条例》
南昌市人民代表大会常务委员会 · 索引公布日 2019-12-16，施行日 2019-12-16
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452d2b9720e0d
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市工业园区环境保护管理条例»

/- 原文
第十八条　工业园区总排污口、重点污染源排污口应当安装在线自动监控设施，与生态环境主管部门的监控设施联网，实行污染物排放在线监控。
禁止损毁或者擅自停用、改动在线自动监控设施。
-/

/- 排污口监测和维护。工业园区总排污口和重点污染源排污口须安装设施、与主管部门联网并在线监控，禁止损毁或擅停擅改。 -/
def outletMonitoringCompliance (mainOutlet keySourceOutlet installed networked monitoring
    damaged stoppedWithoutAuthorization alteredWithoutAuthorization : Bool) : Bool :=
  (!(mainOutlet || keySourceOutlet) || (installed && networked && monitoring)) &&
  !damaged && !stoppedWithoutAuthorization && !alteredWithoutAuthorization
theorem coveredOutletMonitoringCompliance (installed networked monitoring
    damaged stoppedWithoutAuthorization alteredWithoutAuthorization : Bool) :
    outletMonitoringCompliance true false installed networked monitoring damaged stoppedWithoutAuthorization alteredWithoutAuthorization = true ↔
    installed = true ∧ networked = true ∧ monitoring = true ∧ damaged = false ∧
    stoppedWithoutAuthorization = false ∧ alteredWithoutAuthorization = false := by
  cases damaged <;> cases stoppedWithoutAuthorization <;> cases alteredWithoutAuthorization <;>
    simp [outletMonitoringCompliance, Bool.and_eq_true, and_assoc]
example : outletMonitoringCompliance false true true true true false false false = true := by decide
example : outletMonitoringCompliance false true true true true false true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市工业园区环境保护管理条例»
