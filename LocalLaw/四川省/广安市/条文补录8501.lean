import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二条（节选）　本条例适用于本市行政区域内城市规划区的绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_95a3f9332520_2 : Rule :=
  ⟨some "本市行政区域内", "城市规划区的绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_95a3f9332520_2 (e : Evidence) :
    review check_95a3f9332520_2 e = expected check_95a3f9332520_2 ↔ applies check_95a3f9332520_2 e :=
  conclusion_iff check_95a3f9332520_2 e
example : tests check_95a3f9332520_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第二条（节选）　市、县（市、区）城市规划区内海绵城市的规划建设、运行维护和监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_5e4999fb96d6_2 : Rule :=
  ⟨none, "市、县（市、区）城市规划区内海绵城市的规划建设、运行维护和监督管理等活动", .direct, "本条例", false⟩
theorem rule_5e4999fb96d6_2 (e : Evidence) :
    review check_5e4999fb96d6_2 e = expected check_5e4999fb96d6_2 ↔ applies check_5e4999fb96d6_2 e :=
  conclusion_iff check_5e4999fb96d6_2 e
example : tests check_5e4999fb96d6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
