import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第三条（节选）　本条例适用于经开区的组织和个人，以及经开区外在经开区从事与本条例相关活动的组织和个人。
本地文件明列的适用事项或地域
-/
def check_757eb7f43d28_3 : Rule :=
  ⟨none, "经开区的组织和个人，以及经开区外在经开区从事与本条例相关活动的组织和个人", .direct, "本条例", false⟩
theorem rule_757eb7f43d28_3 (e : Evidence) :
    review check_757eb7f43d28_3 e = expected check_757eb7f43d28_3 ↔ applies check_757eb7f43d28_3 e :=
  conclusion_iff check_757eb7f43d28_3 e
example : tests check_757eb7f43d28_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第三条（节选）　本条例适用于高新区的组织和个人，以及高新区外在高新区从事与本条例相关活动的组织和个人。
本地文件明列的适用事项或地域
-/
def check_6603e1f86389_3 : Rule :=
  ⟨none, "高新区的组织和个人，以及高新区外在高新区从事与本条例相关活动的组织和个人", .direct, "本条例", false⟩
theorem rule_6603e1f86389_3 (e : Evidence) :
    review check_6603e1f86389_3 e = expected check_6603e1f86389_3 ↔ applies check_6603e1f86389_3 e :=
  conclusion_iff check_6603e1f86389_3 e
example : tests check_6603e1f86389_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
