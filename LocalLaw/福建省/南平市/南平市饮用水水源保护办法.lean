import Std

/- 《南平市饮用水水源保护办法》
南平市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
-/

namespace LocalLaw.«福建省».«南平市».«南平市饮用水水源保护办法»

/- 原文
第十七条　市、县级人民政府应禁止在饮用水水源保护区流域内新建、扩建以发电为主的水电站项目，对已建水电站严格执行最小生态下泄流量规定，对存在安全隐患、生态影响明显的水电站建立逐步退出机制。
-/

/- 水电站新建扩建项目禁令。禁令针对位于饮用水水源保护区流域内、以发电为主的新建及扩建水电站项目。 -/
inductive HydroProject where
  | newConstruction | expansion | existingOperation

def prohibitedHydroProject (inWatershed primarilyGeneration : Bool) (project : HydroProject) : Bool :=
  inWatershed && primarilyGeneration &&
    (match project with
     | .newConstruction | .expansion => true
     | .existingOperation => false)

theorem qualifyingExpansionProhibited :
    prohibitedHydroProject true true .expansion = true := by decide

example : prohibitedHydroProject true true .newConstruction = true := by decide
example : prohibitedHydroProject false true .expansion = false := by decide
example : prohibitedHydroProject true true .existingOperation = false := by decide

end LocalLaw.«福建省».«南平市».«南平市饮用水水源保护办法»
