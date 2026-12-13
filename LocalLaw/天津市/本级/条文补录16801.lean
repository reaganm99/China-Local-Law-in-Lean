import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二条（节选）　本条例适用于天津国家自主创新示范区（以下简称示范区）建设以及相关的管理、服务等活动。
独立分句的直接适用与事项核对
-/
def check_3a3560ea55e1_2 : Rule :=
  ⟨none, "天津国家自主创新示范区（以下简称示范区）建设以及相关的管理、服务等活动", .direct, "本条例", false⟩
theorem rule_3a3560ea55e1_2 (e : Evidence) :
    review check_3a3560ea55e1_2 e = expected check_3a3560ea55e1_2 ↔ applies check_3a3560ea55e1_2 e :=
  conclusion_iff check_3a3560ea55e1_2 e
example : tests check_3a3560ea55e1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第二条（节选）　本条例适用于市和区人民代表大会常务委员会（以下称人大常委会）开展规范性文件备案审查工作。
独立分句的直接适用与事项核对
-/
def check_0c36f6d1d318_2 : Rule :=
  ⟨none, "市和区人民代表大会常务委员会（以下称人大常委会）开展规范性文件备案审查工作", .direct, "本条例", false⟩
theorem rule_0c36f6d1d318_2 (e : Evidence) :
    review check_0c36f6d1d318_2 e = expected check_0c36f6d1d318_2 ↔ applies check_0c36f6d1d318_2 e :=
  conclusion_iff check_0c36f6d1d318_2 e
example : tests check_0c36f6d1d318_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二条（节选）　本条例适用于本市各级各类医院的安全秩序管理工作。
独立分句的直接适用与事项核对
-/
def check_2fec6f709158_2 : Rule :=
  ⟨none, "本市各级各类医院的安全秩序管理工作", .direct, "本条例", false⟩
theorem rule_2fec6f709158_2 (e : Evidence) :
    review check_2fec6f709158_2 e = expected check_2fec6f709158_2 ↔ applies check_2fec6f709158_2 e :=
  conclusion_iff check_2fec6f709158_2 e
example : tests check_2fec6f709158_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第二十八条（节选）　其他医疗机构的安全秩序管理工作，参照本条例有关规定执行。
独立分句的参照执行与事项核对
-/
def check_2fec6f709158_28 : Rule :=
  ⟨none, "其他医疗机构的安全秩序管理工作", .byReference, "本条例有关规定执行", true⟩
theorem rule_2fec6f709158_28 (e : Evidence) :
    review check_2fec6f709158_28 e = expected check_2fec6f709158_28 ↔ applies check_2fec6f709158_28 e :=
  conclusion_iff check_2fec6f709158_28 e
example : tests check_2fec6f709158_28 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二条（节选）　本市地方性法规的制定、修改、废止及解释，适用本条例。
独立分句的直接适用与事项核对
-/
def check_2f5eb3d9452c_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止及解释", .direct, "本条例", false⟩
theorem rule_2f5eb3d9452c_2 (e : Evidence) :
    review check_2f5eb3d9452c_2 e = expected check_2f5eb3d9452c_2 ↔ applies check_2f5eb3d9452c_2 e :=
  conclusion_iff check_2f5eb3d9452c_2 e
example : tests check_2f5eb3d9452c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二条（节选）　本办法适用于在本市行政区域内从事品种选育、种子生产经营和管理等活动。
独立分句的直接适用与事项核对
-/
def check_cde4d7109e23_2 : Rule :=
  ⟨some "在本市行政区域内", "从事品种选育、种子生产经营和管理等活动", .direct, "本办法", false⟩
theorem rule_cde4d7109e23_2 (e : Evidence) :
    review check_cde4d7109e23_2 e = expected check_cde4d7109e23_2 ↔ applies check_cde4d7109e23_2 e :=
  conclusion_iff check_cde4d7109e23_2 e
example : tests check_cde4d7109e23_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二条（节选）　本规定适用于本市行政区域内根据国防需要平时征集公民服现役的工作。
独立分句的直接适用与事项核对
-/
def check_944667664713_2 : Rule :=
  ⟨some "本市行政区域内", "根据国防需要平时征集公民服现役的工作", .direct, "本规定", false⟩
theorem rule_944667664713_2 (e : Evidence) :
    review check_944667664713_2 e = expected check_944667664713_2 ↔ applies check_944667664713_2 e :=
  conclusion_iff check_944667664713_2 e
example : tests check_944667664713_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二条（节选）　在本市行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a9f4e770646b_2 : Rule :=
  ⟨some "在本市行政区域内", "使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售和维修无线电发射设备，使用辐射无线电波的非无线电设备，以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_a9f4e770646b_2 (e : Evidence) :
    review check_a9f4e770646b_2 e = expected check_a9f4e770646b_2 ↔ applies check_a9f4e770646b_2 e :=
  conclusion_iff check_a9f4e770646b_2 e
example : tests check_a9f4e770646b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第二条（节选）　本条例适用于本市管辖海域和沿海地区范围内的边防治安管理。
独立分句的直接适用与事项核对
-/
def check_93b9635b56c0_2 : Rule :=
  ⟨none, "本市管辖海域和沿海地区范围内的边防治安管理", .direct, "本条例", false⟩
theorem rule_93b9635b56c0_2 (e : Evidence) :
    review check_93b9635b56c0_2 e = expected check_93b9635b56c0_2 ↔ applies check_93b9635b56c0_2 e :=
  conclusion_iff check_93b9635b56c0_2 e
example : tests check_93b9635b56c0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第二条（节选）　本市行政区域内燃气规划与建设、供气保障、燃气经营与服务、燃气使用、燃气设施保护、燃气安全事故预防与处理及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_df29656f29ec_2 : Rule :=
  ⟨some "本市行政区域内", "燃气规划与建设、供气保障、燃气经营与服务、燃气使用、燃气设施保护、燃气安全事故预防与处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_df29656f29ec_2 (e : Evidence) :
    review check_df29656f29ec_2 e = expected check_df29656f29ec_2 ↔ applies check_df29656f29ec_2 e :=
  conclusion_iff check_df29656f29ec_2 e
example : tests check_df29656f29ec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二条（节选）　在本市行政区域内从事肥料生产、经营、使用、管理等相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f226822ee1b4_2 : Rule :=
  ⟨some "在本市行政区域内", "从事肥料生产、经营、使用、管理等相关活动", .direct, "本条例", false⟩
theorem rule_f226822ee1b4_2 (e : Evidence) :
    review check_f226822ee1b4_2 e = expected check_f226822ee1b4_2 ↔ applies check_f226822ee1b4_2 e :=
  conclusion_iff check_f226822ee1b4_2 e
example : tests check_f226822ee1b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
