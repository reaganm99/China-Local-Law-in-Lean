import Std

/- 《盘锦市节约用水条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2021-04-16，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市节约用水条例»

/- 原文
第八条　下列用水实行计划管理：
（一）依法获得取水权的用水户；
（二）城乡公共供水管网内年用水量在2000立方米以上的用水户；
（三）在干旱等特殊时期确定的其他用水户。
-/

/- 计划用水管理的适用范围。依法取得取水权、管网内年用水量达到二千立方米、特殊时期另行确定三种情形均可触发计划管理 -/
def usesPlannedManagement
    (lawfulWithdrawalRight inPublicNetwork designatedInSpecialPeriod : Bool)
    (annualCubicMeters : Nat) : Bool :=
  lawfulWithdrawalRight || (inPublicNetwork && decide (2000 ≤ annualCubicMeters)) ||
    designatedInSpecialPeriod

theorem networkUseAtThreshold (annualCubicMeters : Nat) (hVolume : 2000 ≤ annualCubicMeters) :
    usesPlannedManagement false true false annualCubicMeters = true := by
  simp [usesPlannedManagement, hVolume]

example : usesPlannedManagement false true false 2000 = true := by decide
example : usesPlannedManagement false true false 1999 = false := by decide
example : usesPlannedManagement true false false 0 = true := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市节约用水条例»
