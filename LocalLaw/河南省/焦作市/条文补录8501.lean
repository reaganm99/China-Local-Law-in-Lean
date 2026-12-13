import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_207f9aafe634_2 : Rule :=
  ⟨none, "本市实行城市化管理区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_207f9aafe634_2 (e : Evidence) :
    review check_207f9aafe634_2 e = expected check_207f9aafe634_2 ↔ applies check_207f9aafe634_2 e :=
  conclusion_iff check_207f9aafe634_2 e
example : tests check_207f9aafe634_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第二条（节选）　本条例适用于本市城市规划区、县（市）人民政府所在地规划区内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_49d37d16ddd2_2 : Rule :=
  ⟨none, "本市城市规划区、县（市）人民政府所在地规划区内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_49d37d16ddd2_2 (e : Evidence) :
    review check_49d37d16ddd2_2 e = expected check_49d37d16ddd2_2 ↔ applies check_49d37d16ddd2_2 e :=
  conclusion_iff check_49d37d16ddd2_2 e
example : tests check_49d37d16ddd2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第二条（节选）　本市大沙河保护区内的规划、建设、保护和管理，适用本条例。
直接适用与事项核对
-/
def check_dbc64dfbe1ad_2 : Rule :=
  ⟨none, "本市大沙河保护区内的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_dbc64dfbe1ad_2 (e : Evidence) :
    review check_dbc64dfbe1ad_2 e = expected check_dbc64dfbe1ad_2 ↔ applies check_dbc64dfbe1ad_2 e :=
  conclusion_iff check_dbc64dfbe1ad_2 e
example : tests check_dbc64dfbe1ad_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《焦作市大沙河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522
原文节选
第四十六条（节选）　本市行政区域内大沙河支流及相关区域的保护管理参照本条例执行。
参照执行与事项核对
-/
def check_dbc64dfbe1ad_46 : Rule :=
  ⟨some "本市行政区域内", "大沙河支流及相关区域的保护管理", .byReference, "本条例执行", false⟩
theorem rule_dbc64dfbe1ad_46 (e : Evidence) :
    review check_dbc64dfbe1ad_46 e = expected check_dbc64dfbe1ad_46 ↔ applies check_dbc64dfbe1ad_46 e :=
  conclusion_iff check_dbc64dfbe1ad_46 e
example : tests check_dbc64dfbe1ad_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
