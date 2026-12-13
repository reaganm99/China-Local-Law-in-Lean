import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二条（节选）　本市行政区域内卫河流域的水生态保护和防洪减灾活动适用本条例；
直接适用与事项核对
-/
def check_47cf90c40795_2 : Rule :=
  ⟨some "本市行政区域内", "卫河流域的水生态保护和防洪减灾活动", .direct, "本条例", false⟩
theorem rule_47cf90c40795_2 (e : Evidence) :
    review check_47cf90c40795_2 e = expected check_47cf90c40795_2 ↔ applies check_47cf90c40795_2 e :=
  conclusion_iff check_47cf90c40795_2 e
example : tests check_47cf90c40795_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第二条（节选）　本条例适用于本市城市规划区内公园绿地、附属绿地、防护绿地、生产绿地、其他绿地以及建（构）筑物附属绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_8fc54c951ed8_2 : Rule :=
  ⟨some "本市城市规划区内", "公园绿地、附属绿地、防护绿地、生产绿地、其他绿地以及建（构）筑物附属绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_8fc54c951ed8_2 (e : Evidence) :
    review check_8fc54c951ed8_2 e = expected check_8fc54c951ed8_2 ↔ applies check_8fc54c951ed8_2 e :=
  conclusion_iff check_8fc54c951ed8_2 e
example : tests check_8fc54c951ed8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第三十二条（节选）　本市行政区域内非居民和自建二次供水设施的规划、建设、运行以及水质管理活动可以参照本条例执行。
可选参照与事项核对
-/
def check_2d399d8d95c9_32 : Rule :=
  ⟨some "本市行政区域内", "非居民和自建二次供水设施的规划、建设、运行以及水质管理活动", .optional, "本条例执行", false⟩
theorem rule_2d399d8d95c9_32 (e : Evidence) :
    review check_2d399d8d95c9_32 e = expected check_2d399d8d95c9_32 ↔ applies check_2d399d8d95c9_32 e :=
  conclusion_iff check_2d399d8d95c9_32 e
example : tests check_2d399d8d95c9_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
