import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第二条（节选）　本条例适用于本市行政区域内城市、镇规划区合法建设并投入使用房屋的使用安全管理。
独立分句的直接适用与事项核对
-/
def check_5c720787244a_2 : Rule :=
  ⟨some "本市行政区域内", "城市、镇规划区合法建设并投入使用房屋的使用安全管理", .direct, "本条例", false⟩
theorem rule_5c720787244a_2 (e : Evidence) :
    review check_5c720787244a_2 e = expected check_5c720787244a_2 ↔ applies check_5c720787244a_2 e :=
  conclusion_iff check_5c720787244a_2 e
example : tests check_5c720787244a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第二条（节选）　本条例适用于磨盘山水库饮用水水源（以下简称水源）的保护。
独立分句的直接适用与事项核对
-/
def check_11efe21df3fe_2 : Rule :=
  ⟨none, "磨盘山水库饮用水水源（以下简称水源）的保护", .direct, "本条例", false⟩
theorem rule_11efe21df3fe_2 (e : Evidence) :
    review check_11efe21df3fe_2 e = expected check_11efe21df3fe_2 ↔ applies check_11efe21df3fe_2 e :=
  conclusion_iff check_11efe21df3fe_2 e
example : tests check_11efe21df3fe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
