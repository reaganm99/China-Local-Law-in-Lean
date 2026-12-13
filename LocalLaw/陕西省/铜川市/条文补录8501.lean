import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第三条（节选）　本条例适用于本市市区与城市公共供水管网连接的二次供水及其管理活动。
直接适用与事项核对
-/
def check_08fe3243240e_3 : Rule :=
  ⟨none, "本市市区与城市公共供水管网连接的二次供水及其管理活动", .direct, "本条例", false⟩
theorem rule_08fe3243240e_3 (e : Evidence) :
    review check_08fe3243240e_3 e = expected check_08fe3243240e_3 ↔ applies check_08fe3243240e_3 e :=
  conclusion_iff check_08fe3243240e_3 e
example : tests check_08fe3243240e_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第三十二条（节选）　市区外二次供水管理参照本条例执行。
参照执行与事项核对
-/
def check_08fe3243240e_32 : Rule :=
  ⟨none, "市区外二次供水管理", .byReference, "本条例执行", false⟩
theorem rule_08fe3243240e_32 (e : Evidence) :
    review check_08fe3243240e_32 e = expected check_08fe3243240e_32 ↔ applies check_08fe3243240e_32 e :=
  conclusion_iff check_08fe3243240e_32 e
example : tests check_08fe3243240e_32 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第二条（节选）　本市陕甘边根据地照金革命旧址的保护、管理、利用等活动，适用本条例。
直接适用与事项核对
-/
def check_0b59817a509b_2 : Rule :=
  ⟨none, "本市陕甘边根据地照金革命旧址的保护、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_0b59817a509b_2 (e : Evidence) :
    review check_0b59817a509b_2 e = expected check_0b59817a509b_2 ↔ applies check_0b59817a509b_2 e :=
  conclusion_iff check_0b59817a509b_2 e
example : tests check_0b59817a509b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第四十条（节选）　本市行政区域内其他革命旧址的保护、管理、利用，参照本条例规定执行。
参照执行与事项核对
-/
def check_0b59817a509b_40 : Rule :=
  ⟨some "本市行政区域内", "其他革命旧址的保护、管理、利用", .byReference, "本条例规定执行", false⟩
theorem rule_0b59817a509b_40 (e : Evidence) :
    review check_0b59817a509b_40 e = expected check_0b59817a509b_40 ↔ applies check_0b59817a509b_40 e :=
  conclusion_iff check_0b59817a509b_40 e
example : tests check_0b59817a509b_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
