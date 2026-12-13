import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第二条（节选）　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_ec363f4c69fb_2 : Rule :=
  ⟨some "本市行政区域内", "犬只的饲养、经营以及相关管理活动", .direct, "本条例", false⟩
theorem rule_ec363f4c69fb_2 (e : Evidence) :
    review check_ec363f4c69fb_2 e = expected check_ec363f4c69fb_2 ↔ applies check_ec363f4c69fb_2 e :=
  conclusion_iff check_ec363f4c69fb_2 e
example : tests check_ec363f4c69fb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第四十八条（节选）　地下国防通信管线不适用本条例。
独立分句的排除适用与事项核对
-/
def check_526bc4b7236d_48 : Rule :=
  ⟨none, "地下国防通信管线", .exclude, "本条例", false⟩
theorem rule_526bc4b7236d_48 (e : Evidence) :
    review check_526bc4b7236d_48 e = expected check_526bc4b7236d_48 ↔ applies check_526bc4b7236d_48 e :=
  conclusion_iff check_526bc4b7236d_48 e
example : tests check_526bc4b7236d_48 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第四十九条（节选）　长沙县、浏阳市、宁乡市地下管线管理参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_526bc4b7236d_49 : Rule :=
  ⟨none, "长沙县、浏阳市、宁乡市地下管线管理", .byReference, "本条例执行", false⟩
theorem rule_526bc4b7236d_49 (e : Evidence) :
    review check_526bc4b7236d_49 e = expected check_526bc4b7236d_49 ↔ applies check_526bc4b7236d_49 e :=
  conclusion_iff check_526bc4b7236d_49 e
example : tests check_526bc4b7236d_49 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第二条（节选）　本市市区内摩托车、电动车、电动自行车、货运机动车的通行管理，适用本规定。
独立分句的直接适用与事项核对
-/
def check_35bf5e19674b_2 : Rule :=
  ⟨some "本市市区内", "摩托车、电动车、电动自行车、货运机动车的通行管理", .direct, "本规定", false⟩
theorem rule_35bf5e19674b_2 (e : Evidence) :
    review check_35bf5e19674b_2 e = expected check_35bf5e19674b_2 ↔ applies check_35bf5e19674b_2 e :=
  conclusion_iff check_35bf5e19674b_2 e
example : tests check_35bf5e19674b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第二条（节选）　本市行政区域内燃气规划与建设，燃气经营、服务与使用，燃气设施与燃气燃烧器具管理，燃气安全事故预防与处置以及相关管理活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_a17f0c8551a5_2 : Rule :=
  ⟨some "本市行政区域内", "燃气规划与建设，燃气经营、服务与使用，燃气设施与燃气燃烧器具管理，燃气安全事故预防与处置以及相关管理活动", .direct, "本条例", false⟩
theorem rule_a17f0c8551a5_2 (e : Evidence) :
    review check_a17f0c8551a5_2 e = expected check_a17f0c8551a5_2 ↔ applies check_a17f0c8551a5_2 e :=
  conclusion_iff check_a17f0c8551a5_2 e
example : tests check_a17f0c8551a5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第二条（节选）　本市行政区域内院前医疗急救及其相关管理活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_83b81b3316f7_2 : Rule :=
  ⟨some "本市行政区域内", "院前医疗急救及其相关管理活动", .direct, "本条例", false⟩
theorem rule_83b81b3316f7_2 (e : Evidence) :
    review check_83b81b3316f7_2 e = expected check_83b81b3316f7_2 ↔ applies check_83b81b3316f7_2 e :=
  conclusion_iff check_83b81b3316f7_2 e
example : tests check_83b81b3316f7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
