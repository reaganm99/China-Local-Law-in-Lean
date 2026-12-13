import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二条（节选）　南京历史文化名城的规划、保护、利用和管理等相关活动，适用本条例。
直接适用与事项核对
-/
def check_9c6f3c48c5e0_2 : Rule :=
  ⟨none, "南京历史文化名城的规划、保护、利用和管理等相关活动", .direct, "本条例", false⟩
theorem rule_9c6f3c48c5e0_2 (e : Evidence) :
    review check_9c6f3c48c5e0_2 e = expected check_9c6f3c48c5e0_2 ↔ applies check_9c6f3c48c5e0_2 e :=
  conclusion_iff check_9c6f3c48c5e0_2 e
example : tests check_9c6f3c48c5e0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第十七条（节选）　本市各区人民代表大会常务委员会讨论、决定本行政区域内的重大事项，可以参照本规定执行。
可选参照与事项核对
-/
def check_e6828a162da1_17 : Rule :=
  ⟨none, "本市各区人民代表大会常务委员会讨论、决定本行政区域内的重大事项", .optional, "本规定执行", false⟩
theorem rule_e6828a162da1_17 (e : Evidence) :
    review check_e6828a162da1_17 e = expected check_e6828a162da1_17 ↔ applies check_e6828a162da1_17 e :=
  conclusion_iff check_e6828a162da1_17 e
example : tests check_e6828a162da1_17 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第二条（节选）　本市承担的国家公祭活动保障工作，开展的相关悼念活动以及国家公祭设施的保护、管理和利用，适用本条例。
直接适用与事项核对
-/
def check_b818cb4a569f_2 : Rule :=
  ⟨none, "本市承担的国家公祭活动保障工作，开展的相关悼念活动以及国家公祭设施的保护、管理和利用", .direct, "本条例", false⟩
theorem rule_b818cb4a569f_2 (e : Evidence) :
    review check_b818cb4a569f_2 e = expected check_b818cb4a569f_2 ↔ applies check_b818cb4a569f_2 e :=
  conclusion_iff check_b818cb4a569f_2 e
example : tests check_b818cb4a569f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十六条（节选）　对见义勇为群体的奖励，参照本条例执行。
参照执行与事项核对
-/
def check_7f7dfbdd987e_46 : Rule :=
  ⟨none, "对见义勇为群体的奖励", .byReference, "本条例执行", false⟩
theorem rule_7f7dfbdd987e_46 (e : Evidence) :
    review check_7f7dfbdd987e_46 e = expected check_7f7dfbdd987e_46 ↔ applies check_7f7dfbdd987e_46 e :=
  conclusion_iff check_7f7dfbdd987e_46 e
example : tests check_7f7dfbdd987e_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《南京市律师社会责任与执业保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
原文节选
第二条（节选）　本市促进律师履行社会责任、保障律师执业权利等工作，适用本条例。
直接适用与事项核对
-/
def check_b837f99564d0_2 : Rule :=
  ⟨none, "本市促进律师履行社会责任、保障律师执业权利等工作", .direct, "本条例", false⟩
theorem rule_b837f99564d0_2 (e : Evidence) :
    review check_b837f99564d0_2 e = expected check_b837f99564d0_2 ↔ applies check_b837f99564d0_2 e :=
  conclusion_iff check_b837f99564d0_2 e
example : tests check_b837f99564d0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第二条（节选）　本条例适用于南京市荣誉市民的称号授予、礼遇落实、服务保障以及其他相关工作。
直接适用与事项核对
-/
def check_09e123a1c40b_2 : Rule :=
  ⟨none, "南京市荣誉市民的称号授予、礼遇落实、服务保障以及其他相关工作", .direct, "本条例", false⟩
theorem rule_09e123a1c40b_2 (e : Evidence) :
    review check_09e123a1c40b_2 e = expected check_09e123a1c40b_2 ↔ applies check_09e123a1c40b_2 e :=
  conclusion_iff check_09e123a1c40b_2 e
example : tests check_09e123a1c40b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市政府投资建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe
原文节选
第二条（节选）　本市政府投资建设项目的审计监督工作，适用本条例。
直接适用与事项核对
-/
def check_b57331b048d5_2 : Rule :=
  ⟨none, "本市政府投资建设项目的审计监督工作", .direct, "本条例", false⟩
theorem rule_b57331b048d5_2 (e : Evidence) :
    review check_b57331b048d5_2 e = expected check_b57331b048d5_2 ↔ applies check_b57331b048d5_2 e :=
  conclusion_iff check_b57331b048d5_2 e
example : tests check_b57331b048d5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第二条（节选）　本市行政区域内燃气的规划和建设、经营和服务、燃气使用和器具管理、安全管理和应急处置及其监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_13a148e8e314_2 : Rule :=
  ⟨some "本市行政区域内", "燃气的规划和建设、经营和服务、燃气使用和器具管理、安全管理和应急处置及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_13a148e8e314_2 (e : Evidence) :
    review check_13a148e8e314_2 e = expected check_13a148e8e314_2 ↔ applies check_13a148e8e314_2 e :=
  conclusion_iff check_13a148e8e314_2 e
example : tests check_13a148e8e314_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第三条（节选）　景区的规划、建设、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_9cf3b30dee67_3 : Rule :=
  ⟨none, "景区的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_9cf3b30dee67_3 (e : Evidence) :
    review check_9cf3b30dee67_3 e = expected check_9cf3b30dee67_3 ↔ applies check_9cf3b30dee67_3 e :=
  conclusion_iff check_9cf3b30dee67_3 e
example : tests check_9cf3b30dee67_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第三条（节选）　景区的规划、建设、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_f727755933b9_3 : Rule :=
  ⟨none, "景区的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_f727755933b9_3 (e : Evidence) :
    review check_f727755933b9_3 e = expected check_f727755933b9_3 ↔ applies check_f727755933b9_3 e :=
  conclusion_iff check_f727755933b9_3 e
example : tests check_f727755933b9_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第四十四条（节选）　台湾同胞以其在港澳地区和外国的公司、企业、其他经济组织或者个人名义在本市的投资适用本条例。
直接适用与事项核对
-/
def check_d2c817345546_44 : Rule :=
  ⟨none, "台湾同胞以其在港澳地区和外国的公司、企业、其他经济组织或者个人名义在本市的投资", .direct, "本条例", false⟩
theorem rule_d2c817345546_44 (e : Evidence) :
    review check_d2c817345546_44 e = expected check_d2c817345546_44 ↔ applies check_d2c817345546_44 e :=
  conclusion_iff check_d2c817345546_44 e
example : tests check_d2c817345546_44 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
