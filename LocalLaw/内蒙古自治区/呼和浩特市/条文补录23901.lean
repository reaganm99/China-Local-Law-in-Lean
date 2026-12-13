import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第三条（节选）　本条例适用于本市燃气的规划与建设、经营与服务、器具管理与燃气使用、设施与运输安全、监督检查、应急处置与事故调查以及其他相关管理活动。
本地文件明列的适用事项或地域
-/
def check_88d370355f8e_3 : Rule :=
  ⟨none, "本市燃气的规划与建设、经营与服务、器具管理与燃气使用、设施与运输安全、监督检查、应急处置与事故调查以及其他相关管理活动", .direct, "本条例", false⟩
theorem rule_88d370355f8e_3 (e : Evidence) :
    review check_88d370355f8e_3 e = expected check_88d370355f8e_3 ↔ applies check_88d370355f8e_3 e :=
  conclusion_iff check_88d370355f8e_3 e
example : tests check_88d370355f8e_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二条（节选）　本条例适用于经国务院批准设立的呼和浩特经济技术开发区（以下简称开发区）的规划建设、产业发展、服务保障以及相关监督管理等活动。
本地文件明列的适用事项或地域
-/
def check_0cf026b22bab_2 : Rule :=
  ⟨none, "经国务院批准设立的呼和浩特经济技术开发区（以下简称开发区）的规划建设、产业发展、服务保障以及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_0cf026b22bab_2 (e : Evidence) :
    review check_0cf026b22bab_2 e = expected check_0cf026b22bab_2 ↔ applies check_0cf026b22bab_2 e :=
  conclusion_iff check_0cf026b22bab_2 e
example : tests check_0cf026b22bab_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
