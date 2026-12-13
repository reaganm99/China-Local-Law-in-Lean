import Std

/- 《贺州市黄姚古镇保护条例》
贺州市人民代表大会常务委员会 · 索引公布日 2017-07-28，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市黄姚古镇保护条例»

/- 原文
第四条　古镇实行分区保护，保护范围为经自治区人民政府批准的《黄姚国家历史文化名镇保护规划》（以下简称保护规划）确定的核心保护区、建设控制地带和环境协调区。
核心保护区是指以古镇主街区为中心，南至隔江山、北达新街、东临真武山、西到天然桥的范围，面积约15.7公顷；建设控制地带是指核心保护区向外扩二百米范围；环境协调区是指建设控制地带向外北至黄姚大道、东至真武山东侧山脚、鸡公山山顶、南至大棒山、天堂山山顶并沿西北侧延伸至黄姚大道的范围。具体保护范围见附件。
-/

/- 建设控制地带的外扩距离。核心保护区向外二百米范围为建设控制地带。 -/
def inConstructionBelt (outside : Bool) (distanceMetres : Nat) : Bool :=
  outside && decide (distanceMetres ≤ 200)

theorem includesTwoHundredMetres : inConstructionBelt true 200 = true := by decide

example : inConstructionBelt true 201 = false := by decide
example : inConstructionBelt false 0 = false := by decide

/- 原文
第二十四条　核心保护区实行车辆准入制。除经登记备案的核心保护区内居民的生产、生活车辆，执行公务的公安、消防、救护、抢险、环卫等特种车辆外，其他车辆未经古镇管理机构批准不得驶入。
-/

/- 核心保护区车辆准入。已备案的区内居民生产生活车辆、执行公务的特种车辆以及获得管理机构批准的车辆可以驶入。 -/
def mayEnterCore (residentUse filed specialOnDuty approved : Bool) : Bool :=
  (residentUse && filed) || specialOnDuty || approved

theorem unapprovedOrdinaryVehicleExcluded :
    mayEnterCore false false false false = false := by decide

example : mayEnterCore true true false false = true := by decide
example : mayEnterCore true false false false = false := by decide
example : mayEnterCore false false true false = true := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市黄姚古镇保护条例»
