import Std

/- 《六盘水市水城河保护条例》
六盘水市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
-/

namespace LocalLaw.«贵州省».«六盘水市».«六盘水市水城河保护条例»

/- 原文
第九条　水城河有堤防的河道，其管理范围为两岸堤防之间的水域、滩涂（含可耕地）、行洪区，两岸堤防及护堤地。
无堤防的河道，其管理范围为历史最高洪水位或者设计洪水位内水域。
-/

/- 河道管理范围。有堤防时覆盖堤间水域、滩涂、行洪区及堤防、护堤地。无堤防时按历史最高洪水位或设计洪水位内水域确定。 -/
def withinRiverManagement (embanked waterBetween banksMudflat floodway embankment protectedBank
    belowHistoricFlood belowDesignFlood : Bool) : Bool :=
  if embanked then waterBetween || banksMudflat || floodway || embankment || protectedBank
  else belowHistoricFlood || belowDesignFlood

theorem design_flood_area_included :
    withinRiverManagement false false false false false false false true = true := by decide

example : withinRiverManagement true false true false false false false false = true := by decide
example : withinRiverManagement false false false false false false false false = false := by decide

/- 原文
第二十六条　直接或者间接向水体排放工业废水和医疗污水的企业事业单位和其他生产经营者，应当取得排污许可证，按照规定实现达标排放。城镇污水集中处理设施的运营单位，也应当取得排污许可证。
禁止企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水体排放前款规定的废水、污水。
-/

/- 排污许可的行政义务。列明排放主体和城镇集中处理设施运营单位须取得排污许可证。列明废水、污水排放须达标，不得无证排放或违反许可规定。 -/
def permitRequired (coveredDischarger treatmentOperator : Bool) : Bool :=
  coveredDischarger || treatmentOperator

def dischargeMeetsConditions (coveredDischarge permitted followsPermit meetsStandards : Bool) : Bool :=
  !coveredDischarge || (permitted && followsPermit && meetsStandards)

theorem compliance_does_not_replace_permit :
    dischargeMeetsConditions true false false true = false := by decide

example : permitRequired false true = true := by decide
example : dischargeMeetsConditions true true true true = true := by decide
example : dischargeMeetsConditions true true false true = false := by decide

end LocalLaw.«贵州省».«六盘水市».«六盘水市水城河保护条例»
