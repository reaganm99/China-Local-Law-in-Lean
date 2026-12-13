import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第二条（节选）　本条例适用于揭阳古城的规划、保护、管理和利用等活动。
直接适用与事项核对
-/
def check_be9b879c95b4_2 : Rule :=
  ⟨none, "揭阳古城的规划、保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_be9b879c95b4_2 (e : Evidence) :
    review check_be9b879c95b4_2 e = expected check_be9b879c95b4_2 ↔ applies check_be9b879c95b4_2 e :=
  conclusion_iff check_be9b879c95b4_2 e
example : tests check_be9b879c95b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七十八条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_7c8889f3aa24_78 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_7c8889f3aa24_78 (e : Evidence) :
    review check_7c8889f3aa24_78 e = expected check_7c8889f3aa24_78 ↔ applies check_7c8889f3aa24_78 e :=
  conclusion_iff check_7c8889f3aa24_78 e
example : tests check_7c8889f3aa24_78 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
