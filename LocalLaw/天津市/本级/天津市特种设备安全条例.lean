import Std

/- 《天津市特种设备安全条例》
天津市人民代表大会常务委员会 · 索引公布日 2018-09-29，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
-/

namespace LocalLaw.«天津市».«本级».«天津市特种设备安全条例»

/- 原文
第二十二条　禁止销售、出租、出借、进口未经许可生产、国家或者本市明令淘汰、已经报废、未经检验或者检验不合格、相关技术资料和文件不齐全以及未按照安全技术规范的要求进行维护保养的特种设备。
-/

/- 不合规特种设备的交易禁令。无许可生产、明令淘汰报废、不合格或缺少资料维保的特种设备禁售租借进口 -/
def ineligibleSpecialEquipmentTransactionsProhibited (specialEquipment sale rent lend importing unlicensedManufacture supersededOrScrapped noValidInspection incompleteRecords maintenanceNoncompliance : Bool) : Bool :=
  specialEquipment && (sale || rent || lend || importing) && (unlicensedManufacture || supersededOrScrapped || noValidInspection || incompleteRecords || maintenanceNoncompliance)

theorem ineligibleSpecialEquipmentTransactionsProhibitedBoundary :
    ineligibleSpecialEquipmentTransactionsProhibited true true true true true true true true true true = true ∧ ineligibleSpecialEquipmentTransactionsProhibited false true true true true true true true true true = false := by decide

example : ineligibleSpecialEquipmentTransactionsProhibited true true true true true true true true true true = true := by decide
example : ineligibleSpecialEquipmentTransactionsProhibited false true true true true true true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市特种设备安全条例»
