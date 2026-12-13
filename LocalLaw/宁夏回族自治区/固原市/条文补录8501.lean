import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第二条（节选）　本条例适用于固原古城遗址的保护、管理、利用等活动。
直接适用与事项核对
-/
def check_0f3af937d1a9_2 : Rule :=
  ⟨none, "固原古城遗址的保护、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_0f3af937d1a9_2 (e : Evidence) :
    review check_0f3af937d1a9_2 e = expected check_0f3af937d1a9_2 ↔ applies check_0f3af937d1a9_2 e :=
  conclusion_iff check_0f3af937d1a9_2 e
example : tests check_0f3af937d1a9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第二条（节选）　本条例适用于固原北朝隋唐墓地的保护、管理、利用等活动。
直接适用与事项核对
-/
def check_0562b9d3673a_2 : Rule :=
  ⟨none, "固原北朝隋唐墓地的保护、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_0562b9d3673a_2 (e : Evidence) :
    review check_0562b9d3673a_2 e = expected check_0562b9d3673a_2 ↔ applies check_0562b9d3673a_2 e :=
  conclusion_iff check_0562b9d3673a_2 e
example : tests check_0562b9d3673a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十九条（节选）　本市行政区域内工业园区、开发区等市容管理，参照本条例执行。
参照执行与事项核对
-/
def check_dca5e18cc380_29 : Rule :=
  ⟨some "本市行政区域内", "工业园区、开发区等市容管理", .byReference, "本条例执行", false⟩
theorem rule_dca5e18cc380_29 (e : Evidence) :
    review check_dca5e18cc380_29 e = expected check_dca5e18cc380_29 ↔ applies check_dca5e18cc380_29 e :=
  conclusion_iff check_dca5e18cc380_29 e
example : tests check_dca5e18cc380_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第二条（节选）　在须弥山石窟保护管理范围内从事文物保护、规划建设及其监督管理活动的，适用本条例。
直接适用与事项核对
-/
def check_03a2da79ab3e_2 : Rule :=
  ⟨none, "在须弥山石窟保护管理范围内从事文物保护、规划建设及其监督管理活动的", .direct, "本条例", false⟩
theorem rule_03a2da79ab3e_2 (e : Evidence) :
    review check_03a2da79ab3e_2 e = expected check_03a2da79ab3e_2 ↔ applies check_03a2da79ab3e_2 e :=
  conclusion_iff check_03a2da79ab3e_2 e
example : tests check_03a2da79ab3e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
