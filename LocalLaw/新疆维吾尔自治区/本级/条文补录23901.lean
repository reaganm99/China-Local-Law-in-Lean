import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《库车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b069cf8b83553
原文节选
第二条（节选）　本条例适用于经国务院批准的库车经济技术开发区（以下简称经开区）的规划建设、产业发展、服务保障以及相关监督管理等活动。
本地文件明列的适用事项或地域
-/
def check_97bf0be8645e_2 : Rule :=
  ⟨none, "经国务院批准的库车经济技术开发区（以下简称经开区）的规划建设、产业发展、服务保障以及相关监督管理等活动", .direct, "本条例", false⟩
theorem rule_97bf0be8645e_2 (e : Evidence) :
    review check_97bf0be8645e_2 e = expected check_97bf0be8645e_2 ↔ applies check_97bf0be8645e_2 e :=
  conclusion_iff check_97bf0be8645e_2 e
example : tests check_97bf0be8645e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二条（节选）　本条例适用于经国务院批准设立的石河子经济技术开发区（似下简称开发区）的建设和管理。
本地文件明列的适用事项或地域
-/
def check_a07bc7351f03_2 : Rule :=
  ⟨none, "经国务院批准设立的石河子经济技术开发区（似下简称开发区）的建设和管理", .direct, "本条例", false⟩
theorem rule_a07bc7351f03_2 (e : Evidence) :
    review check_a07bc7351f03_2 e = expected check_a07bc7351f03_2 ↔ applies check_a07bc7351f03_2 e :=
  conclusion_iff check_a07bc7351f03_2 e
example : tests check_a07bc7351f03_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二条（节选）　本条例适用于经国务院批准设立的阿拉尔经济技术开发区（以下简称开发区）。
本地文件明列的适用事项或地域
-/
def check_5e04ada246c0_2 : Rule :=
  ⟨none, "经国务院批准设立的阿拉尔经济技术开发区（以下简称开发区）", .direct, "本条例", false⟩
theorem rule_5e04ada246c0_2 (e : Evidence) :
    review check_5e04ada246c0_2 e = expected check_5e04ada246c0_2 ↔ applies check_5e04ada246c0_2 e :=
  conclusion_iff check_5e04ada246c0_2 e
example : tests check_5e04ada246c0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
