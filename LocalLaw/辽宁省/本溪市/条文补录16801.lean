import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二条（节选）　在本市城市规划区国有土地范围内，城市房屋室内装饰装修活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_41179af19f2f_2 : Rule :=
  ⟨none, "在本市城市规划区国有土地范围内，城市房屋室内装饰装修活动", .direct, "本条例", false⟩
theorem rule_41179af19f2f_2 (e : Evidence) :
    review check_41179af19f2f_2 e = expected check_41179af19f2f_2 ↔ applies check_41179af19f2f_2 e :=
  conclusion_iff check_41179af19f2f_2 e
example : tests check_41179af19f2f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二条（节选）　本溪湖工业遗产群和本市行政区域内其它与本溪湖工业遗产群相关的工业遗产的保护、管理、利用活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_316188302870_2 : Rule :=
  ⟨none, "本溪湖工业遗产群和本市行政区域内其它与本溪湖工业遗产群相关的工业遗产的保护、管理、利用活动", .direct, "本条例", false⟩
theorem rule_316188302870_2 (e : Evidence) :
    review check_316188302870_2 e = expected check_316188302870_2 ↔ applies check_316188302870_2 e :=
  conclusion_iff check_316188302870_2 e
example : tests check_316188302870_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
