import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二条（节选）　本自治区行政区域内中医药医疗、预防、保健、科研、教育、产业、文化、对外交流及其监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3caa8f7fb4e6_2 : Rule :=
  ⟨some "本自治区行政区域内", "中医药医疗、预防、保健、科研、教育、产业、文化、对外交流及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_3caa8f7fb4e6_2 (e : Evidence) :
    review check_3caa8f7fb4e6_2 e = expected check_3caa8f7fb4e6_2 ↔ applies check_3caa8f7fb4e6_2 e :=
  conclusion_iff check_3caa8f7fb4e6_2 e
example : tests check_3caa8f7fb4e6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二条（节选）　本自治区行政区域内公安机关警务辅助人员的招聘、使用、管理、监督和保障，适用本条例。
独立分句的直接适用与事项核对
-/
def check_0725ff15442c_2 : Rule :=
  ⟨some "本自治区行政区域内", "公安机关警务辅助人员的招聘、使用、管理、监督和保障", .direct, "本条例", false⟩
theorem rule_0725ff15442c_2 (e : Evidence) :
    review check_0725ff15442c_2 e = expected check_0725ff15442c_2 ↔ applies check_0725ff15442c_2 e :=
  conclusion_iff check_0725ff15442c_2 e
example : tests check_0725ff15442c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四十五条（节选）　审判机关、检察机关和司法行政部门警务辅助人员的招聘、使用、管理、监督和保障，参照本条例有关规定执行；
独立分句的参照执行与事项核对
-/
def check_0725ff15442c_45 : Rule :=
  ⟨none, "审判机关、检察机关和司法行政部门警务辅助人员的招聘、使用、管理、监督和保障", .byReference, "本条例有关规定执行", true⟩
theorem rule_0725ff15442c_45 (e : Evidence) :
    review check_0725ff15442c_45 e = expected check_0725ff15442c_45 ↔ applies check_0725ff15442c_45 e :=
  conclusion_iff check_0725ff15442c_45 e
example : tests check_0725ff15442c_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第二条（节选）　本条例适用于本自治区行政区域内农作物种质资源保护与利用、育种创新、品种管理、种子生产经营和监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_d4664004c6ae_2 : Rule :=
  ⟨some "本自治区行政区域内", "农作物种质资源保护与利用、育种创新、品种管理、种子生产经营和监督管理等活动", .direct, "本条例", false⟩
theorem rule_d4664004c6ae_2 (e : Evidence) :
    review check_d4664004c6ae_2 e = expected check_d4664004c6ae_2 ↔ applies check_d4664004c6ae_2 e :=
  conclusion_iff check_d4664004c6ae_2 e
example : tests check_d4664004c6ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第二条（节选）　本自治区行政区域内司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_31a6894971ec_2 : Rule :=
  ⟨some "本自治区行政区域内", "司法鉴定机构、司法鉴定人及其司法鉴定活动的监督管理", .direct, "本条例", false⟩
theorem rule_31a6894971ec_2 (e : Evidence) :
    review check_31a6894971ec_2 e = expected check_31a6894971ec_2 ↔ applies check_31a6894971ec_2 e :=
  conclusion_iff check_31a6894971ec_2 e
example : tests check_31a6894971ec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第二条（节选）　自治区各级人民代表大会常务委员会对规范性文件进行备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_e2d3e0481cbb_2 : Rule :=
  ⟨none, "自治区各级人民代表大会常务委员会对规范性文件进行备案审查", .direct, "本条例", false⟩
theorem rule_e2d3e0481cbb_2 (e : Evidence) :
    review check_e2d3e0481cbb_2 e = expected check_e2d3e0481cbb_2 ↔ applies check_e2d3e0481cbb_2 e :=
  conclusion_iff check_e2d3e0481cbb_2 e
example : tests check_e2d3e0481cbb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二条（节选）　本自治区合同格式条款的制定、使用及监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_27510068e21b_2 : Rule :=
  ⟨none, "本自治区合同格式条款的制定、使用及监督管理", .direct, "本条例", false⟩
theorem rule_27510068e21b_2 (e : Evidence) :
    review check_27510068e21b_2 e = expected check_27510068e21b_2 ↔ applies check_27510068e21b_2 e :=
  conclusion_iff check_27510068e21b_2 e
example : tests check_27510068e21b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二条（节选）　本条例适用于本自治区行政区域固体废物污染环境的防治。
独立分句的直接适用与事项核对
-/
def check_1bb91f5e4999_2 : Rule :=
  ⟨none, "本自治区行政区域固体废物污染环境的防治", .direct, "本条例", false⟩
theorem rule_1bb91f5e4999_2 (e : Evidence) :
    review check_1bb91f5e4999_2 e = expected check_1bb91f5e4999_2 ↔ applies check_1bb91f5e4999_2 e :=
  conclusion_iff check_1bb91f5e4999_2 e
example : tests check_1bb91f5e4999_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第二条（节选）　在本自治区行政区域内从事生产经营活动的单位（以下统称生产经营单位）的安全生产以及相关监督管理活动，适用本条例；
独立分句的直接适用与事项核对
-/
def check_5a84430c13b4_2 : Rule :=
  ⟨some "在本自治区行政区域内", "从事生产经营活动的单位（以下统称生产经营单位）的安全生产以及相关监督管理活动", .direct, "本条例", false⟩
theorem rule_5a84430c13b4_2 (e : Evidence) :
    review check_5a84430c13b4_2 e = expected check_5a84430c13b4_2 ↔ applies check_5a84430c13b4_2 e :=
  conclusion_iff check_5a84430c13b4_2 e
example : tests check_5a84430c13b4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二条（节选）　本办法适用于本自治区行政区域内的消防工作和相关应急救援工作。
独立分句的直接适用与事项核对
-/
def check_c72ecc48ed37_2 : Rule :=
  ⟨some "本自治区行政区域内", "的消防工作和相关应急救援工作", .direct, "本办法", false⟩
theorem rule_c72ecc48ed37_2 (e : Evidence) :
    review check_c72ecc48ed37_2 e = expected check_c72ecc48ed37_2 ↔ applies check_c72ecc48ed37_2 e :=
  conclusion_iff check_c72ecc48ed37_2 e
example : tests check_c72ecc48ed37_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二条（节选）　本条例适用于本自治区行政区域内平时的征兵工作。
独立分句的直接适用与事项核对
-/
def check_e77a4d17dba5_2 : Rule :=
  ⟨some "本自治区行政区域内", "平时的征兵工作", .direct, "本条例", false⟩
theorem rule_e77a4d17dba5_2 (e : Evidence) :
    review check_e77a4d17dba5_2 e = expected check_e77a4d17dba5_2 ↔ applies check_e77a4d17dba5_2 e :=
  conclusion_iff check_e77a4d17dba5_2 e
example : tests check_e77a4d17dba5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二条（节选）　在本自治区行政区域内从事林木种质资源保护、利用，品种选育、审定和推广，以及林木种苗生产经营和服务管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a1748d8fa2ae_2 : Rule :=
  ⟨some "在本自治区行政区域内", "从事林木种质资源保护、利用，品种选育、审定和推广，以及林木种苗生产经营和服务管理等活动", .direct, "本条例", false⟩
theorem rule_a1748d8fa2ae_2 (e : Evidence) :
    review check_a1748d8fa2ae_2 e = expected check_a1748d8fa2ae_2 ↔ applies check_a1748d8fa2ae_2 e :=
  conclusion_iff check_a1748d8fa2ae_2 e
example : tests check_a1748d8fa2ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十八条（节选）　草种、林木中药材种的种质资源保护、利用，品种选育、审定和推广，以及生产经营和服务管理等活动，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_a1748d8fa2ae_48 : Rule :=
  ⟨none, "草种、林木中药材种的种质资源保护、利用，品种选育、审定和推广，以及生产经营和服务管理等活动", .byReference, "本条例执行", false⟩
theorem rule_a1748d8fa2ae_48 (e : Evidence) :
    review check_a1748d8fa2ae_48 e = expected check_a1748d8fa2ae_48 ↔ applies check_a1748d8fa2ae_48 e :=
  conclusion_iff check_a1748d8fa2ae_48 e
example : tests check_a1748d8fa2ae_48 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二条（节选）　本条例适用于本自治区行政区域内森林火灾的预防、扑救和灾后处置。
独立分句的直接适用与事项核对
-/
def check_5b45c14116b7_2 : Rule :=
  ⟨some "本自治区行政区域内", "森林火灾的预防、扑救和灾后处置", .direct, "本条例", false⟩
theorem rule_5b45c14116b7_2 (e : Evidence) :
    review check_5b45c14116b7_2 e = expected check_5b45c14116b7_2 ↔ applies check_5b45c14116b7_2 e :=
  conclusion_iff check_5b45c14116b7_2 e
example : tests check_5b45c14116b7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2661147a9
原文节选
第二条（节选）　在本自治区管辖海域内持续使用特定海域三个月以上的排他性用海活动，以及对海域使用的监督管理，适用本条例。
独立分句的直接适用与事项核对
-/
def check_ed6d36e39005_2 : Rule :=
  ⟨none, "在本自治区管辖海域内持续使用特定海域三个月以上的排他性用海活动，以及对海域使用的监督管理", .direct, "本条例", false⟩
theorem rule_ed6d36e39005_2 (e : Evidence) :
    review check_ed6d36e39005_2 e = expected check_ed6d36e39005_2 ↔ applies check_ed6d36e39005_2 e :=
  conclusion_iff check_ed6d36e39005_2 e
example : tests check_ed6d36e39005_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第二条（节选）　在本自治区行政区域内从事电梯设计、制造、安装、改造、修理、使用、维护保养、检验、检测、安全评估和监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_aa9480b84d91_2 : Rule :=
  ⟨some "在本自治区行政区域内", "从事电梯设计、制造、安装、改造、修理、使用、维护保养、检验、检测、安全评估和监督管理等活动", .direct, "本条例", false⟩
theorem rule_aa9480b84d91_2 (e : Evidence) :
    review check_aa9480b84d91_2 e = expected check_aa9480b84d91_2 ↔ applies check_aa9480b84d91_2 e :=
  conclusion_iff check_aa9480b84d91_2 e
example : tests check_aa9480b84d91_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第二条（节选）　自治区和设区的市的地方性法规，自治区和自治县的自治条例、单行条例的制定、修改、废止和解释适用本条例。
独立分句的直接适用与事项核对
-/
def check_0c4bde179be1_2 : Rule :=
  ⟨none, "自治区和设区的市的地方性法规，自治区和自治县的自治条例、单行条例的制定、修改、废止和解释", .direct, "本条例", false⟩
theorem rule_0c4bde179be1_2 (e : Evidence) :
    review check_0c4bde179be1_2 e = expected check_0c4bde179be1_2 ↔ applies check_0c4bde179be1_2 e :=
  conclusion_iff check_0c4bde179be1_2 e
example : tests check_0c4bde179be1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第二条（节选）　本自治区行政区域内开展维护和增进公民心理健康，预防、诊断、治疗精神障碍，促进精神障碍患者康复等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_84890e31113d_2 : Rule :=
  ⟨some "本自治区行政区域内", "开展维护和增进公民心理健康，预防、诊断、治疗精神障碍，促进精神障碍患者康复等活动", .direct, "本条例", false⟩
theorem rule_84890e31113d_2 (e : Evidence) :
    review check_84890e31113d_2 e = expected check_84890e31113d_2 ↔ applies check_84890e31113d_2 e :=
  conclusion_iff check_84890e31113d_2 e
example : tests check_84890e31113d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区航道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019242727b7a3879
原文节选
第二条（节选）　本条例适用于本自治区行政区域内航道的规划、建设、养护和保护及其监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_d04208e346a6_2 : Rule :=
  ⟨some "本自治区行政区域内", "航道的规划、建设、养护和保护及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_d04208e346a6_2 (e : Evidence) :
    review check_d04208e346a6_2 e = expected check_d04208e346a6_2 ↔ applies check_d04208e346a6_2 e :=
  conclusion_iff check_d04208e346a6_2 e
example : tests check_d04208e346a6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二条（节选）　在本自治区行政区域和管辖海域内从事野生动物保护、利用及其监督管理等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f0b12360e673_2 : Rule :=
  ⟨none, "在本自治区行政区域和管辖海域内从事野生动物保护、利用及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_f0b12360e673_2 (e : Evidence) :
    review check_f0b12360e673_2 e = expected check_f0b12360e673_2 ↔ applies check_f0b12360e673_2 e :=
  conclusion_iff check_f0b12360e673_2 e
example : tests check_f0b12360e673_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二条（节选）　在本自治区行政区域内从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1bc0869c33b6_2 : Rule :=
  ⟨some "在本自治区行政区域内", "从事地震监测预报、地震灾害预防、地震应急救援、地震灾后过渡性安置和恢复重建等防震减灾活动", .direct, "本条例", false⟩
theorem rule_1bc0869c33b6_2 (e : Evidence) :
    review check_1bc0869c33b6_2 e = expected check_1bc0869c33b6_2 ↔ applies check_1bc0869c33b6_2 e :=
  conclusion_iff check_1bc0869c33b6_2 e
example : tests check_1bc0869c33b6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二条（节选）　本自治区县级以上人民代表大会及其常务委员会审查批准预算、预算调整和决算，监督预算执行等预算审查监督工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_716111822760_2 : Rule :=
  ⟨none, "本自治区县级以上人民代表大会及其常务委员会审查批准预算、预算调整和决算，监督预算执行等预算审查监督工作", .direct, "本条例", false⟩
theorem rule_716111822760_2 (e : Evidence) :
    review check_716111822760_2 e = expected check_716111822760_2 ↔ applies check_716111822760_2 e :=
  conclusion_iff check_716111822760_2 e
example : tests check_716111822760_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
