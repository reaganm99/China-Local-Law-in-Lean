import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第二条（节选）　本实施办法适用于南充市行政区域内嘉陵江流域生态环境保护与修复、绿色发展及其监督管理活动。
直接适用与事项核对
-/
def check_ca9bca9bef45_2 : Rule :=
  ⟨none, "南充市行政区域内嘉陵江流域生态环境保护与修复、绿色发展及其监督管理活动", .direct, "本实施办法", false⟩
theorem rule_ca9bca9bef45_2 (e : Evidence) :
    review check_ca9bca9bef45_2 e = expected check_ca9bca9bef45_2 ↔ applies check_ca9bca9bef45_2 e :=
  conclusion_iff check_ca9bca9bef45_2 e
example : tests check_ca9bca9bef45_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十六条（节选）　市人民代表大会及其常务委员会作出有关法规问题的决定，适用本条例有关规定。
直接适用与事项核对
-/
def check_d463517bf8b4_76 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关法规问题的决定", .direct, "本条例有关规定", true⟩
theorem rule_d463517bf8b4_76 (e : Evidence) :
    review check_d463517bf8b4_76 e = expected check_d463517bf8b4_76 ↔ applies check_d463517bf8b4_76 e :=
  conclusion_iff check_d463517bf8b4_76 e
example : tests check_d463517bf8b4_76 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第二条（节选）　本条例适用于南充市行政区域内传统地方戏剧的普查、保存、传承、发展、传播、利用等保护活动。
直接适用与事项核对
-/
def check_4b4f180cab7f_2 : Rule :=
  ⟨none, "南充市行政区域内传统地方戏剧的普查、保存、传承、发展、传播、利用等保护活动", .direct, "本条例", false⟩
theorem rule_4b4f180cab7f_2 (e : Evidence) :
    review check_4b4f180cab7f_2 e = expected check_4b4f180cab7f_2 ↔ applies check_4b4f180cab7f_2 e :=
  conclusion_iff check_4b4f180cab7f_2 e
example : tests check_4b4f180cab7f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第二条（节选）　本条例适用于南充市市、县（市、区）城市规划区内园林绿化的规划、建设、管理和保护。
直接适用与事项核对
-/
def check_76e0923632b9_2 : Rule :=
  ⟨none, "南充市市、县（市、区）城市规划区内园林绿化的规划、建设、管理和保护", .direct, "本条例", false⟩
theorem rule_76e0923632b9_2 (e : Evidence) :
    review check_76e0923632b9_2 e = expected check_76e0923632b9_2 ↔ applies check_76e0923632b9_2 e :=
  conclusion_iff check_76e0923632b9_2 e
example : tests check_76e0923632b9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第三条（节选）　本条例适用于南充市城市开发边界范围内城市景观风貌的规划、设计、建设、管理等保护活动。
直接适用与事项核对
-/
def check_cff42ec3936d_3 : Rule :=
  ⟨none, "南充市城市开发边界范围内城市景观风貌的规划、设计、建设、管理等保护活动", .direct, "本条例", false⟩
theorem rule_cff42ec3936d_3 (e : Evidence) :
    review check_cff42ec3936d_3 e = expected check_cff42ec3936d_3 ↔ applies check_cff42ec3936d_3 e :=
  conclusion_iff check_cff42ec3936d_3 e
example : tests check_cff42ec3936d_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第六十六条（节选）　南充市行政区域内其他县（市）的城市景观风貌保护可以参照本条例执行。
可选参照与事项核对
-/
def check_cff42ec3936d_66 : Rule :=
  ⟨none, "南充市行政区域内其他县（市）的城市景观风貌保护", .optional, "本条例执行", false⟩
theorem rule_cff42ec3936d_66 (e : Evidence) :
    review check_cff42ec3936d_66 e = expected check_cff42ec3936d_66 ↔ applies check_cff42ec3936d_66 e :=
  conclusion_iff check_cff42ec3936d_66 e
example : tests check_cff42ec3936d_66 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第三条（节选）　其他县（市）可以参照本条例执行。
可选参照与事项核对
-/
def check_6e3f3fc1d996_3 : Rule :=
  ⟨none, "其他县（市）", .optional, "本条例执行", false⟩
theorem rule_6e3f3fc1d996_3 (e : Evidence) :
    review check_6e3f3fc1d996_3 e = expected check_6e3f3fc1d996_3 ↔ applies check_6e3f3fc1d996_3 e :=
  conclusion_iff check_6e3f3fc1d996_3 e
example : tests check_6e3f3fc1d996_3 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第二条（节选）　本条例适用于南充市城市规划区、县人民政府所在地镇（街道）规划区、镇（乡）人民政府所在地的环境卫生管理及相关活动。
直接适用与事项核对
-/
def check_421bb1e539e8_2 : Rule :=
  ⟨none, "南充市城市规划区、县人民政府所在地镇（街道）规划区、镇（乡）人民政府所在地的环境卫生管理及相关活动", .direct, "本条例", false⟩
theorem rule_421bb1e539e8_2 (e : Evidence) :
    review check_421bb1e539e8_2 e = expected check_421bb1e539e8_2 ↔ applies check_421bb1e539e8_2 e :=
  conclusion_iff check_421bb1e539e8_2 e
example : tests check_421bb1e539e8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第二条（节选）　本条例适用于南充市行政区域内的物业管理活动及其监督管理。
直接适用与事项核对
-/
def check_9f4dbcbcf9e2_2 : Rule :=
  ⟨none, "南充市行政区域内的物业管理活动及其监督管理", .direct, "本条例", false⟩
theorem rule_9f4dbcbcf9e2_2 (e : Evidence) :
    review check_9f4dbcbcf9e2_2 e = expected check_9f4dbcbcf9e2_2 ↔ applies check_9f4dbcbcf9e2_2 e :=
  conclusion_iff check_9f4dbcbcf9e2_2 e
example : tests check_9f4dbcbcf9e2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第二条（节选）　本条例适用于南充市行政区域内生活垃圾的设施规划建设、源头减量、分类投放、分类收集、分类运输、分类处理以及监督管理等活动。
直接适用与事项核对
-/
def check_5c8363c90964_2 : Rule :=
  ⟨none, "南充市行政区域内生活垃圾的设施规划建设、源头减量、分类投放、分类收集、分类运输、分类处理以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_5c8363c90964_2 (e : Evidence) :
    review check_5c8363c90964_2 e = expected check_5c8363c90964_2 ↔ applies check_5c8363c90964_2 e :=
  conclusion_iff check_5c8363c90964_2 e
example : tests check_5c8363c90964_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
