import Std

/- 《眉山市集中式饮用水水源地保护条例》
眉山市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市集中式饮用水水源地保护条例»

/- 原文
第十六条　市人民政府应当依法加强备用水源或者应急水源建设，有条件的地区可以开展区域联网供水。
-/

/- 备用水源和联网供水。有条件地区可以开展区域联网供水。 -/
def regionalSupplyPermission (conditionsMet regionalNetworkSupply : Bool) : Bool :=
  conditionsMet && regionalNetworkSupply
theorem a16_eligibleRegionalSupply : regionalSupplyPermission true true = true := by decide
example : regionalSupplyPermission false true = false := by decide
example : regionalSupplyPermission true false = false := by decide

/- 原文
第二十六条　市、区县人民政府应当合理控制集中式饮用水水源保护区和准保护区内的种植规模，支持发展绿色生态农业，推广测土配方施肥和农作物病虫害综合防治技术。
-/

/- 水源地种植规模。水源保护区和准保护区内的种植规模应当合理控制。 -/
def plantingScaleControl (planting protectionZone quasiProtectionZone : Bool) : Bool :=
  planting && (protectionZone || quasiProtectionZone)
theorem a26_quasiProtectionZoneCrops : plantingScaleControl true false true = true := by decide
example : plantingScaleControl true true false = true := by decide
example : plantingScaleControl true false false = false := by decide

/- 原文
第五十四条　本条例自2018年4月1日施行。
-/

/- 施行日。原文规定施行日期为2018年4月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (dateYYYYMMDD : Nat) : Bool := 20180401 ≤ dateYYYYMMDD
theorem a54_effectiveDateBoundary : onOrAfterCommencement 20180401 = true := by decide
example : onOrAfterCommencement 20180402 = true := by decide
example : onOrAfterCommencement 20180331 = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市集中式饮用水水源地保护条例»
