import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第二条（节选）　本市行政区域内城市建成区以外的垃圾、污水、废弃物等的收集、处理和村容村貌的日常维护等活动，适用本条例。
直接适用与事项核对
-/
def check_27e85ef42534_2 : Rule :=
  ⟨some "本市行政区域内", "城市建成区以外的垃圾、污水、废弃物等的收集、处理和村容村貌的日常维护等活动", .direct, "本条例", false⟩
theorem rule_27e85ef42534_2 (e : Evidence) :
    review check_27e85ef42534_2 e = expected check_27e85ef42534_2 ↔ applies check_27e85ef42534_2 e :=
  conclusion_iff check_27e85ef42534_2 e
example : tests check_27e85ef42534_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第三条（节选）　城市水体公园、人工湿地的管理和保护适用本条例。
直接适用与事项核对
-/
def check_92702e30a3cb_3 : Rule :=
  ⟨none, "城市水体公园、人工湿地的管理和保护", .direct, "本条例", false⟩
theorem rule_92702e30a3cb_3 (e : Evidence) :
    review check_92702e30a3cb_3 e = expected check_92702e30a3cb_3 ↔ applies check_92702e30a3cb_3 e :=
  conclusion_iff check_92702e30a3cb_3 e
example : tests check_92702e30a3cb_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昭通市城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372
原文节选
第二条（节选）　市、县两级人民政府所在地城市规划区内的城市管理活动，适用本条例。
直接适用与事项核对
-/
def check_7e1e9b627027_2 : Rule :=
  ⟨none, "市、县两级人民政府所在地城市规划区内的城市管理活动", .direct, "本条例", false⟩
theorem rule_7e1e9b627027_2 (e : Evidence) :
    review check_7e1e9b627027_2 e = expected check_7e1e9b627027_2 ↔ applies check_7e1e9b627027_2 e :=
  conclusion_iff check_7e1e9b627027_2 e
example : tests check_7e1e9b627027_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
