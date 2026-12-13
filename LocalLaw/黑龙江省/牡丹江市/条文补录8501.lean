import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_6a4070e826e5_71 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_6a4070e826e5_71 (e : Evidence) :
    review check_6a4070e826e5_71 e = expected check_6a4070e826e5_71 ↔ applies check_6a4070e826e5_71 e :=
  conclusion_iff check_6a4070e826e5_71 e
example : tests check_6a4070e826e5_71 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第三十一条（节选）　非住宅物业管理，参照本条例执行。
参照执行与事项核对
-/
def check_e0f78c6b535f_31 : Rule :=
  ⟨none, "非住宅物业管理", .byReference, "本条例执行", false⟩
theorem rule_e0f78c6b535f_31 (e : Evidence) :
    review check_e0f78c6b535f_31 e = expected check_e0f78c6b535f_31 ↔ applies check_e0f78c6b535f_31 e :=
  conclusion_iff check_e0f78c6b535f_31 e
example : tests check_e0f78c6b535f_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第三条（节选）　本市市区餐厨废弃物的投放、收运、处置以及相关监督管理活动，适用本条例。
直接适用与事项核对
-/
def check_124fd57301a6_3 : Rule :=
  ⟨none, "本市市区餐厨废弃物的投放、收运、处置以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_124fd57301a6_3 (e : Evidence) :
    review check_124fd57301a6_3 e = expected check_124fd57301a6_3 ↔ applies check_124fd57301a6_3 e :=
  conclusion_iff check_124fd57301a6_3 e
example : tests check_124fd57301a6_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
