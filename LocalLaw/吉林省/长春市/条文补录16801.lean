import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第二条（节选）　伊通河长春市城区段(以下简称伊通河城区段)的管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_e9fe6c53d35b_2 : Rule :=
  ⟨none, "伊通河长春市城区段(以下简称伊通河城区段)的管理", .direct, "本条例", false⟩
theorem rule_e9fe6c53d35b_2 (e : Evidence) :
    review check_e9fe6c53d35b_2 e = expected check_e9fe6c53d35b_2 ↔ applies check_e9fe6c53d35b_2 e :=
  conclusion_iff check_e9fe6c53d35b_2 e
example : tests check_e9fe6c53d35b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二条（节选）　地方性法规（以下简称法规）的制定、修改和废止，均适用本规定。
独立分句的直接适用与事项核对
-/
def check_3808b0159140_2 : Rule :=
  ⟨none, "地方性法规（以下简称法规）的制定、修改和废止", .direct, "本规定", false⟩
theorem rule_3808b0159140_2 (e : Evidence) :
    review check_3808b0159140_2 e = expected check_3808b0159140_2 ↔ applies check_3808b0159140_2 e :=
  conclusion_iff check_3808b0159140_2 e
example : tests check_3808b0159140_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第二条（节选）　本条例适用于本市市区内国有土地上依法交付使用的房屋安全管理。
独立分句的直接适用与事项核对
-/
def check_f9676546c285_2 : Rule :=
  ⟨some "本市市区内", "国有土地上依法交付使用的房屋安全管理", .direct, "本条例", false⟩
theorem rule_f9676546c285_2 (e : Evidence) :
    review check_f9676546c285_2 e = expected check_f9676546c285_2 ↔ applies check_f9676546c285_2 e :=
  conclusion_iff check_f9676546c285_2 e
example : tests check_f9676546c285_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第二条（节选）　本条例适用于长春莲花山生态旅游度假区（以下简称度假区）的保护、开发、建设和管理。
独立分句的直接适用与事项核对
-/
def check_1be11c7ab170_2 : Rule :=
  ⟨none, "长春莲花山生态旅游度假区（以下简称度假区）的保护、开发、建设和管理", .direct, "本条例", false⟩
theorem rule_1be11c7ab170_2 (e : Evidence) :
    review check_1be11c7ab170_2 e = expected check_1be11c7ab170_2 ↔ applies check_1be11c7ab170_2 e :=
  conclusion_iff check_1be11c7ab170_2 e
example : tests check_1be11c7ab170_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
