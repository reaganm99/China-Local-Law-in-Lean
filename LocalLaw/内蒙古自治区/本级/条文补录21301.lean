import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第八十六条（节选）　自治区人民代表大会常务委员会审查报送备案的政府规章和其他规范性文件，适用《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》。
文内指定范围与直接适用
-/
def check_da16ed88b4cb_86 : Rule :=
  ⟨none, "自治区人民代表大会常务委员会审查报送备案的政府规章和其他规范性文件", .direct, "《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》", false⟩
theorem rule_da16ed88b4cb_86 (e : Evidence) :
    review check_da16ed88b4cb_86 e = expected check_da16ed88b4cb_86 ↔ applies check_da16ed88b4cb_86 e :=
  conclusion_iff check_da16ed88b4cb_86 e
example : tests check_da16ed88b4cb_86 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第六十五条（节选）　自治区行政区域内从事草畜平衡和禁牧休牧活动，适用《内蒙古自治区草畜平衡和禁牧休牧条例》。
文内指定范围与直接适用
-/
def check_0a9b6a3c3d84_65 : Rule :=
  ⟨none, "自治区行政区域内从事草畜平衡和禁牧休牧活动", .direct, "《内蒙古自治区草畜平衡和禁牧休牧条例》", false⟩
theorem rule_0a9b6a3c3d84_65 (e : Evidence) :
    review check_0a9b6a3c3d84_65 e = expected check_0a9b6a3c3d84_65 ↔ applies check_0a9b6a3c3d84_65 e :=
  conclusion_iff check_0a9b6a3c3d84_65 e
example : tests check_0a9b6a3c3d84_65 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
