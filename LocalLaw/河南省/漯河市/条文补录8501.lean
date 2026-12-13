import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第四十二条（节选）　本市行政区域内农村生活垃圾分类管理可以参照本条例执行。
可选参照与事项核对
-/
def check_7c1199979800_42 : Rule :=
  ⟨some "本市行政区域内", "农村生活垃圾分类管理", .optional, "本条例执行", false⟩
theorem rule_7c1199979800_42 (e : Evidence) :
    review check_7c1199979800_42 e = expected check_7c1199979800_42 ↔ applies check_7c1199979800_42 e :=
  conclusion_iff check_7c1199979800_42 e
example : tests check_7c1199979800_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第二条（节选）　本条例适用于本市城市规划区及县人民政府所在地镇规划区内绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_669c880f94e6_2 : Rule :=
  ⟨none, "本市城市规划区及县人民政府所在地镇规划区内绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_669c880f94e6_2 (e : Evidence) :
    review check_669c880f94e6_2 e = expected check_669c880f94e6_2 ↔ applies check_669c880f94e6_2 e :=
  conclusion_iff check_669c880f94e6_2 e
example : tests check_669c880f94e6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第二十二条（节选）　本市行政区域内其他河湖集中式饮用水水源地的保护参照本条例执行。
参照执行与事项核对
-/
def check_3f0334e0b49b_22 : Rule :=
  ⟨some "本市行政区域内", "其他河湖集中式饮用水水源地的保护", .byReference, "本条例执行", false⟩
theorem rule_3f0334e0b49b_22 (e : Evidence) :
    review check_3f0334e0b49b_22 e = expected check_3f0334e0b49b_22 ↔ applies check_3f0334e0b49b_22 e :=
  conclusion_iff check_3f0334e0b49b_22 e
example : tests check_3f0334e0b49b_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第二条（节选）　本条例适用于贾湖遗址的保护、管理和利用等活动。
直接适用与事项核对
-/
def check_76d96d07e4de_2 : Rule :=
  ⟨none, "贾湖遗址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_76d96d07e4de_2 (e : Evidence) :
    review check_76d96d07e4de_2 e = expected check_76d96d07e4de_2 ↔ applies check_76d96d07e4de_2 e :=
  conclusion_iff check_76d96d07e4de_2 e
example : tests check_76d96d07e4de_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第二十四条（节选）　本市行政区域内其他历史文化遗址的保护，可以参照本条例执行。
可选参照与事项核对
-/
def check_76d96d07e4de_24 : Rule :=
  ⟨some "本市行政区域内", "其他历史文化遗址的保护", .optional, "本条例执行", false⟩
theorem rule_76d96d07e4de_24 (e : Evidence) :
    review check_76d96d07e4de_24 e = expected check_76d96d07e4de_24 ↔ applies check_76d96d07e4de_24 e :=
  conclusion_iff check_76d96d07e4de_24 e
example : tests check_76d96d07e4de_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
