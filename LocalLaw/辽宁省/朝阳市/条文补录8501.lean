import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《朝阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c61e5403745d1
原文节选
第二条（节选）　本市行政区域内城市建成区以外乡村生活垃圾、建筑垃圾、污水、废弃物的清扫、收集、转运、处理等乡村清洁及其监督管理适用本条例。
直接适用与事项核对
-/
def check_2d3b9e49639d_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区以外乡村生活垃圾、建筑垃圾、污水、废弃物的清扫、收集、转运、处理等乡村清洁及其监督管理", .direct, "本条例", false⟩
theorem rule_2d3b9e49639d_2 (e : Evidence) :
    review check_2d3b9e49639d_2 e = expected check_2d3b9e49639d_2 ↔ applies check_2d3b9e49639d_2 e :=
  conclusion_iff check_2d3b9e49639d_2 e
example : tests check_2d3b9e49639d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第二条（节选）　在本市城市规划区内国有土地上从事房地产开发经营，实施房地产开发经营管理，适用本规定。
直接适用与事项核对
-/
def check_40da93d32d88_2 : Rule :=
  ⟨some "在本市城市规划区内", "国有土地上从事房地产开发经营，实施房地产开发经营管理", .direct, "本规定", false⟩
theorem rule_40da93d32d88_2 (e : Evidence) :
    review check_40da93d32d88_2 e = expected check_40da93d32d88_2 ↔ applies check_40da93d32d88_2 e :=
  conclusion_iff check_40da93d32d88_2 e
example : tests check_40da93d32d88_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《朝阳市城市房地产开发经营管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f42b5c6348d
原文节选
第二十五条（节选）　在本市城市规划区外国有土地上从事房地产开发经营，实施房地产开发经营管理，参照本规定执行。
参照执行与事项核对
-/
def check_40da93d32d88_25 : Rule :=
  ⟨none, "在本市城市规划区外国有土地上从事房地产开发经营，实施房地产开发经营管理", .byReference, "本规定执行", false⟩
theorem rule_40da93d32d88_25 (e : Evidence) :
    review check_40da93d32d88_25 e = expected check_40da93d32d88_25 ↔ applies check_40da93d32d88_25 e :=
  conclusion_iff check_40da93d32d88_25 e
example : tests check_40da93d32d88_25 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第二条（节选）　本条例适用于市、县（含县级市，下同）人民政府所在地城市建成区内停车设施的规划、建设、管理和机动车停车行为的管理。
直接适用与事项核对
-/
def check_5464e99e9e12_2 : Rule :=
  ⟨none, "市、县（含县级市，下同）人民政府所在地城市建成区内停车设施的规划、建设、管理和机动车停车行为的管理", .direct, "本条例", false⟩
theorem rule_5464e99e9e12_2 (e : Evidence) :
    review check_5464e99e9e12_2 e = expected check_5464e99e9e12_2 ↔ applies check_5464e99e9e12_2 e :=
  conclusion_iff check_5464e99e9e12_2 e
example : tests check_5464e99e9e12_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
