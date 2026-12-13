import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第二条（节选）　奇和洞遗址的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_dc40a8f26159_2 : Rule :=
  ⟨none, "奇和洞遗址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_dc40a8f26159_2 (e : Evidence) :
    review check_dc40a8f26159_2 e = expected check_dc40a8f26159_2 ↔ applies check_dc40a8f26159_2 e :=
  conclusion_iff check_dc40a8f26159_2 e
example : tests check_dc40a8f26159_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第三十一条（节选）　本市实施湖长制参照本条例执行。
参照执行与事项核对
-/
def check_7a4ff55686e5_31 : Rule :=
  ⟨none, "本市实施湖长制", .byReference, "本条例执行", false⟩
theorem rule_7a4ff55686e5_31 (e : Evidence) :
    review check_7a4ff55686e5_31 e = expected check_7a4ff55686e5_31 ↔ applies check_7a4ff55686e5_31 e :=
  conclusion_iff check_7a4ff55686e5_31 e
example : tests check_7a4ff55686e5_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第五十四条（节选）　武平县行政区域内的梅江流域保护参照本条例执行。
参照执行与事项核对
-/
def check_e2176cbef33e_54 : Rule :=
  ⟨none, "武平县行政区域内的梅江流域保护", .byReference, "本条例执行", false⟩
theorem rule_e2176cbef33e_54 (e : Evidence) :
    review check_e2176cbef33e_54 e = expected check_e2176cbef33e_54 ↔ applies check_e2176cbef33e_54 e :=
  conclusion_iff check_e2176cbef33e_54 e
example : tests check_e2176cbef33e_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第三十六条（节选）　氢能助力自行车等新能源两轮自行车参照本条例执行。
参照执行与事项核对
-/
def check_0d4b833aeb67_36 : Rule :=
  ⟨none, "氢能助力自行车等新能源两轮自行车", .byReference, "本条例执行", false⟩
theorem rule_0d4b833aeb67_36 (e : Evidence) :
    review check_0d4b833aeb67_36 e = expected check_0d4b833aeb67_36 ↔ applies check_0d4b833aeb67_36 e :=
  conclusion_iff check_0d4b833aeb67_36 e
example : tests check_0d4b833aeb67_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第四十条（节选）　新民主主义革命时期之后，具有重要纪念意义、教育意义或者史料价值的，与红色文化相关的各类纪念馆、展览馆、基地等纪念设施，参照本条例的规定进行保护。
参照执行与事项核对
-/
def check_099bab24fe28_40 : Rule :=
  ⟨none, "新民主主义革命时期之后，具有重要纪念意义、教育意义或者史料价值的，与红色文化相关的各类纪念馆、展览馆、基地等纪念设施", .byReference, "本条例的规定进行保护", false⟩
theorem rule_099bab24fe28_40 (e : Evidence) :
    review check_099bab24fe28_40 e = expected check_099bab24fe28_40 ↔ applies check_099bab24fe28_40 e :=
  conclusion_iff check_099bab24fe28_40 e
example : tests check_099bab24fe28_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第二条（节选）　长汀水土流失区的生态文明建设及其相关促进工作，适用本条例。
直接适用与事项核对
-/
def check_02ca895d971c_2 : Rule :=
  ⟨none, "长汀水土流失区的生态文明建设及其相关促进工作", .direct, "本条例", false⟩
theorem rule_02ca895d971c_2 (e : Evidence) :
    review check_02ca895d971c_2 e = expected check_02ca895d971c_2 ↔ applies check_02ca895d971c_2 e :=
  conclusion_iff check_02ca895d971c_2 e
example : tests check_02ca895d971c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第四十五条（节选）　本市行政区域内长汀水土流失区范围之外的水土流失区的生态文明建设促进工作，参照本条例执行。
参照执行与事项核对
-/
def check_02ca895d971c_45 : Rule :=
  ⟨some "本市行政区域内", "长汀水土流失区范围之外的水土流失区的生态文明建设促进工作", .byReference, "本条例执行", false⟩
theorem rule_02ca895d971c_45 (e : Evidence) :
    review check_02ca895d971c_45 e = expected check_02ca895d971c_45 ↔ applies check_02ca895d971c_45 e :=
  conclusion_iff check_02ca895d971c_45 e
example : tests check_02ca895d971c_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
