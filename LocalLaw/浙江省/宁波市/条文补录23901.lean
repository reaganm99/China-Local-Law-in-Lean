import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第二条（节选）　本条例适用于经省人民政府批准设立的宁波东钱湖旅游度假区（以下简称度假区）。
本地文件明列的适用事项或地域
-/
def check_12f93dcd5b03_2 : Rule :=
  ⟨none, "经省人民政府批准设立的宁波东钱湖旅游度假区（以下简称度假区）", .direct, "本条例", false⟩
theorem rule_12f93dcd5b03_2 (e : Evidence) :
    review check_12f93dcd5b03_2 e = expected check_12f93dcd5b03_2 ↔ applies check_12f93dcd5b03_2 e :=
  conclusion_iff check_12f93dcd5b03_2 e
example : tests check_12f93dcd5b03_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
