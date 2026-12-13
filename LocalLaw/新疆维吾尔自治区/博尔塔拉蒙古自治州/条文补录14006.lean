import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二条（节选）　本条例适用于博尔塔拉河流域的规划、保护、开发、利用和管理等活动。
直接适用与事项核对
-/
def check_eb6ce32262eb_2 : Rule :=
  ⟨none, "博尔塔拉河流域的规划、保护、开发、利用和管理等活动", .direct, "本条例", false⟩
theorem rule_eb6ce32262eb_2 (e : Evidence) :
    review check_eb6ce32262eb_2 e = expected check_eb6ce32262eb_2 ↔ applies check_eb6ce32262eb_2 e :=
  conclusion_iff check_eb6ce32262eb_2 e
example : tests check_eb6ce32262eb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第二条（节选）　达勒特古城遗址的保护、管理、文化传承和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_3c7bcf4807aa_2 : Rule :=
  ⟨none, "达勒特古城遗址的保护、管理、文化传承和利用等活动", .direct, "本条例", false⟩
theorem rule_3c7bcf4807aa_2 (e : Evidence) :
    review check_3c7bcf4807aa_2 e = expected check_3c7bcf4807aa_2 ↔ applies check_3c7bcf4807aa_2 e :=
  conclusion_iff check_3c7bcf4807aa_2 e
example : tests check_3c7bcf4807aa_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
