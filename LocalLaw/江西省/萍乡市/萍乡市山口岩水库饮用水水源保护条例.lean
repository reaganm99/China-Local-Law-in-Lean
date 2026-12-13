import Std

/- 《萍乡市山口岩水库饮用水水源保护条例》
萍乡市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e55635136ed0
-/

namespace LocalLaw.«江西省».«萍乡市».«萍乡市山口岩水库饮用水水源保护条例»

/- 原文
第二条　山口岩水库饮用水水源（以下简称饮用水水源）的保护及其相关管理活动，适用本条例。
-/

/- 条例适用范围。本条例适用于山口岩水库饮用水水源保护及其相关管理活动。 -/
def reservoirSourceScope (isReservoirSource protection relatedManagement : Bool) : Bool :=
  isReservoirSource && (protection || relatedManagement)

theorem reservoirManagementCovered : reservoirSourceScope true false true = true := by decide

example : reservoirSourceScope true true false = true := by decide
example : reservoirSourceScope false true true = false := by decide

end LocalLaw.«江西省».«萍乡市».«萍乡市山口岩水库饮用水水源保护条例»
