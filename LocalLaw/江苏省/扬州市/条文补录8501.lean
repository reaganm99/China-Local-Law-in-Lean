import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第二条（节选）　在扬州古城居住、游览和从事生产经营、工程建设、旅游开发以及保护管理等活动，适用本条例。
直接适用与事项核对
-/
def check_234192e19514_2 : Rule :=
  ⟨none, "在扬州古城居住、游览和从事生产经营、工程建设、旅游开发以及保护管理等活动", .direct, "本条例", false⟩
theorem rule_234192e19514_2 (e : Evidence) :
    review check_234192e19514_2 e = expected check_234192e19514_2 ↔ applies check_234192e19514_2 e :=
  conclusion_iff check_234192e19514_2 e
example : tests check_234192e19514_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第六十七条（节选）　非住宅物业的管理参照本条例执行。
参照执行与事项核对
-/
def check_e2d6534afc19_67 : Rule :=
  ⟨none, "非住宅物业的管理", .byReference, "本条例执行", false⟩
theorem rule_e2d6534afc19_67 (e : Evidence) :
    review check_e2d6534afc19_67 e = expected check_e2d6534afc19_67 ↔ applies check_e2d6534afc19_67 e :=
  conclusion_iff check_e2d6534afc19_67 e
example : tests check_e2d6534afc19_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第三条（节选）　开放式管理公园的规划、建设、管理、使用等活动适用本条例。
直接适用与事项核对
-/
def check_8f2a63b7cb35_3 : Rule :=
  ⟨none, "开放式管理公园的规划、建设、管理、使用等活动", .direct, "本条例", false⟩
theorem rule_8f2a63b7cb35_3 (e : Evidence) :
    review check_8f2a63b7cb35_3 e = expected check_8f2a63b7cb35_3 ↔ applies check_8f2a63b7cb35_3 e :=
  conclusion_iff check_8f2a63b7cb35_3 e
example : tests check_8f2a63b7cb35_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第二条（节选）　市中心城区以及县（市）中心城区农贸市场的管理活动，适用本条例。
直接适用与事项核对
-/
def check_033bdbfc7ceb_2 : Rule :=
  ⟨none, "市中心城区以及县（市）中心城区农贸市场的管理活动", .direct, "本条例", false⟩
theorem rule_033bdbfc7ceb_2 (e : Evidence) :
    review check_033bdbfc7ceb_2 e = expected check_033bdbfc7ceb_2 ↔ applies check_033bdbfc7ceb_2 e :=
  conclusion_iff check_033bdbfc7ceb_2 e
example : tests check_033bdbfc7ceb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《扬州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2530f4df1738
原文节选
第三十七条（节选）　市中心城区、县（市）中心城区之外的农贸市场，可以参照本条例执行。
可选参照与事项核对
-/
def check_033bdbfc7ceb_37 : Rule :=
  ⟨none, "市中心城区、县（市）中心城区之外的农贸市场", .optional, "本条例执行", false⟩
theorem rule_033bdbfc7ceb_37 (e : Evidence) :
    review check_033bdbfc7ceb_37 e = expected check_033bdbfc7ceb_37 ↔ applies check_033bdbfc7ceb_37 e :=
  conclusion_iff check_033bdbfc7ceb_37 e
example : tests check_033bdbfc7ceb_37 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第五十四条（节选）　县（市）停车场规划、建设、使用、管理以及相关活动，参照本条例执行。
参照执行与事项核对
-/
def check_0512061ac914_54 : Rule :=
  ⟨none, "县（市）停车场规划、建设、使用、管理以及相关活动", .byReference, "本条例执行", false⟩
theorem rule_0512061ac914_54 (e : Evidence) :
    review check_0512061ac914_54 e = expected check_0512061ac914_54 ↔ applies check_0512061ac914_54 e :=
  conclusion_iff check_0512061ac914_54 e
example : tests check_0512061ac914_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第二条（节选）　本市行政区域文明行为促进工作，适用本条例。
直接适用与事项核对
-/
def check_8833c3937c2f_2 : Rule :=
  ⟨none, "本市行政区域文明行为促进工作", .direct, "本条例", false⟩
theorem rule_8833c3937c2f_2 (e : Evidence) :
    review check_8833c3937c2f_2 e = expected check_8833c3937c2f_2 ↔ applies check_8833c3937c2f_2 e :=
  conclusion_iff check_8833c3937c2f_2 e
example : tests check_8833c3937c2f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第二条（节选）　在蜀冈-瘦西湖风景名胜区及其周边区域从事保护、建设、利用、管理等活动适用本条例。
直接适用与事项核对
-/
def check_d20a6d265fb1_2 : Rule :=
  ⟨none, "在蜀冈-瘦西湖风景名胜区及其周边区域从事保护、建设、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_d20a6d265fb1_2 (e : Evidence) :
    review check_d20a6d265fb1_2 e = expected check_d20a6d265fb1_2 ↔ applies check_d20a6d265fb1_2 e :=
  conclusion_iff check_d20a6d265fb1_2 e
example : tests check_d20a6d265fb1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
