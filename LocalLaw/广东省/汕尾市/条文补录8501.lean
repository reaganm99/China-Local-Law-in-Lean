import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第三十二条（节选）　个体工商户的信用促进及相关工作参照本条例执行。
参照执行与事项核对
-/
def check_80f3ed62bca2_32 : Rule :=
  ⟨none, "个体工商户的信用促进及相关工作", .byReference, "本条例执行", false⟩
theorem rule_80f3ed62bca2_32 (e : Evidence) :
    review check_80f3ed62bca2_32 e = expected check_80f3ed62bca2_32 ↔ applies check_80f3ed62bca2_32 e :=
  conclusion_iff check_80f3ed62bca2_32 e
example : tests check_80f3ed62bca2_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_689b32c685c6_54 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_689b32c685c6_54 (e : Evidence) :
    review check_689b32c685c6_54 e = expected check_689b32c685c6_54 ↔ applies check_689b32c685c6_54 e :=
  conclusion_iff check_689b32c685c6_54 e
example : tests check_689b32c685c6_54 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《汕尾市品清湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338
原文节选
第二条（节选）　本条例适用于品清湖的生态环境保护活动，范围包括品清湖海域和沿岸陆域影响区。
直接适用与事项核对
-/
def check_413127287423_2 : Rule :=
  ⟨none, "品清湖的生态环境保护活动，范围包括品清湖海域和沿岸陆域影响区", .direct, "本条例", false⟩
theorem rule_413127287423_2 (e : Evidence) :
    review check_413127287423_2 e = expected check_413127287423_2 ↔ applies check_413127287423_2 e :=
  conclusion_iff check_413127287423_2 e
example : tests check_413127287423_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《汕尾市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5
原文节选
第二条（节选）　本条例适用于本市行政区域内的城市、县城建成区以及依法实施城市化管理的其他区域内对城市规划实施、市政公共设施、环境保护、道路交通、应急等公共事务和秩序进行管理、服务的活动。
直接适用与事项核对
-/
def check_a24f30ef88c4_2 : Rule :=
  ⟨some "本市行政区域内", "的城市、县城建成区以及依法实施城市化管理的其他区域内对城市规划实施、市政公共设施、环境保护、道路交通、应急等公共事务和秩序进行管理、服务的活动", .direct, "本条例", false⟩
theorem rule_a24f30ef88c4_2 (e : Evidence) :
    review check_a24f30ef88c4_2 e = expected check_a24f30ef88c4_2 ↔ applies check_a24f30ef88c4_2 e :=
  conclusion_iff check_a24f30ef88c4_2 e
example : tests check_a24f30ef88c4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
