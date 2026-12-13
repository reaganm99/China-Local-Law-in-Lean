import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3416fc61315e_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关活动", .direct, "本条例", false⟩
theorem rule_3416fc61315e_2 (e : Evidence) :
    review check_3416fc61315e_2 e = expected check_3416fc61315e_2 ↔ applies check_3416fc61315e_2 e :=
  conclusion_iff check_3416fc61315e_2 e
example : tests check_3416fc61315e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第二条（节选）　本市邗江区、广陵区、江都区和扬州经济技术开发区、蜀冈—瘦西湖风景名胜区、生态科技新城管理区域的停车场规划、建设、使用、管理以及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0512061ac914_2 : Rule :=
  ⟨none, "本市邗江区、广陵区、江都区和扬州经济技术开发区、蜀冈—瘦西湖风景名胜区、生态科技新城管理区域的停车场规划、建设、使用、管理以及相关活动", .direct, "本条例", false⟩
theorem rule_0512061ac914_2 (e : Evidence) :
    review check_0512061ac914_2 e = expected check_0512061ac914_2 ↔ applies check_0512061ac914_2 e :=
  conclusion_iff check_0512061ac914_2 e
example : tests check_0512061ac914_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
