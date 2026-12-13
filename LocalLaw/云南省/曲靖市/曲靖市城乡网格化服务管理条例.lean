import Std

/- 《曲靖市城乡网格化服务管理条例》
曲靖市人民代表大会常务委员会 · 索引公布日 2022-07-31，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182a100f90182b57c693c6e1e
-/

namespace LocalLaw.«云南省».«曲靖市».«曲靖市城乡网格化服务管理条例»

/- 原文
第四条　网格划分以乡镇（街道）为一级网格，村（社区）为二级网格，在村（社区）以下合理划分三级网格及网格单元。
-/

/- 网格层级。按乡镇街道、村社区及其下辖网格区分网格层级。 -/
inductive GridKind where
  | townshipOrStreet | villageOrCommunity | lowerGrid | gridUnit

def gridLevel : GridKind → Option Nat
  | .townshipOrStreet => some 1
  | .villageOrCommunity => some 2
  | .lowerGrid => some 3
  | .gridUnit => none

theorem villageGridBelowTownship :
    gridLevel .villageOrCommunity = some 2 ∧ gridLevel .townshipOrStreet = some 1 := by decide

example : gridLevel .lowerGrid = some 3 := by decide
example : gridLevel .gridUnit ≠ some 3 := by decide

end LocalLaw.«云南省».«曲靖市».«曲靖市城乡网格化服务管理条例»
