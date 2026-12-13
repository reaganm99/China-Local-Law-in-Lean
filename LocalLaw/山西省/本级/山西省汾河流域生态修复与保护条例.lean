import Std

/- 《山西省汾河流域生态修复与保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2017-01-11，施行日 2017-03-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
-/

namespace LocalLaw.«山西省».«本级».«山西省汾河流域生态修复与保护条例»

/- 原文
第二条　本条例所称汾河流域，是指汾河干流及其支流汇水面积内的水域和陆域，以及出露带在流域范围内的岩溶泉域、跨流域向汾河补水的水源和输水工程沿线管理范围。
-/

/- 跨流域补水水源与输水工程管理范围。即使在干支流汇水面积以外，跨流域向汾河补水的水源仍归入条例所称流域 -/
def fenRiverBasin (withinCatchment springOutcropWithinBasin
    interbasinSourceForFen withinTransferManagementArea : Bool) : Bool :=
  withinCatchment || springOutcropWithinBasin ||
    interbasinSourceForFen || withinTransferManagementArea

theorem interbasin_water_scope (source managementArea : Bool) :
    fenRiverBasin false false source managementArea = (source || managementArea) := rfl

example : fenRiverBasin false false true false = true := by decide
example : fenRiverBasin false false false false = false := by decide

/- 原文
第三十五条　禁止在下列区域开采矿产资源：
（一）汾河源头、主要支流源头、岩溶泉域重点保护区，饮用水水源一、二级保护区；
（二）风景名胜区、重点文物保护区、地质遗迹保护区、自然保护区、森林公园、湿地公园；
（三）一级国家保护公益林地、工程设施安全区；
（四）法律、法规禁止开采矿产资源的其他区域。
-/

/- 饮用水水源保护区的矿产资源开采禁令。在饮用水水源一级或二级保护区禁止开采矿产资源 -/
inductive DrinkingWaterProtectionLevel where
  | primary | secondary | outsidePrimaryAndSecondary

def miningProhibitedByWaterProtection (level : DrinkingWaterProtectionLevel) : Bool :=
  match level with
  | .primary | .secondary => true
  | .outsidePrimaryAndSecondary => false

theorem mining_prohibited_at_either_water_protection_level
    (level : DrinkingWaterProtectionLevel) :
    miningProhibitedByWaterProtection level = true ↔
      level = .primary ∨ level = .secondary := by
  cases level <;> simp [miningProhibitedByWaterProtection]

example : miningProhibitedByWaterProtection .secondary = true := by decide
example : miningProhibitedByWaterProtection .outsidePrimaryAndSecondary = false := by decide

end LocalLaw.«山西省».«本级».«山西省汾河流域生态修复与保护条例»
