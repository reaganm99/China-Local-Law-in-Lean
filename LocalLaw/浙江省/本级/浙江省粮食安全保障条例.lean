import Std

/- 《浙江省粮食安全保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
-/

namespace LocalLaw.«浙江省».«本级».«浙江省粮食安全保障条例»

/- 原文
第九条　对粮食生产功能区实行最严格的保护制度，粮食生产功能区应当列入禁止建设区或者限制建设区。
-/

/- 粮食生产功能区划定。粮食生产功能区须列入禁建区或限建区 -/
def functionalZoneZoningComplies (prohibitedConstruction restrictedConstruction : Bool) : Bool :=
  prohibitedConstruction || restrictedConstruction

theorem functionalZoneOutsideBothFails :
    functionalZoneZoningComplies false false = false := rfl

example : functionalZoneZoningComplies true false = true := rfl
example : functionalZoneZoningComplies false false = false := rfl
example : functionalZoneZoningComplies false true = true := rfl

/- 原文
第三十三条　粮食批发市场应当执行粮食调控政策，履行粮食统计和信息报送等义务，接受县级以上人民政府粮食行政主管部门的监督管理。
-/

/- 粮食批发市场。分别检验粮食调控、统计、信息报送以及县级以上粮食主管部门监督管理要求 -/
def wholesaleMarketListedDutiesMet
    (implementsPolicy keepsStatistics reportsInfo acceptsRequiredSupervision : Bool) : Bool :=
  implementsPolicy && keepsStatistics && reportsInfo && acceptsRequiredSupervision

theorem wholesaleMarketMissingReportFails
    (implementsPolicy keepsStatistics acceptsRequiredSupervision : Bool) :
    wholesaleMarketListedDutiesMet
      implementsPolicy keepsStatistics false acceptsRequiredSupervision = false := by
  simp [wholesaleMarketListedDutiesMet]

example : wholesaleMarketListedDutiesMet true true true true = true := rfl
example : wholesaleMarketListedDutiesMet true true true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省粮食安全保障条例»
