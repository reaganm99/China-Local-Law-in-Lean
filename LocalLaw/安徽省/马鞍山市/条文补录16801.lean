import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第二条（节选）　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。
独立分句的直接适用与事项核对
-/
def check_314279e63fed_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动", .direct, "本规定", false⟩
theorem rule_314279e63fed_2 (e : Evidence) :
    review check_314279e63fed_2 e = expected check_314279e63fed_2 ↔ applies check_314279e63fed_2 e :=
  conclusion_iff check_314279e63fed_2 e
example : tests check_314279e63fed_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第二条（节选）　本条例适用于本市行政区域内犬只的免疫、登记、饲养、收留、领养、经营以及相关管理活动。
独立分句的直接适用与事项核对
-/
def check_816d71ce1a18_2 : Rule :=
  ⟨some "本市行政区域内", "犬只的免疫、登记、饲养、收留、领养、经营以及相关管理活动", .direct, "本条例", false⟩
theorem rule_816d71ce1a18_2 (e : Evidence) :
    review check_816d71ce1a18_2 e = expected check_816d71ce1a18_2 ↔ applies check_816d71ce1a18_2 e :=
  conclusion_iff check_816d71ce1a18_2 e
example : tests check_816d71ce1a18_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
