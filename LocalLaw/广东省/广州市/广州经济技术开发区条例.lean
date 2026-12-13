import Std

/- 《广州经济技术开发区条例》
广州市人民代表大会常务委员会 · 索引公布日 2024-10-12，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
-/

namespace LocalLaw.«广东省».«广州市».«广州经济技术开发区条例»

/- 原文
第二条　本条例适用于经国务院批准设立的广州经济技术开发区（以下简称开发区）的规划、建设、发展、管理和服务等活动。
-/

/- 条例适用范围。适用于经国务院批准设立的广州经济技术开发区的规划、建设、发展、管理和服务等活动。 -/
inductive ZoneActivity where
  | planning | construction | development | management | service | other

def coveredZoneActivity (inApprovedGuangzhouZone : Bool) (activity : ZoneActivity) : Bool :=
  inApprovedGuangzhouZone && (match activity with
    | .planning | .construction | .development | .management | .service => true
    | .other => false)

theorem listedActivityOutsideZoneFails (activity : ZoneActivity) :
    coveredZoneActivity false activity = false := by rfl

example : coveredZoneActivity true .planning = true := by decide
example : coveredZoneActivity false .service = false := by decide

end LocalLaw.«广东省».«广州市».«广州经济技术开发区条例»
