import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第二条（节选）　本条例适用于本市行政区域犬只的免疫、登记、饲养、收容、经营及其相关管理活动。
独立分句的直接适用与事项核对
-/
def check_d62ee5de5ed7_2 : Rule :=
  ⟨none, "本市行政区域犬只的免疫、登记、饲养、收容、经营及其相关管理活动", .direct, "本条例", false⟩
theorem rule_d62ee5de5ed7_2 (e : Evidence) :
    review check_d62ee5de5ed7_2 e = expected check_d62ee5de5ed7_2 ↔ applies check_d62ee5de5ed7_2 e :=
  conclusion_iff check_d62ee5de5ed7_2 e
example : tests check_d62ee5de5ed7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_44fe35306cd6_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_44fe35306cd6_2 (e : Evidence) :
    review check_44fe35306cd6_2 e = expected check_44fe35306cd6_2 ↔ applies check_44fe35306cd6_2 e :=
  conclusion_iff check_44fe35306cd6_2 e
example : tests check_44fe35306cd6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二条（节选）　本市行政区域内制定和实施村庄规划、进行村庄建设管理活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_b75d8a82e50c_2 : Rule :=
  ⟨some "本市行政区域内", "制定和实施村庄规划、进行村庄建设管理活动", .direct, "本条例", false⟩
theorem rule_b75d8a82e50c_2 (e : Evidence) :
    review check_b75d8a82e50c_2 e = expected check_b75d8a82e50c_2 ↔ applies check_b75d8a82e50c_2 e :=
  conclusion_iff check_b75d8a82e50c_2 e
example : tests check_b75d8a82e50c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
