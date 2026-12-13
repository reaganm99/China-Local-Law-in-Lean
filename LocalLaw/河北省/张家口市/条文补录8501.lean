import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第二条（节选）　本市公共场所的控制吸烟工作适用本条例。
直接适用与事项核对
-/
def check_f76cb9b8cb10_2 : Rule :=
  ⟨none, "本市公共场所的控制吸烟工作", .direct, "本条例", false⟩
theorem rule_f76cb9b8cb10_2 (e : Evidence) :
    review check_f76cb9b8cb10_2 e = expected check_f76cb9b8cb10_2 ↔ applies check_f76cb9b8cb10_2 e :=
  conclusion_iff check_f76cb9b8cb10_2 e
example : tests check_f76cb9b8cb10_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
原文节选
第二条（节选）　本条例适用于官厅水库湿地的保护、利用和监督管理等活动。
直接适用与事项核对
-/
def check_9c9a72f5d49e_2 : Rule :=
  ⟨none, "官厅水库湿地的保护、利用和监督管理等活动", .direct, "本条例", false⟩
theorem rule_9c9a72f5d49e_2 (e : Evidence) :
    review check_9c9a72f5d49e_2 e = expected check_9c9a72f5d49e_2 ↔ applies check_9c9a72f5d49e_2 e :=
  conclusion_iff check_9c9a72f5d49e_2 e
example : tests check_9c9a72f5d49e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第二条（节选）　公共交通、道路旅客运输车辆、道路货物运输车辆等停车场的规划、建设、使用与管理等活动，不适用本条例。
排除适用与事项核对
-/
def check_7ffe1730425c_2 : Rule :=
  ⟨none, "公共交通、道路旅客运输车辆、道路货物运输车辆等停车场的规划、建设、使用与管理等活动", .exclude, "本条例", false⟩
theorem rule_7ffe1730425c_2 (e : Evidence) :
    review check_7ffe1730425c_2 e = expected check_7ffe1730425c_2 ↔ applies check_7ffe1730425c_2 e :=
  conclusion_iff check_7ffe1730425c_2 e
example : tests check_7ffe1730425c_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第七十三条（节选）　业主自行管理或者委托物业服务人以外的其他管理人管理物业的，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_499e39475d2a_73 : Rule :=
  ⟨none, "业主自行管理或者委托物业服务人以外的其他管理人管理物业的", .byReference, "本条例的有关规定执行", true⟩
theorem rule_499e39475d2a_73 (e : Evidence) :
    review check_499e39475d2a_73 e = expected check_499e39475d2a_73 ↔ applies check_499e39475d2a_73 e :=
  conclusion_iff check_499e39475d2a_73 e
example : tests check_499e39475d2a_73 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
原文节选
第二条（节选）　本条例适用于蔚县行政区域内历史文化名城的保护、规划、利用、管理等活动。
直接适用与事项核对
-/
def check_87f7cfd59687_2 : Rule :=
  ⟨none, "蔚县行政区域内历史文化名城的保护、规划、利用、管理等活动", .direct, "本条例", false⟩
theorem rule_87f7cfd59687_2 (e : Evidence) :
    review check_87f7cfd59687_2 e = expected check_87f7cfd59687_2 ↔ applies check_87f7cfd59687_2 e :=
  conclusion_iff check_87f7cfd59687_2 e
example : tests check_87f7cfd59687_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
