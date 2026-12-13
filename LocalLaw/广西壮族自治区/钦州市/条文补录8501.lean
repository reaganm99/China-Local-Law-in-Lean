import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第二条（节选）　本条例适用于本市中心城区绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_e36e2f459f74_2 : Rule :=
  ⟨none, "本市中心城区绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_e36e2f459f74_2 (e : Evidence) :
    review check_e36e2f459f74_2 e = expected check_e36e2f459f74_2 ↔ applies check_e36e2f459f74_2 e :=
  conclusion_iff check_e36e2f459f74_2 e
example : tests check_e36e2f459f74_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《钦州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa0ec0017dfb08c3d204e4
原文节选
第三十六条（节选）　灵山县、浦北县和未纳入中心城区范围的钦南区、钦北区的其他区域城市绿化规划、建设、保护、管理，可以参照本条例执行。
可选参照与事项核对
-/
def check_e36e2f459f74_36 : Rule :=
  ⟨none, "灵山县、浦北县和未纳入中心城区范围的钦南区、钦北区的其他区域城市绿化规划、建设、保护、管理", .optional, "本条例执行", false⟩
theorem rule_e36e2f459f74_36 (e : Evidence) :
    review check_e36e2f459f74_36 e = expected check_e36e2f459f74_36 ↔ applies check_e36e2f459f74_36 e :=
  conclusion_iff check_e36e2f459f74_36 e
example : tests check_e36e2f459f74_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第六十二条（节选）　地方性法规的修改或者废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_43791976b6d3_62 : Rule :=
  ⟨none, "地方性法规的修改或者废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_43791976b6d3_62 (e : Evidence) :
    review check_43791976b6d3_62 e = expected check_43791976b6d3_62 ↔ applies check_43791976b6d3_62 e :=
  conclusion_iff check_43791976b6d3_62 e
example : tests check_43791976b6d3_62 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第三条（节选）　青年水闸东西干渠管理范围、保护范围内的保护、管理、利用和监督等活动，适用本条例。
直接适用与事项核对
-/
def check_47ceeebc13d5_3 : Rule :=
  ⟨none, "青年水闸东西干渠管理范围、保护范围内的保护、管理、利用和监督等活动", .direct, "本条例", false⟩
theorem rule_47ceeebc13d5_3 (e : Evidence) :
    review check_47ceeebc13d5_3 e = expected check_47ceeebc13d5_3 ↔ applies check_47ceeebc13d5_3 e :=
  conclusion_iff check_47ceeebc13d5_3 e
example : tests check_47ceeebc13d5_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
