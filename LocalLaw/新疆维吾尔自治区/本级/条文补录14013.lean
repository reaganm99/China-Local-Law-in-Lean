import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第二条（节选）　自治区人大常委会任免、决定任免、决定代理、批准任免，撤销地方国家机关工作人员职务，接受自治区人民代表大会选举和常委会任命的地方国家机关工作人员的辞职等，均适用本办法。
直接适用与事项核对
-/
def check_0a61a79d654c_2 : Rule :=
  ⟨none, "自治区人大常委会任免、决定任免、决定代理、批准任免，撤销地方国家机关工作人员职务，接受自治区人民代表大会选举和常委会任命的地方国家机关工作人员的辞职等", .direct, "本办法", false⟩
theorem rule_0a61a79d654c_2 (e : Evidence) :
    review check_0a61a79d654c_2 e = expected check_0a61a79d654c_2 ↔ applies check_0a61a79d654c_2 e :=
  conclusion_iff check_0a61a79d654c_2 e
example : tests check_0a61a79d654c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第二条（节选）　常务委员会讨论决定自治区行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族、宗教等工作的重大事项和项目，适用本规定。
直接适用与事项核对
-/
def check_0985764f5aa9_2 : Rule :=
  ⟨none, "常务委员会讨论决定自治区行政区域内政治、经济、教育、科学、文化、卫生、生态环境保护、自然资源、城乡建设、民政、社会保障、民族、宗教等工作的重大事项和项目", .direct, "本规定", false⟩
theorem rule_0985764f5aa9_2 (e : Evidence) :
    review check_0985764f5aa9_2 e = expected check_0985764f5aa9_2 ↔ applies check_0985764f5aa9_2 e :=
  conclusion_iff check_0985764f5aa9_2 e
example : tests check_0985764f5aa9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二条（节选）　自治区行政区域内从事信息化发展规划编制、信息工程建设、信息技术推广应用、信息资源开发利用、信息产业发展、信息安全保障及其相关活动的，适用本条例。
直接适用与事项核对
-/
def check_1ac8ba9c4060_2 : Rule :=
  ⟨some "自治区行政区域内", "从事信息化发展规划编制、信息工程建设、信息技术推广应用、信息资源开发利用、信息产业发展、信息安全保障及其相关活动的", .direct, "本条例", false⟩
theorem rule_1ac8ba9c4060_2 (e : Evidence) :
    review check_1ac8ba9c4060_2 e = expected check_1ac8ba9c4060_2 ↔ applies check_1ac8ba9c4060_2 e :=
  conclusion_iff check_1ac8ba9c4060_2 e
example : tests check_1ac8ba9c4060_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区农村集体经济组织资产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333246141eb
原文节选
第二条（节选）　本条例适用于自治区农村集体经济组织所有的资产的管理。
直接适用与事项核对
-/
def check_381786643e01_2 : Rule :=
  ⟨none, "自治区农村集体经济组织所有的资产的管理", .direct, "本条例", false⟩
theorem rule_381786643e01_2 (e : Evidence) :
    review check_381786643e01_2 e = expected check_381786643e01_2 ↔ applies check_381786643e01_2 e :=
  conclusion_iff check_381786643e01_2 e
example : tests check_381786643e01_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二条（节选）　喀什古城的规划、保护、传承和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_57cd084872b5_2 : Rule :=
  ⟨none, "喀什古城的规划、保护、传承和利用等活动", .direct, "本条例", false⟩
theorem rule_57cd084872b5_2 (e : Evidence) :
    review check_57cd084872b5_2 e = expected check_57cd084872b5_2 ↔ applies check_57cd084872b5_2 e :=
  conclusion_iff check_57cd084872b5_2 e
example : tests check_57cd084872b5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二条（节选）　本条例适用于新疆维吾尔自治区行政区域内天山自然遗产地的保护与管理。
直接适用与事项核对
-/
def check_9ad033b7f82c_2 : Rule :=
  ⟨none, "新疆维吾尔自治区行政区域内天山自然遗产地的保护与管理", .direct, "本条例", false⟩
theorem rule_9ad033b7f82c_2 (e : Evidence) :
    review check_9ad033b7f82c_2 e = expected check_9ad033b7f82c_2 ↔ applies check_9ad033b7f82c_2 e :=
  conclusion_iff check_9ad033b7f82c_2 e
example : tests check_9ad033b7f82c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第二十七条（节选）　本办法适用于乡、民族乡人民政府所在地设立的居民委员会。
直接适用与事项核对
-/
def check_e7cb6bfaa6d1_27 : Rule :=
  ⟨none, "乡、民族乡人民政府所在地设立的居民委员会", .direct, "本办法", false⟩
theorem rule_e7cb6bfaa6d1_27 (e : Evidence) :
    review check_e7cb6bfaa6d1_27 e = expected check_e7cb6bfaa6d1_27 ↔ applies check_e7cb6bfaa6d1_27 e :=
  conclusion_iff check_e7cb6bfaa6d1_27 e
example : tests check_e7cb6bfaa6d1_27 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二条（节选）　本规定适用于在各级各类学校和其他教育机构中专门从事教育教学工作的教师。
直接适用与事项核对
-/
def check_9ed8dc006024_2 : Rule :=
  ⟨none, "在各级各类学校和其他教育机构中专门从事教育教学工作的教师", .direct, "本规定", false⟩
theorem rule_9ed8dc006024_2 (e : Evidence) :
    review check_9ed8dc006024_2 e = expected check_9ed8dc006024_2 ↔ applies check_9ed8dc006024_2 e :=
  conclusion_iff check_9ed8dc006024_2 e
example : tests check_9ed8dc006024_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第四十三条（节选）　抢险救灾及其他临时性建筑设施和农民自建低层住宅的建筑活动，不适用本条例。
排除适用与事项核对
-/
def check_3ed6fe051900_43 : Rule :=
  ⟨none, "抢险救灾及其他临时性建筑设施和农民自建低层住宅的建筑活动", .exclude, "本条例", false⟩
theorem rule_3ed6fe051900_43 (e : Evidence) :
    review check_3ed6fe051900_43 e = expected check_3ed6fe051900_43 ↔ applies check_3ed6fe051900_43 e :=
  conclusion_iff check_3ed6fe051900_43 e
example : tests check_3ed6fe051900_43 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二条（节选）　本条例适用于自治区境内的天然河道、人工水道（包括湖泊、行洪区、滞洪区）。
直接适用与事项核对
-/
def check_4345d7e6c99b_2 : Rule :=
  ⟨none, "自治区境内的天然河道、人工水道（包括湖泊、行洪区、滞洪区）", .direct, "本条例", false⟩
theorem rule_4345d7e6c99b_2 (e : Evidence) :
    review check_4345d7e6c99b_2 e = expected check_4345d7e6c99b_2 ↔ applies check_4345d7e6c99b_2 e :=
  conclusion_iff check_4345d7e6c99b_2 e
example : tests check_4345d7e6c99b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二条（节选）　本条例适用于自治区行政区域内涉案财物价格认定工作。
直接适用与事项核对
-/
def check_597bb242d9a8_2 : Rule :=
  ⟨some "自治区行政区域内", "涉案财物价格认定工作", .direct, "本条例", false⟩
theorem rule_597bb242d9a8_2 (e : Evidence) :
    review check_597bb242d9a8_2 e = expected check_597bb242d9a8_2 ↔ applies check_597bb242d9a8_2 e :=
  conclusion_iff check_597bb242d9a8_2 e
example : tests check_597bb242d9a8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二条（节选）　自治区行政区域内住宅物业管理、服务及其监督管理活动，适用本条例；
直接适用与事项核对
-/
def check_4ff48313a194_2 : Rule :=
  ⟨some "自治区行政区域内", "住宅物业管理、服务及其监督管理活动", .direct, "本条例", false⟩
theorem rule_4ff48313a194_2 (e : Evidence) :
    review check_4ff48313a194_2 e = expected check_4ff48313a194_2 ↔ applies check_4ff48313a194_2 e :=
  conclusion_iff check_4ff48313a194_2 e
example : tests check_4ff48313a194_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五十五条（节选）　大豆、油料、食用植物油的生产、收购、储存、加工、销售、运输等经营活动适用本条例。
直接适用与事项核对
-/
def check_66cf3fe83bc4_55 : Rule :=
  ⟨none, "大豆、油料、食用植物油的生产、收购、储存、加工、销售、运输等经营活动", .direct, "本条例", false⟩
theorem rule_66cf3fe83bc4_55 (e : Evidence) :
    review check_66cf3fe83bc4_55 e = expected check_66cf3fe83bc4_55 ↔ applies check_66cf3fe83bc4_55 e :=
  conclusion_iff check_66cf3fe83bc4_55 e
example : tests check_66cf3fe83bc4_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
