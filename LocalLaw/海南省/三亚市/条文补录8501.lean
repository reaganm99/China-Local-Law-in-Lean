import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会作出法规性决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_f499fe853f4c_65 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出法规性决定", .direct, "本条例的有关规定", true⟩
theorem rule_f499fe853f4c_65 (e : Evidence) :
    review check_f499fe853f4c_65 e = expected check_f499fe853f4c_65 ↔ applies check_f499fe853f4c_65 e :=
  conclusion_iff check_f499fe853f4c_65 e
example : tests check_f499fe853f4c_65 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯，不适用本规定。
排除适用与事项核对
-/
def check_c81e1785719e_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本规定", false⟩
theorem rule_c81e1785719e_2 (e : Evidence) :
    review check_c81e1785719e_2 e = expected check_c81e1785719e_2 ↔ applies check_c81e1785719e_2 e :=
  conclusion_iff check_c81e1785719e_2 e
example : tests check_c81e1785719e_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第二条（节选）　白鹭公园的规划、建设、保护和管理，适用本规定。
直接适用与事项核对
-/
def check_0ceddbb4cf84_2 : Rule :=
  ⟨none, "白鹭公园的规划、建设、保护和管理", .direct, "本规定", false⟩
theorem rule_0ceddbb4cf84_2 (e : Evidence) :
    review check_0ceddbb4cf84_2 e = expected check_0ceddbb4cf84_2 ↔ applies check_0ceddbb4cf84_2 e :=
  conclusion_iff check_0ceddbb4cf84_2 e
example : tests check_0ceddbb4cf84_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第三十一条（节选）　单位食堂等非经营性餐饮服务场所油烟污染防治及其监督管理活动，参照本办法执行。
参照执行与事项核对
-/
def check_314e030b4cd6_31 : Rule :=
  ⟨none, "单位食堂等非经营性餐饮服务场所油烟污染防治及其监督管理活动", .byReference, "本办法执行", false⟩
theorem rule_314e030b4cd6_31 (e : Evidence) :
    review check_314e030b4cd6_31 e = expected check_314e030b4cd6_31 ↔ applies check_314e030b4cd6_31 e :=
  conclusion_iff check_314e030b4cd6_31 e
example : tests check_314e030b4cd6_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
