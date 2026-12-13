import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二条（节选）　本市城市规划区、镇规划区以外的农村人居环境治理工作，适用本条例。
直接适用与事项核对
-/
def check_83908b107ac3_2 : Rule :=
  ⟨none, "本市城市规划区、镇规划区以外的农村人居环境治理工作", .direct, "本条例", false⟩
theorem rule_83908b107ac3_2 (e : Evidence) :
    review check_83908b107ac3_2 e = expected check_83908b107ac3_2 ↔ applies check_83908b107ac3_2 e :=
  conclusion_iff check_83908b107ac3_2 e
example : tests check_83908b107ac3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五十七条（节选）　地方性法规的修改和废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_0d01e7fd8e81_57 : Rule :=
  ⟨none, "地方性法规的修改和废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_0d01e7fd8e81_57 (e : Evidence) :
    review check_0d01e7fd8e81_57 e = expected check_0d01e7fd8e81_57 ↔ applies check_0d01e7fd8e81_57 e :=
  conclusion_iff check_0d01e7fd8e81_57 e
example : tests check_0d01e7fd8e81_57 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第二条（节选）　本条例适用于本市城市规划区、县（市）城市规划区以及镇规划区的城镇容貌和环境卫生管理及相关活动。
直接适用与事项核对
-/
def check_4142b0dcd456_2 : Rule :=
  ⟨none, "本市城市规划区、县（市）城市规划区以及镇规划区的城镇容貌和环境卫生管理及相关活动", .direct, "本条例", false⟩
theorem rule_4142b0dcd456_2 (e : Evidence) :
    review check_4142b0dcd456_2 e = expected check_4142b0dcd456_2 ↔ applies check_4142b0dcd456_2 e :=
  conclusion_iff check_4142b0dcd456_2 e
example : tests check_4142b0dcd456_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第二条（节选）　非公共场所安装且仅供单一家庭使用的电梯不适用本条例。
排除适用与事项核对
-/
def check_a42c22527636_2 : Rule :=
  ⟨none, "非公共场所安装且仅供单一家庭使用的电梯", .exclude, "本条例", false⟩
theorem rule_a42c22527636_2 (e : Evidence) :
    review check_a42c22527636_2 e = expected check_a42c22527636_2 ↔ applies check_a42c22527636_2 e :=
  conclusion_iff check_a42c22527636_2 e
example : tests check_a42c22527636_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
