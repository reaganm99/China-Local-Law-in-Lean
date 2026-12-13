import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第六十四条（节选）　常务委员会审查报送备案的政府规章和其他规范性文件，适用《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》。
文内指定范围与直接适用
-/
def check_68191288a642_64 : Rule :=
  ⟨none, "常务委员会审查报送备案的政府规章和其他规范性文件", .direct, "《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》", false⟩
theorem rule_68191288a642_64 (e : Evidence) :
    review check_68191288a642_64 e = expected check_68191288a642_64 ↔ applies check_68191288a642_64 e :=
  conclusion_iff check_68191288a642_64 e
example : tests check_68191288a642_64 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
