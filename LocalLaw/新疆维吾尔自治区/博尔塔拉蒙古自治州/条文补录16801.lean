import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《博尔塔拉蒙古自治州农田防护林保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47
原文节选
第二条（节选）　本条例适用于自治州行政区域内农田防护林的规划、建设、保护、修复和管理。
独立分句的直接适用与事项核对
-/
def check_89e37bd3c846_2 : Rule :=
  ⟨some "自治州行政区域内", "农田防护林的规划、建设、保护、修复和管理", .direct, "本条例", false⟩
theorem rule_89e37bd3c846_2 (e : Evidence) :
    review check_89e37bd3c846_2 e = expected check_89e37bd3c846_2 ↔ applies check_89e37bd3c846_2 e :=
  conclusion_iff check_89e37bd3c846_2 e
example : tests check_89e37bd3c846_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第二条（节选）　本条例适用于阿拉山口综合保税区（以下简称综保区）的规划、建设、服务、管理和经营等活动。
独立分句的直接适用与事项核对
-/
def check_f42c88df1007_2 : Rule :=
  ⟨none, "阿拉山口综合保税区（以下简称综保区）的规划、建设、服务、管理和经营等活动", .direct, "本条例", false⟩
theorem rule_f42c88df1007_2 (e : Evidence) :
    review check_f42c88df1007_2 e = expected check_f42c88df1007_2 ↔ applies check_f42c88df1007_2 e :=
  conclusion_iff check_f42c88df1007_2 e
example : tests check_f42c88df1007_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
