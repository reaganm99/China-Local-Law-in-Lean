import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第二条（节选）　本条例适用于自治区行政区域内的中医药医疗、预防保健、科研、教育、产业、文化以及监督管理等活动。
独立分句的直接适用与事项核对
-/
def check_76a53ed93c63_2 : Rule :=
  ⟨some "自治区行政区域内", "的中医药医疗、预防保健、科研、教育、产业、文化以及监督管理等活动", .direct, "本条例", false⟩
theorem rule_76a53ed93c63_2 (e : Evidence) :
    review check_76a53ed93c63_2 e = expected check_76a53ed93c63_2 ↔ applies check_76a53ed93c63_2 e :=
  conclusion_iff check_76a53ed93c63_2 e
example : tests check_76a53ed93c63_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第二条（节选）　自治区人大常委会制定、修改地方性法规草案公示工作适用本规定。
独立分句的直接适用与事项核对
-/
def check_400a51e4ba9e_2 : Rule :=
  ⟨none, "自治区人大常委会制定、修改地方性法规草案公示工作", .direct, "本规定", false⟩
theorem rule_400a51e4ba9e_2 (e : Evidence) :
    review check_400a51e4ba9e_2 e = expected check_400a51e4ba9e_2 ↔ applies check_400a51e4ba9e_2 e :=
  conclusion_iff check_400a51e4ba9e_2 e
example : tests check_400a51e4ba9e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175405d3dd9136e
原文节选
第二条（节选）　本条例适用于自治区行政区域内公安机关警务辅助人员的招聘使用、职业保障和管理监督等活动。
独立分句的直接适用与事项核对
-/
def check_d35b3c504bec_2 : Rule :=
  ⟨some "自治区行政区域内", "公安机关警务辅助人员的招聘使用、职业保障和管理监督等活动", .direct, "本条例", false⟩
theorem rule_d35b3c504bec_2 (e : Evidence) :
    review check_d35b3c504bec_2 e = expected check_d35b3c504bec_2 ↔ applies check_d35b3c504bec_2 e :=
  conclusion_iff check_d35b3c504bec_2 e
example : tests check_d35b3c504bec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第二条（节选）　本自治区行政区域内的各类企业、个体经济组织、民办非企业单位以及国家机关、事业组织、社会团体等用人单位（以下统称用人单位）与劳动者建立或者形成劳动关系，适用本条例。
独立分句的直接适用与事项核对
-/
def check_99e644f36e45_2 : Rule :=
  ⟨some "本自治区行政区域内", "的各类企业、个体经济组织、民办非企业单位以及国家机关、事业组织、社会团体等用人单位（以下统称用人单位）与劳动者建立或者形成劳动关系", .direct, "本条例", false⟩
theorem rule_99e644f36e45_2 (e : Evidence) :
    review check_99e644f36e45_2 e = expected check_99e644f36e45_2 ↔ applies check_99e644f36e45_2 e :=
  conclusion_iff check_99e644f36e45_2 e
example : tests check_99e644f36e45_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第三条（节选）　在自治区行政区域内依据中医理论、技术、方法开展的医疗、预防、保健、康复以及教育、科研及对外交流等活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_b10012f1c9bd_3 : Rule :=
  ⟨some "在自治区行政区域内", "依据中医理论、技术、方法开展的医疗、预防、保健、康复以及教育、科研及对外交流等活动", .direct, "本条例", false⟩
theorem rule_b10012f1c9bd_3 (e : Evidence) :
    review check_b10012f1c9bd_3 e = expected check_b10012f1c9bd_3 ↔ applies check_b10012f1c9bd_3 e :=
  conclusion_iff check_b10012f1c9bd_3 e
example : tests check_b10012f1c9bd_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第二条（节选）　自治区各级人民代表大会常务委员会（以下简称人大常委会）开展规范性文件备案审查工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_3643bcdc3a72_2 : Rule :=
  ⟨none, "自治区各级人民代表大会常务委员会（以下简称人大常委会）开展规范性文件备案审查工作", .direct, "本条例", false⟩
theorem rule_3643bcdc3a72_2 (e : Evidence) :
    review check_3643bcdc3a72_2 e = expected check_3643bcdc3a72_2 ↔ applies check_3643bcdc3a72_2 e :=
  conclusion_iff check_3643bcdc3a72_2 e
example : tests check_3643bcdc3a72_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二条（节选）　本条例适用于自治区行政区域内固体废物污染环境的防治及其监督管理活动。
独立分句的直接适用与事项核对
-/
def check_81eb94a0b204_2 : Rule :=
  ⟨some "自治区行政区域内", "固体废物污染环境的防治及其监督管理活动", .direct, "本条例", false⟩
theorem rule_81eb94a0b204_2 (e : Evidence) :
    review check_81eb94a0b204_2 e = expected check_81eb94a0b204_2 ↔ applies check_81eb94a0b204_2 e :=
  conclusion_iff check_81eb94a0b204_2 e
example : tests check_81eb94a0b204_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第六十一条（节选）　液态废物的污染防治，适用本条例；
独立分句的直接适用与事项核对
-/
def check_81eb94a0b204_61 : Rule :=
  ⟨none, "液态废物的污染防治", .direct, "本条例", false⟩
theorem rule_81eb94a0b204_61 (e : Evidence) :
    review check_81eb94a0b204_61 e = expected check_81eb94a0b204_61 ↔ applies check_81eb94a0b204_61 e :=
  conclusion_iff check_81eb94a0b204_61 e
example : tests check_81eb94a0b204_61 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第二条（节选）　本自治区行政区域内的文物和具有科学价值的古脊椎动物化石、古植物化石、古人类化石、地震遗址的保护、利用和管理，适用本办法。
独立分句的直接适用与事项核对
-/
def check_c16c85cf3155_2 : Rule :=
  ⟨some "本自治区行政区域内", "的文物和具有科学价值的古脊椎动物化石、古植物化石、古人类化石、地震遗址的保护、利用和管理", .direct, "本办法", false⟩
theorem rule_c16c85cf3155_2 (e : Evidence) :
    review check_c16c85cf3155_2 e = expected check_c16c85cf3155_2 ↔ applies check_c16c85cf3155_2 e :=
  conclusion_iff check_c16c85cf3155_2 e
example : tests check_c16c85cf3155_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963358469e6076
原文节选
第二条（节选）　本办法适用于自治区行政区域内的消防安全工作。
独立分句的直接适用与事项核对
-/
def check_c603a37ff111_2 : Rule :=
  ⟨some "自治区行政区域内", "的消防安全工作", .direct, "本办法", false⟩
theorem rule_c603a37ff111_2 (e : Evidence) :
    review check_c603a37ff111_2 e = expected check_c603a37ff111_2 ↔ applies check_c603a37ff111_2 e :=
  conclusion_iff check_c603a37ff111_2 e
example : tests check_c603a37ff111_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第四十三条（节选）　抢险救灾及其他临时性建筑物和农民自建两层以下住宅的勘察、设计，不适用本条例。
独立分句的排除适用与事项核对
-/
def check_6ee58cbdb214_43 : Rule :=
  ⟨none, "抢险救灾及其他临时性建筑物和农民自建两层以下住宅的勘察、设计", .exclude, "本条例", false⟩
theorem rule_6ee58cbdb214_43 (e : Evidence) :
    review check_6ee58cbdb214_43 e = expected check_6ee58cbdb214_43 ↔ applies check_6ee58cbdb214_43 e :=
  conclusion_iff check_6ee58cbdb214_43 e
example : tests check_6ee58cbdb214_43 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《宁夏回族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbf39a306c9
原文节选
第二条（节选）　本条例适用于平时自治区行政区域内根据国防需要征集公民服现役的工作。
独立分句的直接适用与事项核对
-/
def check_2e6d9f9fe35d_2 : Rule :=
  ⟨none, "平时自治区行政区域内根据国防需要征集公民服现役的工作", .direct, "本条例", false⟩
theorem rule_2e6d9f9fe35d_2 (e : Evidence) :
    review check_2e6d9f9fe35d_2 e = expected check_2e6d9f9fe35d_2 ↔ applies check_2e6d9f9fe35d_2 e :=
  conclusion_iff check_2e6d9f9fe35d_2 e
example : tests check_2e6d9f9fe35d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二条（节选）　本条例适用于在自治区行政区域内从事生产、经营、运输、储存、燃放烟花爆竹及其安全管理活动的单位和个人。
独立分句的直接适用与事项核对
-/
def check_26f009961dfc_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事生产、经营、运输、储存、燃放烟花爆竹及其安全管理活动的单位和个人", .direct, "本条例", false⟩
theorem rule_26f009961dfc_2 (e : Evidence) :
    review check_26f009961dfc_2 e = expected check_26f009961dfc_2 ↔ applies check_26f009961dfc_2 e :=
  conclusion_iff check_26f009961dfc_2 e
example : tests check_26f009961dfc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二条（节选）　自治区行政区域内燃气发展规划与应急保障、燃气经营与服务、燃气使用与燃烧器具管理、燃气设施保护、燃气安全事故预防与处理及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_31dd8a21a374_2 : Rule :=
  ⟨some "自治区行政区域内", "燃气发展规划与应急保障、燃气经营与服务、燃气使用与燃烧器具管理、燃气设施保护、燃气安全事故预防与处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_31dd8a21a374_2 (e : Evidence) :
    review check_31dd8a21a374_2 e = expected check_31dd8a21a374_2 ↔ applies check_31dd8a21a374_2 e :=
  conclusion_iff check_31dd8a21a374_2 e
example : tests check_31dd8a21a374_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第二条（节选）　在自治区行政区域内从事畜禽屠宰及其监督管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_1c587638c036_2 : Rule :=
  ⟨some "在自治区行政区域内", "从事畜禽屠宰及其监督管理活动", .direct, "本条例", false⟩
theorem rule_1c587638c036_2 (e : Evidence) :
    review check_1c587638c036_2 e = expected check_1c587638c036_2 ↔ applies check_1c587638c036_2 e :=
  conclusion_iff check_1c587638c036_2 e
example : tests check_1c587638c036_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第二条（节选）　自治区行政区域内从事粮食生产、储备、流通、加工、应急、节约、监督管理等粮食安全保障活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_35c773aaf66f_2 : Rule :=
  ⟨some "自治区行政区域内", "从事粮食生产、储备、流通、加工、应急、节约、监督管理等粮食安全保障活动", .direct, "本条例", false⟩
theorem rule_35c773aaf66f_2 (e : Evidence) :
    review check_35c773aaf66f_2 e = expected check_35c773aaf66f_2 ↔ applies check_35c773aaf66f_2 e :=
  conclusion_iff check_35c773aaf66f_2 e
example : tests check_35c773aaf66f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第二条（节选）　在自治区行政区域内开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_375cf2a653a3_2 : Rule :=
  ⟨some "在自治区行政区域内", "开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动", .direct, "本条例", false⟩
theorem rule_375cf2a653a3_2 (e : Evidence) :
    review check_375cf2a653a3_2 e = expected check_375cf2a653a3_2 ↔ applies check_375cf2a653a3_2 e :=
  conclusion_iff check_375cf2a653a3_2 e
example : tests check_375cf2a653a3_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
