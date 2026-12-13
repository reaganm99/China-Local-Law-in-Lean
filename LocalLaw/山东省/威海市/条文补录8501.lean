import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二条（节选）　本条例适用于本市行政区域内传统村落的保护、传承利用和监督管理等活动。
直接适用与事项核对
-/
def check_820066c043cf_2 : Rule :=
  ⟨some "本市行政区域内", "传统村落的保护、传承利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_820066c043cf_2 (e : Evidence) :
    review check_820066c043cf_2 e = expected check_820066c043cf_2 ↔ applies check_820066c043cf_2 e :=
  conclusion_iff check_820066c043cf_2 e
example : tests check_820066c043cf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第二条（节选）　公共交通和道路货物运输场、站等专用停车设施的规划、建设、使用、管理，不适用本条例。
排除适用与事项核对
-/
def check_b1f0c753829c_2 : Rule :=
  ⟨none, "公共交通和道路货物运输场、站等专用停车设施的规划、建设、使用、管理", .exclude, "本条例", false⟩
theorem rule_b1f0c753829c_2 (e : Evidence) :
    review check_b1f0c753829c_2 e = expected check_b1f0c753829c_2 ↔ applies check_b1f0c753829c_2 e :=
  conclusion_iff check_b1f0c753829c_2 e
example : tests check_b1f0c753829c_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第二条（节选）　刘公岛的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_c4c35e0d212c_2 : Rule :=
  ⟨none, "刘公岛的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_c4c35e0d212c_2 (e : Evidence) :
    review check_c4c35e0d212c_2 e = expected check_c4c35e0d212c_2 ↔ applies check_c4c35e0d212c_2 e :=
  conclusion_iff check_c4c35e0d212c_2 e
example : tests check_c4c35e0d212c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第四十三条（节选）　威海湾沿岸以及水下的北洋海军和中日甲午战争遗址、遗迹的历史文物保护，适用本条例。
直接适用与事项核对
-/
def check_c4c35e0d212c_43 : Rule :=
  ⟨none, "威海湾沿岸以及水下的北洋海军和中日甲午战争遗址、遗迹的历史文物保护", .direct, "本条例", false⟩
theorem rule_c4c35e0d212c_43 (e : Evidence) :
    review check_c4c35e0d212c_43 e = expected check_c4c35e0d212c_43 ↔ applies check_c4c35e0d212c_43 e :=
  conclusion_iff check_c4c35e0d212c_43 e
example : tests check_c4c35e0d212c_43 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_8dabf71afec6_61 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_8dabf71afec6_61 (e : Evidence) :
    review check_8dabf71afec6_61 e = expected check_8dabf71afec6_61 ↔ applies check_8dabf71afec6_61 e :=
  conclusion_iff check_8dabf71afec6_61 e
example : tests check_8dabf71afec6_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第二条（节选）　本市行政区域内，国家认定的文登西洋参地理标志产品保护范围以外的西洋参产业发展、服务保障等工作，参照本条例执行。
参照执行与事项核对
-/
def check_f1b72052fde5_2 : Rule :=
  ⟨some "本市行政区域内", "，国家认定的文登西洋参地理标志产品保护范围以外的西洋参产业发展、服务保障等工作", .byReference, "本条例执行", false⟩
theorem rule_f1b72052fde5_2 (e : Evidence) :
    review check_f1b72052fde5_2 e = expected check_f1b72052fde5_2 ↔ applies check_f1b72052fde5_2 e :=
  conclusion_iff check_f1b72052fde5_2 e
example : tests check_f1b72052fde5_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二条（节选）　在威海海域从事航行、停泊、作业、搜救以及其他与海上交通安全相关的活动，适用本条例。
直接适用与事项核对
-/
def check_8fc48d1f0467_2 : Rule :=
  ⟨none, "在威海海域从事航行、停泊、作业、搜救以及其他与海上交通安全相关的活动", .direct, "本条例", false⟩
theorem rule_8fc48d1f0467_2 (e : Evidence) :
    review check_8fc48d1f0467_2 e = expected check_8fc48d1f0467_2 ↔ applies check_8fc48d1f0467_2 e :=
  conclusion_iff check_8fc48d1f0467_2 e
example : tests check_8fc48d1f0467_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第二条（节选）　本条例适用于本市管辖海域内海洋牧场的规划建设、生产经营、平台管理和所涉海域生态保护的监督管理等相关活动。
直接适用与事项核对
-/
def check_d5cae19aab85_2 : Rule :=
  ⟨none, "本市管辖海域内海洋牧场的规划建设、生产经营、平台管理和所涉海域生态保护的监督管理等相关活动", .direct, "本条例", false⟩
theorem rule_d5cae19aab85_2 (e : Evidence) :
    review check_d5cae19aab85_2 e = expected check_d5cae19aab85_2 ↔ applies check_d5cae19aab85_2 e :=
  conclusion_iff check_d5cae19aab85_2 e
example : tests check_d5cae19aab85_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
