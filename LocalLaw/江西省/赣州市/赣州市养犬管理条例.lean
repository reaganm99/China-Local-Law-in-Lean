import Std

/- 《赣州市养犬管理条例》
赣州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市养犬管理条例»

/- 原文
第二条　本市行政区域内养犬行为以及相关监督管理活动，适用本条例。
军用、警用、搜救、导盲等特种犬只和动物园、专业表演团体、教学科研机构等单位饲养的特定用途犬只的管理，不适用本条例。
-/

/- 适用范围和特定用途例外。本市养犬和相关监管适用条例，特种犬只及法定单位饲养的特定用途犬只的管理除外 -/
def dogRegulationApplies (inCity coveredActivity specialDog institutionalSpecialUse : Bool) : Bool :=
  inCity && coveredActivity && !specialDog && !institutionalSpecialUse

theorem specialPurposeDogManagementExcluded
    (inCity coveredActivity specialDog institutionalSpecialUse : Bool)
    (h : institutionalSpecialUse = true) :
    dogRegulationApplies inCity coveredActivity specialDog institutionalSpecialUse = false := by
  simp [dogRegulationApplies, h]

example : dogRegulationApplies true true false false = true := by decide
example : dogRegulationApplies true true false true = false := by decide

/- 原文
第二十条　县（市、区）人民政府可以委托第三方捕捉流浪犬，并送交犬只收容救助场所。单位和个人发现流浪犬的，可以送交犬只收容救助场所，或者报告所在地公安机关、乡镇人民政府、街道办事处处置。
-/

/- 单位或个人发现流浪犬。发现流浪犬可送交犬只收容救助场所或向所在地列明机关报告 -/
inductive StrayDogDestination where
  | shelter | localPolice | localTownship | localSubdistrict | other
  deriving DecidableEq

def listedFinderOption (foundStray : Bool) (destination : StrayDogDestination) : Bool :=
  foundStray && (destination != .other)

theorem finderMayReportToSubdistrict (foundStray : Bool) (h : foundStray = true) :
    listedFinderOption foundStray .localSubdistrict = true := by
  simp [listedFinderOption, h]

example : listedFinderOption true .localSubdistrict = true := by decide
example : listedFinderOption true .other = false := by decide

end LocalLaw.«江西省».«赣州市».«赣州市养犬管理条例»
