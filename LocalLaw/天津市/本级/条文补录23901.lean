import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第三十六条（节选）　本办法关于区、县人民政府统计管理职权的规定，适用于天津经济技术开发区、天津港保税区和天津新技术产业园区管理机构。
本地文件明列的适用事项或地域
-/
def check_4f213ae6c14b_36 : Rule :=
  ⟨none, "天津经济技术开发区、天津港保税区和天津新技术产业园区管理机构", .direct, "本办法关于区、县人民政府统计管理职权的规定", false⟩
theorem rule_4f213ae6c14b_36 (e : Evidence) :
    review check_4f213ae6c14b_36 e = expected check_4f213ae6c14b_36 ↔ applies check_4f213ae6c14b_36 e :=
  conclusion_iff check_4f213ae6c14b_36 e
example : tests check_4f213ae6c14b_36 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
