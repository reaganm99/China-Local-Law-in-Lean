import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十一条（节选）　地方性法规的修改和废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_97292c2c5e99_61 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_97292c2c5e99_61 (e : Evidence) :
    review check_97292c2c5e99_61 e = expected check_97292c2c5e99_61 ↔ applies check_97292c2c5e99_61 e :=
  conclusion_iff check_97292c2c5e99_61 e
example : tests check_97292c2c5e99_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第二条（节选）　本市实行城市化管理区域内建筑垃圾的产生、收集、运输、消纳、利用以及监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_449bf207f876_2 : Rule :=
  ⟨none, "本市实行城市化管理区域内建筑垃圾的产生、收集、运输、消纳、利用以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_449bf207f876_2 (e : Evidence) :
    review check_449bf207f876_2 e = expected check_449bf207f876_2 ↔ applies check_449bf207f876_2 e :=
  conclusion_iff check_449bf207f876_2 e
example : tests check_449bf207f876_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第四十一条（节选）　独立工矿区、工业园区、开发新区、国有林场、农场等城市型居民区的绿化规划、建设、管理和保护，参照本条例执行。
参照执行与事项核对
-/
def check_aa8f62a46f6d_41 : Rule :=
  ⟨none, "独立工矿区、工业园区、开发新区、国有林场、农场等城市型居民区的绿化规划、建设、管理和保护", .byReference, "本条例执行", false⟩
theorem rule_aa8f62a46f6d_41 (e : Evidence) :
    review check_aa8f62a46f6d_41 e = expected check_aa8f62a46f6d_41 ↔ applies check_aa8f62a46f6d_41 e :=
  conclusion_iff check_aa8f62a46f6d_41 e
example : tests check_aa8f62a46f6d_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
