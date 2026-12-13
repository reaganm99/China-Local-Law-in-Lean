import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第六十八条（节选）　市人民代表大会常务委员会审查报送备案的政府规章和其他规范性文件，适用《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》。
文内指定范围与直接适用
-/
def check_0250b44c6cf1_68 : Rule :=
  ⟨none, "市人民代表大会常务委员会审查报送备案的政府规章和其他规范性文件", .direct, "《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》", false⟩
theorem rule_0250b44c6cf1_68 (e : Evidence) :
    review check_0250b44c6cf1_68 e = expected check_0250b44c6cf1_68 ↔ applies check_0250b44c6cf1_68 e :=
  conclusion_iff check_0250b44c6cf1_68 e
example : tests check_0250b44c6cf1_68 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
