import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_7ec086671e9d_49 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_7ec086671e9d_49 (e : Evidence) :
    review check_7ec086671e9d_49 e = expected check_7ec086671e9d_49 ↔ applies check_7ec086671e9d_49 e :=
  conclusion_iff check_7ec086671e9d_49 e
example : tests check_7ec086671e9d_49 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第二条（节选）　本条例适用于惠州西湖风景名胜区的规划、保护、利用和管理。
直接适用与事项核对
-/
def check_ac2da1bd71ad_2 : Rule :=
  ⟨none, "惠州西湖风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_ac2da1bd71ad_2 (e : Evidence) :
    review check_ac2da1bd71ad_2 e = expected check_ac2da1bd71ad_2 ↔ applies check_ac2da1bd71ad_2 e :=
  conclusion_iff check_ac2da1bd71ad_2 e
example : tests check_ac2da1bd71ad_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
