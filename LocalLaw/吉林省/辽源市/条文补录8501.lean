import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第二条（节选）　本条例适用于本市城市建成区内对建筑外立面开展维护、装饰、改造、利用等影响城市容貌的活动与监督管理。
直接适用与事项核对
-/
def check_6e7b49deac7d_2 : Rule :=
  ⟨some "本市城市建成区内", "对建筑外立面开展维护、装饰、改造、利用等影响城市容貌的活动与监督管理", .direct, "本条例", false⟩
theorem rule_6e7b49deac7d_2 (e : Evidence) :
    review check_6e7b49deac7d_2 e = expected check_6e7b49deac7d_2 ↔ applies check_6e7b49deac7d_2 e :=
  conclusion_iff check_6e7b49deac7d_2 e
example : tests check_6e7b49deac7d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二条（节选）　本条例适用于本市城市规划区内种植和养护树木、花草等城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_d5bbabc1c327_2 : Rule :=
  ⟨some "本市城市规划区内", "种植和养护树木、花草等城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_d5bbabc1c327_2 (e : Evidence) :
    review check_d5bbabc1c327_2 e = expected check_d5bbabc1c327_2 ↔ applies check_d5bbabc1c327_2 e :=
  conclusion_iff check_d5bbabc1c327_2 e
example : tests check_d5bbabc1c327_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽源市柞蚕产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018418bae9f432fa
原文节选
第二条（节选）　本市行政区域内柞蚕产业规划和产业扶持，蚕场建设和管理，柞蚕生产、经营和加工活动适用本条例。
直接适用与事项核对
-/
def check_70e8aa592c56_2 : Rule :=
  ⟨some "本市行政区域内", "柞蚕产业规划和产业扶持，蚕场建设和管理，柞蚕生产、经营和加工活动", .direct, "本条例", false⟩
theorem rule_70e8aa592c56_2 (e : Evidence) :
    review check_70e8aa592c56_2 e = expected check_70e8aa592c56_2 ↔ applies check_70e8aa592c56_2 e :=
  conclusion_iff check_70e8aa592c56_2 e
example : tests check_70e8aa592c56_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二条（节选）　煤矿文化遗产的确定、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_734a06b70d45_2 : Rule :=
  ⟨none, "煤矿文化遗产的确定、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_734a06b70d45_2 (e : Evidence) :
    review check_734a06b70d45_2 e = expected check_734a06b70d45_2 ↔ applies check_734a06b70d45_2 e :=
  conclusion_iff check_734a06b70d45_2 e
example : tests check_734a06b70d45_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
