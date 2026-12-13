import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第七十五条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_90a8829823c6_75 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_90a8829823c6_75 (e : Evidence) :
    review check_90a8829823c6_75 e = expected check_90a8829823c6_75 ↔ applies check_90a8829823c6_75 e :=
  conclusion_iff check_90a8829823c6_75 e
example : tests check_90a8829823c6_75 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《清远市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de
原文节选
第二条（节选）　本市行政区域内县（市、区）、乡镇人民政府所在地的城市建成区，以及建成区以外其他实行城市化管理的区域的生活垃圾的投放、收集、运输、处理及相关管理等活动，适用本条例。
直接适用与事项核对
-/
def check_6192db53dcf2_2 : Rule :=
  ⟨some "本市行政区域内", "县（市、区）、乡镇人民政府所在地的城市建成区，以及建成区以外其他实行城市化管理的区域的生活垃圾的投放、收集、运输、处理及相关管理等活动", .direct, "本条例", false⟩
theorem rule_6192db53dcf2_2 (e : Evidence) :
    review check_6192db53dcf2_2 e = expected check_6192db53dcf2_2 ↔ applies check_6192db53dcf2_2 e :=
  conclusion_iff check_6192db53dcf2_2 e
example : tests check_6192db53dcf2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二条（节选）　街道（乡镇）社区、国有林场、国有农场范围内的村庄规划和建设管理参照本条例执行。
参照执行与事项核对
-/
def check_410b59294965_2 : Rule :=
  ⟨none, "街道（乡镇）社区、国有林场、国有农场范围内的村庄规划和建设管理", .byReference, "本条例执行", false⟩
theorem rule_410b59294965_2 (e : Evidence) :
    review check_410b59294965_2 e = expected check_410b59294965_2 ↔ applies check_410b59294965_2 e :=
  conclusion_iff check_410b59294965_2 e
example : tests check_410b59294965_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
