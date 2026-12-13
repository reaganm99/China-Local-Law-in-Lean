import Std

/- 《安庆市菱湖风景区条例》
安庆市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95
-/

namespace LocalLaw.«安徽省».«安庆市».«安庆市菱湖风景区条例»

/- 原文
第二条　本条例适用于菱湖风景区的规划、建设、保护、利用和管理。
本条例所称菱湖风景区（以下简称风景区），包括菱湖景区、康熙河景观带和秦潭湖公园。
风景区的范围依据前款规定和风景区规划划定，并设立界标。
-/

/- 第三款划界标识。根据条例与规划划界，并设置界标。 -/
def article2Rule (boundariesDelineated markersInstalled : Bool) : Bool := boundariesDelineated && markersInstalled
theorem article2Boundary : article2Rule true true = true := by decide
example : article2Rule true true = true := by decide
example : article2Rule true false = false := by decide

/- 原文
第二十条　机动车辆不得进入风景区禁行区域，专用游览观光车辆、施工车辆以及执行紧急任务的车辆除外。
非机动车辆不得进入风景区设有禁行标志的景区道路，老年人、残疾人自用轮椅和婴幼儿车除外。
-/

/- 第一款机动车规则。机动车进入禁行区域时，仅列举的观光专用、施工、执行紧急任务车辆例外。 -/
def article20Rule (restricted sightseeing construction emergency : Bool) : Bool := !restricted || sightseeing || construction || emergency
theorem article20Boundary : article20Rule true false true false = true := by decide
example : article20Rule true false true false = true := by decide
example : article20Rule true false false false = false := by decide

/- 原文
第二十六条　对风景区超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的，依照有关法律法规的规定追究法律责任。
-/

/- 超标或超总量排放责任。超过排放标准或重点污染物总量控制指标即触发依法追责。 -/
def article26Rule (overStandard overTotalCap : Bool) : Bool := overStandard || overTotalCap
theorem article26Boundary : article26Rule false true = true := by decide
example : article26Rule false true = true := by decide
example : article26Rule false false = false := by decide

end LocalLaw.«安徽省».«安庆市».«安庆市菱湖风景区条例»
