import Std

/- 《黄石市饮用水水源地保护条例》
黄石市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市饮用水水源地保护条例»

/- 原文
第三条　本条例所称饮用水水源地（包括现有、备用和规划的饮用水水源地）是指本市行政区域内，通过输配水管网集中提供城乡生活用水的取水水域和相关的陆域。
-/

/- 饮用水水源地定义。模型检验市域、经管网集中提供城乡生活用水及取水水域或相关陆域三项条件。 -/
inductive SourceArea where
  | intakeWater | relatedLand | other

def isWaterSource (withinCity pipedCentralDailySupply : Bool) (area : SourceArea) : Bool :=
  withinCity && pipedCentralDailySupply && (match area with
    | .intakeWater | .relatedLand => true
    | .other => false)

theorem related_land_can_be_water_source :
    isWaterSource true true .relatedLand = true := rfl

example : isWaterSource true true .intakeWater = true := rfl
example : isWaterSource true false .relatedLand = false := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市饮用水水源地保护条例»
