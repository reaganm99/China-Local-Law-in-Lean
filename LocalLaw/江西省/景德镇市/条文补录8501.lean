import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第二条（节选）　本市城市范围内地下管线的规划、建设、运行维护和档案信息管理等活动，适用本条例。
直接适用与事项核对
-/
def check_cb9c55c4cc90_2 : Rule :=
  ⟨none, "本市城市范围内地下管线的规划、建设、运行维护和档案信息管理等活动", .direct, "本条例", false⟩
theorem rule_cb9c55c4cc90_2 (e : Evidence) :
    review check_cb9c55c4cc90_2 e = expected check_cb9c55c4cc90_2 ↔ applies check_cb9c55c4cc90_2 e :=
  conclusion_iff check_cb9c55c4cc90_2 e
example : tests check_cb9c55c4cc90_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《景德镇市御窑厂遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101631e6e26e42a42
原文节选
第二条（节选）　本条例适用于御窑厂遗址的保护管理活动。
直接适用与事项核对
-/
def check_8e12f0863989_2 : Rule :=
  ⟨none, "御窑厂遗址的保护管理活动", .direct, "本条例", false⟩
theorem rule_8e12f0863989_2 (e : Evidence) :
    review check_8e12f0863989_2 e = expected check_8e12f0863989_2 ↔ applies check_8e12f0863989_2 e :=
  conclusion_iff check_8e12f0863989_2 e
example : tests check_8e12f0863989_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《景德镇市高岭-瑶里风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df7c011584e99
原文节选
第二条（节选）　风景名胜区的规划、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_c261f9d6802e_2 : Rule :=
  ⟨none, "风景名胜区的规划、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_c261f9d6802e_2 (e : Evidence) :
    review check_c261f9d6802e_2 e = expected check_c261f9d6802e_2 ↔ applies check_c261f9d6802e_2 e :=
  conclusion_iff check_c261f9d6802e_2 e
example : tests check_c261f9d6802e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
