import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第七十条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_0ce8f41ab7e1_70 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_0ce8f41ab7e1_70 (e : Evidence) :
    review check_0ce8f41ab7e1_70 e = expected check_0ce8f41ab7e1_70 ↔ applies check_0ce8f41ab7e1_70 e :=
  conclusion_iff check_0ce8f41ab7e1_70 e
example : tests check_0ce8f41ab7e1_70 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第二条（节选）　内江市行政区域内优化营商环境工作适用本条例。
直接适用与事项核对
-/
def check_8dd29563165c_2 : Rule :=
  ⟨none, "内江市行政区域内优化营商环境工作", .direct, "本条例", false⟩
theorem rule_8dd29563165c_2 (e : Evidence) :
    review check_8dd29563165c_2 e = expected check_8dd29563165c_2 ↔ applies check_8dd29563165c_2 e :=
  conclusion_iff check_8dd29563165c_2 e
example : tests check_8dd29563165c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第二条（节选）　本条例适用于内江市行政区域内，按行政建制设立的市和镇的规划区内城市园林绿化规划、建设和管理。
直接适用与事项核对
-/
def check_01d02694f337_2 : Rule :=
  ⟨none, "内江市行政区域内，按行政建制设立的市和镇的规划区内城市园林绿化规划、建设和管理", .direct, "本条例", false⟩
theorem rule_01d02694f337_2 (e : Evidence) :
    review check_01d02694f337_2 e = expected check_01d02694f337_2 ↔ applies check_01d02694f337_2 e :=
  conclusion_iff check_01d02694f337_2 e
example : tests check_01d02694f337_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二条（节选）　内江市行政区域内文明行为促进工作，适用本条例。
直接适用与事项核对
-/
def check_7f85c67e7fd1_2 : Rule :=
  ⟨none, "内江市行政区域内文明行为促进工作", .direct, "本条例", false⟩
theorem rule_7f85c67e7fd1_2 (e : Evidence) :
    review check_7f85c67e7fd1_2 e = expected check_7f85c67e7fd1_2 ↔ applies check_7f85c67e7fd1_2 e :=
  conclusion_iff check_7f85c67e7fd1_2 e
example : tests check_7f85c67e7fd1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第二条（节选）　市、县（市、区）城市规划区内海绵城市的规划、建设、运行和管理等活动，适用本条例。
直接适用与事项核对
-/
def check_d9e259300634_2 : Rule :=
  ⟨none, "市、县（市、区）城市规划区内海绵城市的规划、建设、运行和管理等活动", .direct, "本条例", false⟩
theorem rule_d9e259300634_2 (e : Evidence) :
    review check_d9e259300634_2 e = expected check_d9e259300634_2 ↔ applies check_d9e259300634_2 e :=
  conclusion_iff check_d9e259300634_2 e
example : tests check_d9e259300634_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内江市甜城湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d
原文节选
第二条（节选）　甜城湖保护范围内规划、建设、保护、监督、管理及利用适用本条例。
直接适用与事项核对
-/
def check_5df02355e17d_2 : Rule :=
  ⟨none, "甜城湖保护范围内规划、建设、保护、监督、管理及利用", .direct, "本条例", false⟩
theorem rule_5df02355e17d_2 (e : Evidence) :
    review check_5df02355e17d_2 e = expected check_5df02355e17d_2 ↔ applies check_5df02355e17d_2 e :=
  conclusion_iff check_5df02355e17d_2 e
example : tests check_5df02355e17d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第二条（节选）　本市行政区域规划区内的违法建设治理工作，适用本条例。
直接适用与事项核对
-/
def check_ba3efecb2ba9_2 : Rule :=
  ⟨none, "本市行政区域规划区内的违法建设治理工作", .direct, "本条例", false⟩
theorem rule_ba3efecb2ba9_2 (e : Evidence) :
    review check_ba3efecb2ba9_2 e = expected check_ba3efecb2ba9_2 ↔ applies check_ba3efecb2ba9_2 e :=
  conclusion_iff check_ba3efecb2ba9_2 e
example : tests check_ba3efecb2ba9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
