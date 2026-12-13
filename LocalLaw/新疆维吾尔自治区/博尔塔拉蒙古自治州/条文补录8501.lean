import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第五十五条（节选）　自治州人民代表大会及其常务委员会作出有关地方性法规、自治条例和单行条例问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_1d541eeecafa_55 : Rule :=
  ⟨none, "自治州人民代表大会及其常务委员会作出有关地方性法规、自治条例和单行条例问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_1d541eeecafa_55 (e : Evidence) :
    review check_1d541eeecafa_55 e = expected check_1d541eeecafa_55 ↔ applies check_1d541eeecafa_55 e :=
  conclusion_iff check_1d541eeecafa_55 e
example : tests check_1d541eeecafa_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

end LocalLaw.Supplement
