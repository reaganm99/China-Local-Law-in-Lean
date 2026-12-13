import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十四条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_b6c931c2d55c_54 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_b6c931c2d55c_54 (e : Evidence) :
    review check_b6c931c2d55c_54 e = expected check_b6c931c2d55c_54 ↔ applies check_b6c931c2d55c_54 e :=
  conclusion_iff check_b6c931c2d55c_54 e
example : tests check_b6c931c2d55c_54 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第二条（节选）　广元市行政区域内优化营商环境工作适用本条例。
直接适用与事项核对
-/
def check_d8e580e6f49d_2 : Rule :=
  ⟨none, "广元市行政区域内优化营商环境工作", .direct, "本条例", false⟩
theorem rule_d8e580e6f49d_2 (e : Evidence) :
    review check_d8e580e6f49d_2 e = expected check_d8e580e6f49d_2 ↔ applies check_d8e580e6f49d_2 e :=
  conclusion_iff check_d8e580e6f49d_2 e
example : tests check_d8e580e6f49d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第三十五条（节选）　广元市行政区域内的其他古蜀道及古柏的保护可以参照本条例执行。
可选参照与事项核对
-/
def check_d683bfa29475_35 : Rule :=
  ⟨none, "广元市行政区域内的其他古蜀道及古柏的保护", .optional, "本条例执行", false⟩
theorem rule_d683bfa29475_35 (e : Evidence) :
    review check_d683bfa29475_35 e = expected check_d683bfa29475_35 ↔ applies check_d683bfa29475_35 e :=
  conclusion_iff check_d683bfa29475_35 e
example : tests check_d683bfa29475_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第二条（节选）　本条例适用于广元市城镇开发边界内园林绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_861956b7227f_2 : Rule :=
  ⟨none, "广元市城镇开发边界内园林绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_861956b7227f_2 (e : Evidence) :
    review check_861956b7227f_2 e = expected check_861956b7227f_2 ↔ applies check_861956b7227f_2 e :=
  conclusion_iff check_861956b7227f_2 e
example : tests check_861956b7227f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第二条（节选）　本条例适用于广元市城市规划区内海绵城市的规划、设计、建设、运营维护和管理等活动。
直接适用与事项核对
-/
def check_f0810309e45a_2 : Rule :=
  ⟨none, "广元市城市规划区内海绵城市的规划、设计、建设、运营维护和管理等活动", .direct, "本条例", false⟩
theorem rule_f0810309e45a_2 (e : Evidence) :
    review check_f0810309e45a_2 e = expected check_f0810309e45a_2 ↔ applies check_f0810309e45a_2 e :=
  conclusion_iff check_f0810309e45a_2 e
example : tests check_f0810309e45a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第二条（节选）　皇泽寺和千佛崖的摩崖造像保护、管理、研究和利用，适用本条例。
直接适用与事项核对
-/
def check_c754e6bd564d_2 : Rule :=
  ⟨none, "皇泽寺和千佛崖的摩崖造像保护、管理、研究和利用", .direct, "本条例", false⟩
theorem rule_c754e6bd564d_2 (e : Evidence) :
    review check_c754e6bd564d_2 e = expected check_c754e6bd564d_2 ↔ applies check_c754e6bd564d_2 e :=
  conclusion_iff check_c754e6bd564d_2 e
example : tests check_c754e6bd564d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第三十一条（节选）　本市行政区域内其他石窟寺、古石刻、古壁画的保护，可以参照本条例有关规定执行。
可选参照与事项核对
-/
def check_c754e6bd564d_31 : Rule :=
  ⟨some "本市行政区域内", "其他石窟寺、古石刻、古壁画的保护", .optional, "本条例有关规定执行", true⟩
theorem rule_c754e6bd564d_31 (e : Evidence) :
    review check_c754e6bd564d_31 e = expected check_c754e6bd564d_31 ↔ applies check_c754e6bd564d_31 e :=
  conclusion_iff check_c754e6bd564d_31 e
example : tests check_c754e6bd564d_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .notMatched, .pending, .unused, .pending] := by rfl

end LocalLaw.Supplement
