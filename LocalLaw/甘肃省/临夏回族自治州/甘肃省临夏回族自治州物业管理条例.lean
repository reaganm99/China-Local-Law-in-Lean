import Std

/- 《甘肃省临夏回族自治州物业管理条例》
国家库镜像公布日 2025-04-10，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
利用业主共有部分产生的收入每年至少向业主公开一次。
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«共有收入公开»

/- 原文 · 第三十五条（全文）
第三十五条　建设单位或者物业服务人利用业主的共有部分产生的收入，在扣除合理成本之后，属于业主共有。
利用物业共用部位、共用设施设备进行经营的，应当在征得相关业主、业主大会、物业服务人的同意后，按照规定办理有关手续。业主所得收益应当主要用于补充专项维修资金，也可以按照业主大会的决定使用。
利用业主共有部分产生的收入，应当向业主公开，且每年不得少于一次。
任何单位和个人不得挪用、侵占利用业主共有部分产生的收入。利用业主共有部分产生的收入由建设单位或者物业服务人代管的，应当单独列账，接受业主、业主委员会的监督。由业主委员会自行管理的，应当接受业主、居（村）民委员会的监督。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«共有收入公开»


/- 《甘肃省临夏回族自治州物业管理条例》
临夏回族自治州人民代表大会 · 索引公布日 2025-04-10，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«甘肃省临夏回族自治州物业管理条例».Extra25

/- 原文
第二十五条　物业管理区域划定后，建设单位在销售房屋时，向买受人明示物业管理区域、前期物业服务合同、临时管理规约。
-/

/- 划区后的销售明示义务。建设单位销售时向买受人明示划定区域、前期物业服务合同和临时管理规约 -/
def propertySalesDisclosureDuty (zoneDesignated developerSelling zoneDisclosed preliminaryServiceContractDisclosed temporaryRulesDisclosed : Bool) : Bool :=
  zoneDesignated && developerSelling && zoneDisclosed && preliminaryServiceContractDisclosed && temporaryRulesDisclosed

theorem propertySalesDisclosureDutyBoundary :
    propertySalesDisclosureDuty true true true true true = true ∧ propertySalesDisclosureDuty true true true true false = false := by decide

example : propertySalesDisclosureDuty true true true true true = true := by decide
example : propertySalesDisclosureDuty true true true true false = false := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«甘肃省临夏回族自治州物业管理条例».Extra25
