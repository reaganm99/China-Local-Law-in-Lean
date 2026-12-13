import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第二条（节选）　本条例适用于义乌国际贸易综合改革试验区（以下简称义乌试验区）。
独立分句的直接适用与事项核对
-/
def check_f257573178d3_2 : Rule :=
  ⟨none, "义乌国际贸易综合改革试验区（以下简称义乌试验区）", .direct, "本条例", false⟩
theorem rule_f257573178d3_2 (e : Evidence) :
    review check_f257573178d3_2 e = expected check_f257573178d3_2 ↔ applies check_f257573178d3_2 e :=
  conclusion_iff check_f257573178d3_2 e
example : tests check_f257573178d3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二条（节选）　本省行政区域内交通建设工程质量和安全生产，以及对交通建设工程质量和安全生产的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a0174035763a_2 : Rule :=
  ⟨some "本省行政区域内", "交通建设工程质量和安全生产，以及对交通建设工程质量和安全生产的监督管理", .direct, "本条例", false⟩
theorem rule_a0174035763a_2 (e : Evidence) :
    review check_a0174035763a_2 e = expected check_a0174035763a_2 ↔ applies check_a0174035763a_2 e :=
  conclusion_iff check_a0174035763a_2 e
example : tests check_a0174035763a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第二条（节选）　本细则适用于本省不设区的市、市辖区、县、自治县（以下统称县级）和乡、民族乡、镇（以下统称乡级）的人民代表大会代表的选举。
独立分句的直接适用与事项核对
-/
def check_9ec180083ac7_2 : Rule :=
  ⟨none, "本省不设区的市、市辖区、县、自治县（以下统称县级）和乡、民族乡、镇（以下统称乡级）的人民代表大会代表的选举", .direct, "本细则", false⟩
theorem rule_9ec180083ac7_2 (e : Evidence) :
    review check_9ec180083ac7_2 e = expected check_9ec180083ac7_2 ↔ applies check_9ec180083ac7_2 e :=
  conclusion_iff check_9ec180083ac7_2 e
example : tests check_9ec180083ac7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第二条（节选）　本省行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e4ea9ff0f7c0_2 : Rule :=
  ⟨some "本省行政区域内", "司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理", .direct, "本条例", false⟩
theorem rule_e4ea9ff0f7c0_2 (e : Evidence) :
    review check_e4ea9ff0f7c0_2 e = expected check_e4ea9ff0f7c0_2 ↔ applies check_e4ea9ff0f7c0_2 e :=
  conclusion_iff check_e4ea9ff0f7c0_2 e
example : tests check_e4ea9ff0f7c0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第二条（节选）　本条例适用于本省行政区域内固体废物污染的防治。
独立分句的直接适用与事项核对
-/
def check_309bb9be6370_2 : Rule :=
  ⟨some "本省行政区域内", "固体废物污染的防治", .direct, "本条例", false⟩
theorem rule_309bb9be6370_2 (e : Evidence) :
    review check_309bb9be6370_2 e = expected check_309bb9be6370_2 ↔ applies check_309bb9be6370_2 e :=
  conclusion_iff check_309bb9be6370_2 e
example : tests check_309bb9be6370_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06530e1081c3f
原文节选
第六十六条（节选）　液态废物污染的防治，适用本条例；
独立分句的直接适用与事项核对
-/
def check_309bb9be6370_66 : Rule :=
  ⟨none, "液态废物污染的防治", .direct, "本条例", false⟩
theorem rule_309bb9be6370_66 (e : Evidence) :
    review check_309bb9be6370_66 e = expected check_309bb9be6370_66 ↔ applies check_309bb9be6370_66 e :=
  conclusion_iff check_309bb9be6370_66 e
example : tests check_309bb9be6370_66 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第二条（节选）　在本省行政区域内从事生产经营活动的单位的安全生产以及相关监督管理，适用本条例；
独立分句的直接适用与事项核对
-/
def check_b5167ffa0dff_2 : Rule :=
  ⟨some "在本省行政区域内", "从事生产经营活动的单位的安全生产以及相关监督管理", .direct, "本条例", false⟩
theorem rule_b5167ffa0dff_2 (e : Evidence) :
    review check_b5167ffa0dff_2 e = expected check_b5167ffa0dff_2 ↔ applies check_b5167ffa0dff_2 e :=
  conclusion_iff check_b5167ffa0dff_2 e
example : tests check_b5167ffa0dff_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第二条（节选）　本省行政区域内机动车排气污染的防治，适用本条例。
独立分句的直接适用与事项核对
-/
def check_77ad534b25e0_2 : Rule :=
  ⟨some "本省行政区域内", "机动车排气污染的防治", .direct, "本条例", false⟩
theorem rule_77ad534b25e0_2 (e : Evidence) :
    review check_77ad534b25e0_2 e = expected check_77ad534b25e0_2 ↔ applies check_77ad534b25e0_2 e :=
  conclusion_iff check_77ad534b25e0_2 e
example : tests check_77ad534b25e0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第五十五条（节选）　在本省从事检验服务活动的外省及境外检验机构的检验服务及相关监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_07db8d648960_55 : Rule :=
  ⟨none, "在本省从事检验服务活动的外省及境外检验机构的检验服务及相关监督管理", .direct, "本条例", false⟩
theorem rule_07db8d648960_55 (e : Evidence) :
    review check_07db8d648960_55 e = expected check_07db8d648960_55 ↔ applies check_07db8d648960_55 e :=
  conclusion_iff check_07db8d648960_55 e
example : tests check_07db8d648960_55 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第二条（节选）　本条例适用于本省海域内停泊、航行、作业的各类船舶和沿海地区相关单位、人员的边防治安管理。
独立分句的直接适用与事项核对
-/
def check_2a1744aeb26f_2 : Rule :=
  ⟨none, "本省海域内停泊、航行、作业的各类船舶和沿海地区相关单位、人员的边防治安管理", .direct, "本条例", false⟩
theorem rule_2a1744aeb26f_2 (e : Evidence) :
    review check_2a1744aeb26f_2 e = expected check_2a1744aeb26f_2 ↔ applies check_2a1744aeb26f_2 e :=
  conclusion_iff check_2a1744aeb26f_2 e
example : tests check_2a1744aeb26f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二条（节选）　在本省管辖海域内持续使用特定海域三个月以上的排他性用海活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_9f30a973ea2c_2 : Rule :=
  ⟨none, "在本省管辖海域内持续使用特定海域三个月以上的排他性用海活动", .direct, "本条例", false⟩
theorem rule_9f30a973ea2c_2 (e : Evidence) :
    review check_9f30a973ea2c_2 e = expected check_9f30a973ea2c_2 ↔ applies check_9f30a973ea2c_2 e :=
  conclusion_iff check_9f30a973ea2c_2 e
example : tests check_9f30a973ea2c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第二条（节选）　本省各级人民代表大会、县级以上人民代表大会常务委员会审查和批准预算、预算调整方案和决算，监督预算执行，适用本条例。
独立分句的直接适用与事项核对
-/
def check_010f64d20836_2 : Rule :=
  ⟨none, "本省各级人民代表大会、县级以上人民代表大会常务委员会审查和批准预算、预算调整方案和决算，监督预算执行", .direct, "本条例", false⟩
theorem rule_010f64d20836_2 (e : Evidence) :
    review check_010f64d20836_2 e = expected check_010f64d20836_2 ↔ applies check_010f64d20836_2 e :=
  conclusion_iff check_010f64d20836_2 e
example : tests check_010f64d20836_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第二条（节选）　本省高质量发展建设共同富裕示范区（以下称示范区建设）促进工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_968e59c30dc9_2 : Rule :=
  ⟨none, "本省高质量发展建设共同富裕示范区（以下称示范区建设）促进工作", .direct, "本条例", false⟩
theorem rule_968e59c30dc9_2 (e : Evidence) :
    review check_968e59c30dc9_2 e = expected check_968e59c30dc9_2 ↔ applies check_968e59c30dc9_2 e :=
  conclusion_iff check_968e59c30dc9_2 e
example : tests check_968e59c30dc9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
