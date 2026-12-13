import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第三十条（节选）　镇级规划建设管理可以参照本条例有关规定执行。
可选参照与事项核对
-/
def check_8e637a517c4f_30 : Rule :=
  ⟨none, "镇级规划建设管理", .optional, "本条例有关规定执行", true⟩
theorem rule_8e637a517c4f_30 (e : Evidence) :
    review check_8e637a517c4f_30 e = expected check_8e637a517c4f_30 ↔ applies check_8e637a517c4f_30 e :=
  conclusion_iff check_8e637a517c4f_30 e
example : tests check_8e637a517c4f_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .unused, .pending] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第三条（节选）　沙苑的保护、治理、利用等活动适用本条例。
直接适用与事项核对
-/
def check_00025105e10a_3 : Rule :=
  ⟨none, "沙苑的保护、治理、利用等活动", .direct, "本条例", false⟩
theorem rule_00025105e10a_3 (e : Evidence) :
    review check_00025105e10a_3 e = expected check_00025105e10a_3 ↔ applies check_00025105e10a_3 e :=
  conclusion_iff check_00025105e10a_3 e
example : tests check_00025105e10a_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第二条（节选）　公民在自有宅基地上进行的施工活动不适用本条例。
排除适用与事项核对
-/
def check_f964e7431002_2 : Rule :=
  ⟨none, "公民在自有宅基地上进行的施工活动", .exclude, "本条例", false⟩
theorem rule_f964e7431002_2 (e : Evidence) :
    review check_f964e7431002_2 e = expected check_f964e7431002_2 ↔ applies check_f964e7431002_2 e :=
  conclusion_iff check_f964e7431002_2 e
example : tests check_f964e7431002_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二条（节选）　韩城古城的保护、规划、利用、管理等活动，适用本条例。
直接适用与事项核对
-/
def check_8710586137b1_2 : Rule :=
  ⟨none, "韩城古城的保护、规划、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_8710586137b1_2 (e : Evidence) :
    review check_8710586137b1_2 e = expected check_8710586137b1_2 ↔ applies check_8710586137b1_2 e :=
  conclusion_iff check_8710586137b1_2 e
example : tests check_8710586137b1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十七条（节选）　本市行政区域内的其他长城遗存保护参照本条例执行。
参照执行与事项核对
-/
def check_96824477e22c_27 : Rule :=
  ⟨some "本市行政区域内", "的其他长城遗存保护", .byReference, "本条例执行", false⟩
theorem rule_96824477e22c_27 (e : Evidence) :
    review check_96824477e22c_27 e = expected check_96824477e22c_27 ↔ applies check_96824477e22c_27 e :=
  conclusion_iff check_96824477e22c_27 e
example : tests check_96824477e22c_27 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
