import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第一条（节选）　为了加强和规范不设区的市、市辖区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0a8363e350aa_1 : Rule :=
  ⟨["加强和规范不设区的市、市辖区人民代表大会常务委员会街道工作委员会（以下简称人大街道工委）的工作"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_0a8363e350aa_1 (e : Review) :
    linked check_0a8363e350aa_1 e = true ↔ e.sameVersion = true ∧ check_0a8363e350aa_1.goals ≠ [] ∧
      (∀ g ∈ check_0a8363e350aa_1.goals, e.supported g = true) ∧
      (∀ s, check_0a8363e350aa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a8363e350aa_1.background = some s → e.identified s = true) :=
  linked_iff check_0a8363e350aa_1 e
set_option maxRecDepth 4096 in
example : tests check_0a8363e350aa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第一条（节选）　为了加强和规范乡镇人民代表大会的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_adb3eff7335a_1 : Rule :=
  ⟨["加强和规范乡镇人民代表大会的工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定", some "结合本省实际"⟩
theorem rule_adb3eff7335a_1 (e : Review) :
    linked check_adb3eff7335a_1 e = true ↔ e.sameVersion = true ∧ check_adb3eff7335a_1.goals ≠ [] ∧
      (∀ g ∈ check_adb3eff7335a_1.goals, e.supported g = true) ∧
      (∀ s, check_adb3eff7335a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_adb3eff7335a_1.background = some s → e.identified s = true) :=
  linked_iff check_adb3eff7335a_1 e
set_option maxRecDepth 4096 in
example : tests check_adb3eff7335a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第一条（节选）　为了保障省人民代表大会常务委员会依法开展工作，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》及其他有关法律的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_091aa65d4696_1 : Rule :=
  ⟨["保障省人民代表大会常务委员会依法开展工作"], some "根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》及其他有关法律的规定", some "结合本省实际"⟩
theorem rule_091aa65d4696_1 (e : Review) :
    linked check_091aa65d4696_1 e = true ↔ e.sameVersion = true ∧ check_091aa65d4696_1.goals ≠ [] ∧
      (∀ g ∈ check_091aa65d4696_1.goals, e.supported g = true) ∧
      (∀ s, check_091aa65d4696_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_091aa65d4696_1.background = some s → e.identified s = true) :=
  linked_iff check_091aa65d4696_1 e
set_option maxRecDepth 4096 in
example : tests check_091aa65d4696_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第一条（节选）　为了保障省人民代表大会（以下简称代表大会）依法行使职权，根据宪法、地方各级人民代表大会和地方各级人民政府组织法等法律规定，结合工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_0e2a86c0d302_1 : Rule :=
  ⟨["保障省人民代表大会（以下简称代表大会）依法行使职权"], some "根据宪法、地方各级人民代表大会和地方各级人民政府组织法等法律规定", some "结合工作实际"⟩
theorem rule_0e2a86c0d302_1 (e : Review) :
    linked check_0e2a86c0d302_1 e = true ↔ e.sameVersion = true ∧ check_0e2a86c0d302_1.goals ≠ [] ∧
      (∀ g ∈ check_0e2a86c0d302_1.goals, e.supported g = true) ∧
      (∀ s, check_0e2a86c0d302_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0e2a86c0d302_1.background = some s → e.identified s = true) :=
  linked_iff check_0e2a86c0d302_1 e
set_option maxRecDepth 4096 in
example : tests check_0e2a86c0d302_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第一条（节选）　为了规范企业工资集体协商行为，保护劳动者的合法权益，促进劳动关系的和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fa111cf5f5b2_1 : Rule :=
  ⟨["规范企业工资集体协商行为", "保护劳动者的合法权益", "促进劳动关系的和谐稳定"], some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》和有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_fa111cf5f5b2_1 (e : Review) :
    linked check_fa111cf5f5b2_1 e = true ↔ e.sameVersion = true ∧ check_fa111cf5f5b2_1.goals ≠ [] ∧
      (∀ g ∈ check_fa111cf5f5b2_1.goals, e.supported g = true) ∧
      (∀ s, check_fa111cf5f5b2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fa111cf5f5b2_1.background = some s → e.identified s = true) :=
  linked_iff check_fa111cf5f5b2_1 e
set_option maxRecDepth 4096 in
example : tests check_fa111cf5f5b2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82
原文节选
第一条（节选）　为了实施《中华人民共和国反不正当竞争法》，制止不正当竞争行为，维护公平竞争秩序，保护经营者和消费者的合法权益，优化营商环境，促进社会主义市场经济健康发展，结合本省实际，制定本条例。
制定目的与本地前提核对
-/
def check_a8b22c7b0bf9_1 : Rule :=
  ⟨["实施《中华人民共和国反不正当竞争法》", "制止不正当竞争行为", "维护公平竞争秩序", "保护经营者和消费者的合法权益", "优化营商环境", "促进社会主义市场经济健康发展"], none, some "结合本省实际"⟩
theorem rule_a8b22c7b0bf9_1 (e : Review) :
    linked check_a8b22c7b0bf9_1 e = true ↔ e.sameVersion = true ∧ check_a8b22c7b0bf9_1.goals ≠ [] ∧
      (∀ g ∈ check_a8b22c7b0bf9_1.goals, e.supported g = true) ∧
      (∀ s, check_a8b22c7b0bf9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a8b22c7b0bf9_1.background = some s → e.identified s = true) :=
  linked_iff check_a8b22c7b0bf9_1 e
set_option maxRecDepth 4096 in
example : tests check_a8b22c7b0bf9_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第一条（节选）　为加强城市房地产交易活动的管理，规范城市房地产交易行为，保护房地产交易当事人的合法权益，促进房地产业的发展，根据《中华人民共和国城市房地产管理法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f9c337ff9d6b_1 : Rule :=
  ⟨["加强城市房地产交易活动的管理", "规范城市房地产交易行为", "保护房地产交易当事人的合法权益", "促进房地产业的发展"], some "根据《中华人民共和国城市房地产管理法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_f9c337ff9d6b_1 (e : Review) :
    linked check_f9c337ff9d6b_1 e = true ↔ e.sameVersion = true ∧ check_f9c337ff9d6b_1.goals ≠ [] ∧
      (∀ g ∈ check_f9c337ff9d6b_1.goals, e.supported g = true) ∧
      (∀ s, check_f9c337ff9d6b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9c337ff9d6b_1.background = some s → e.identified s = true) :=
  linked_iff check_f9c337ff9d6b_1 e
set_option maxRecDepth 4096 in
example : tests check_f9c337ff9d6b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第一条（节选）　为了促进外来投资，提高外来投资服务水平，保护外来投资者合法权益，全方位推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_830139da6ce9_1 : Rule :=
  ⟨["促进外来投资", "提高外来投资服务水平", "保护外来投资者合法权益", "全方位推动高质量发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_830139da6ce9_1 (e : Review) :
    linked check_830139da6ce9_1 e = true ↔ e.sameVersion = true ∧ check_830139da6ce9_1.goals ≠ [] ∧
      (∀ g ∈ check_830139da6ce9_1.goals, e.supported g = true) ∧
      (∀ s, check_830139da6ce9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_830139da6ce9_1.background = some s → e.identified s = true) :=
  linked_iff check_830139da6ce9_1 e
set_option maxRecDepth 4096 in
example : tests check_830139da6ce9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第一条（节选）　为了保护女职工在劳动中的安全与健康，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3dd6d638f74d_1 : Rule :=
  ⟨["保护女职工在劳动中的安全与健康"], some "根据有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_3dd6d638f74d_1 (e : Review) :
    linked check_3dd6d638f74d_1 e = true ↔ e.sameVersion = true ∧ check_3dd6d638f74d_1.goals ≠ [] ∧
      (∀ g ∈ check_3dd6d638f74d_1.goals, e.supported g = true) ∧
      (∀ s, check_3dd6d638f74d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3dd6d638f74d_1.background = some s → e.identified s = true) :=
  linked_iff check_3dd6d638f74d_1 e
set_option maxRecDepth 4096 in
example : tests check_3dd6d638f74d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第一条（节选）　为了尊重本省各级人民代表大会代表（以下简称代表）主体地位，密切代表同人民群众的联系，健全代表联络机制，发挥代表作用，保证代表依法行使代表的职权，履行代表的义务，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》以及相关法律，结合本省实际，制定本实施办法。
制定目的与依据及本地背景核对
-/
def check_7c3410b654ad_1 : Rule :=
  ⟨["尊重本省各级人民代表大会代表（以下简称代表）主体地位", "密切代表同人民群众的联系", "健全代表联络机制", "发挥代表作用", "保证代表依法行使代表的职权", "履行代表的义务"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》以及相关法律", some "结合本省实际"⟩
theorem rule_7c3410b654ad_1 (e : Review) :
    linked check_7c3410b654ad_1 e = true ↔ e.sameVersion = true ∧ check_7c3410b654ad_1.goals ≠ [] ∧
      (∀ g ∈ check_7c3410b654ad_1.goals, e.supported g = true) ∧
      (∀ s, check_7c3410b654ad_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7c3410b654ad_1.background = some s → e.identified s = true) :=
  linked_iff check_7c3410b654ad_1 e
set_option maxRecDepth 4096 in
example : tests check_7c3410b654ad_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第一条（节选）　为了实施《中华人民共和国农业技术推广法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_fee73ff7866d_1 : Rule :=
  ⟨["实施《中华人民共和国农业技术推广法》"], none, some "结合本省实际"⟩
theorem rule_fee73ff7866d_1 (e : Review) :
    linked check_fee73ff7866d_1 e = true ↔ e.sameVersion = true ∧ check_fee73ff7866d_1.goals ≠ [] ∧
      (∀ g ∈ check_fee73ff7866d_1.goals, e.supported g = true) ∧
      (∀ s, check_fee73ff7866d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fee73ff7866d_1.background = some s → e.identified s = true) :=
  linked_iff check_fee73ff7866d_1 e
set_option maxRecDepth 4096 in
example : tests check_fee73ff7866d_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第一条（节选）　为实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_3b4db355cb08_1 : Rule :=
  ⟨["实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）"], none, some "结合本省实际"⟩
theorem rule_3b4db355cb08_1 (e : Review) :
    linked check_3b4db355cb08_1 e = true ↔ e.sameVersion = true ∧ check_3b4db355cb08_1.goals ≠ [] ∧
      (∀ g ∈ check_3b4db355cb08_1.goals, e.supported g = true) ∧
      (∀ s, check_3b4db355cb08_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3b4db355cb08_1.background = some s → e.identified s = true) :=
  linked_iff check_3b4db355cb08_1 e
set_option maxRecDepth 4096 in
example : tests check_3b4db355cb08_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第一条（节选）　为实施《中华人民共和国国家通用语言文字法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_9d43749ef6bb_1 : Rule :=
  ⟨["实施《中华人民共和国国家通用语言文字法》"], none, some "结合本省实际"⟩
theorem rule_9d43749ef6bb_1 (e : Review) :
    linked check_9d43749ef6bb_1 e = true ↔ e.sameVersion = true ∧ check_9d43749ef6bb_1.goals ≠ [] ∧
      (∀ g ∈ check_9d43749ef6bb_1.goals, e.supported g = true) ∧
      (∀ s, check_9d43749ef6bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9d43749ef6bb_1.background = some s → e.identified s = true) :=
  linked_iff check_9d43749ef6bb_1 e
set_option maxRecDepth 4096 in
example : tests check_9d43749ef6bb_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第一条（节选）　为实施《中华人民共和国土地管理法》（以下简称《土地管理法》），结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_d2a70db78af1_1 : Rule :=
  ⟨["实施《中华人民共和国土地管理法》（以下简称《土地管理法》）"], none, some "结合本省实际"⟩
theorem rule_d2a70db78af1_1 (e : Review) :
    linked check_d2a70db78af1_1 e = true ↔ e.sameVersion = true ∧ check_d2a70db78af1_1.goals ≠ [] ∧
      (∀ g ∈ check_d2a70db78af1_1.goals, e.supported g = true) ∧
      (∀ s, check_d2a70db78af1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d2a70db78af1_1.background = some s → e.identified s = true) :=
  linked_iff check_d2a70db78af1_1 e
set_option maxRecDepth 4096 in
example : tests check_d2a70db78af1_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第一条（节选）　为实施《中华人民共和国城市居民委员会组织法》，结合本省实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_01a905e14c02_1 : Rule :=
  ⟨["实施《中华人民共和国城市居民委员会组织法》"], none, some "结合本省实际情况"⟩
theorem rule_01a905e14c02_1 (e : Review) :
    linked check_01a905e14c02_1 e = true ↔ e.sameVersion = true ∧ check_01a905e14c02_1.goals ≠ [] ∧
      (∀ g ∈ check_01a905e14c02_1.goals, e.supported g = true) ∧
      (∀ s, check_01a905e14c02_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_01a905e14c02_1.background = some s → e.identified s = true) :=
  linked_iff check_01a905e14c02_1 e
set_option maxRecDepth 4096 in
example : tests check_01a905e14c02_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第一条（节选）　为了实施《中华人民共和国妇女权益保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_fac3b17b4d69_1 : Rule :=
  ⟨["实施《中华人民共和国妇女权益保障法》"], none, some "结合本省实际"⟩
theorem rule_fac3b17b4d69_1 (e : Review) :
    linked check_fac3b17b4d69_1 e = true ↔ e.sameVersion = true ∧ check_fac3b17b4d69_1.goals ≠ [] ∧
      (∀ g ∈ check_fac3b17b4d69_1.goals, e.supported g = true) ∧
      (∀ s, check_fac3b17b4d69_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fac3b17b4d69_1.background = some s → e.identified s = true) :=
  linked_iff check_fac3b17b4d69_1 e
set_option maxRecDepth 4096 in
example : tests check_fac3b17b4d69_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_d71271ee31c6_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], none, some "结合本省实际"⟩
theorem rule_d71271ee31c6_1 (e : Review) :
    linked check_d71271ee31c6_1 e = true ↔ e.sameVersion = true ∧ check_d71271ee31c6_1.goals ≠ [] ∧
      (∀ g ∈ check_d71271ee31c6_1.goals, e.supported g = true) ∧
      (∀ s, check_d71271ee31c6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d71271ee31c6_1.background = some s → e.identified s = true) :=
  linked_iff check_d71271ee31c6_1 e
set_option maxRecDepth 4096 in
example : tests check_d71271ee31c6_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第一条（节选）　为了保护、培育和合理利用森林资源，加快国土绿化，保持水土，涵养水源，防风固沙，调节气候，改善生态环境，促进经济、社会可持续发展，根据《中华人民共和国森林法》及有关法律、法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_06e6f8ea9e51_1 : Rule :=
  ⟨["保护、培育和合理利用森林资源", "加快国土绿化", "保持水土", "涵养水源", "防风固沙", "调节气候", "改善生态环境", "促进经济、社会可持续发展"], some "根据《中华人民共和国森林法》及有关法律、法规", some "结合本省实际"⟩
theorem rule_06e6f8ea9e51_1 (e : Review) :
    linked check_06e6f8ea9e51_1 e = true ↔ e.sameVersion = true ∧ check_06e6f8ea9e51_1.goals ≠ [] ∧
      (∀ g ∈ check_06e6f8ea9e51_1.goals, e.supported g = true) ∧
      (∀ s, check_06e6f8ea9e51_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06e6f8ea9e51_1.background = some s → e.identified s = true) :=
  linked_iff check_06e6f8ea9e51_1 e
set_option maxRecDepth 4096 in
example : tests check_06e6f8ea9e51_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第一条（节选）　为实施《中华人民共和国科学技术普及法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_af2c12cd3728_1 : Rule :=
  ⟨["实施《中华人民共和国科学技术普及法》"], none, some "结合本省实际"⟩
theorem rule_af2c12cd3728_1 (e : Review) :
    linked check_af2c12cd3728_1 e = true ↔ e.sameVersion = true ∧ check_af2c12cd3728_1.goals ≠ [] ∧
      (∀ g ∈ check_af2c12cd3728_1.goals, e.supported g = true) ∧
      (∀ s, check_af2c12cd3728_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_af2c12cd3728_1.background = some s → e.identified s = true) :=
  linked_iff check_af2c12cd3728_1 e
set_option maxRecDepth 4096 in
example : tests check_af2c12cd3728_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第一条（节选）　为了实施《中华人民共和国老年人权益保障法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_d192356ce639_1 : Rule :=
  ⟨["实施《中华人民共和国老年人权益保障法》"], none, some "结合本省实际"⟩
theorem rule_d192356ce639_1 (e : Review) :
    linked check_d192356ce639_1 e = true ↔ e.sameVersion = true ∧ check_d192356ce639_1.goals ≠ [] ∧
      (∀ g ∈ check_d192356ce639_1.goals, e.supported g = true) ∧
      (∀ s, check_d192356ce639_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d192356ce639_1.background = some s → e.identified s = true) :=
  linked_iff check_d192356ce639_1 e
set_option maxRecDepth 4096 in
example : tests check_d192356ce639_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第一条（节选）　为实施《中华人民共和国集会游行示威法》，结合本省的实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_0e4272cdcfeb_1 : Rule :=
  ⟨["实施《中华人民共和国集会游行示威法》"], none, some "结合本省的实际情况"⟩
theorem rule_0e4272cdcfeb_1 (e : Review) :
    linked check_0e4272cdcfeb_1 e = true ↔ e.sameVersion = true ∧ check_0e4272cdcfeb_1.goals ≠ [] ∧
      (∀ g ∈ check_0e4272cdcfeb_1.goals, e.supported g = true) ∧
      (∀ s, check_0e4272cdcfeb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0e4272cdcfeb_1.background = some s → e.identified s = true) :=
  linked_iff check_0e4272cdcfeb_1 e
set_option maxRecDepth 4096 in
example : tests check_0e4272cdcfeb_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山西省康养产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce
原文节选
第一条（节选）　为了规范和促进康养产业发展，满足人民群众多样化、高品质、全生命周期健康需求，提高人民群众生活品质，全方位推进高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d7c93ab30446_1 : Rule :=
  ⟨["规范和促进康养产业发展", "满足人民群众多样化、高品质、全生命周期健康需求", "提高人民群众生活品质", "全方位推进高质量发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d7c93ab30446_1 (e : Review) :
    linked check_d7c93ab30446_1 e = true ↔ e.sameVersion = true ∧ check_d7c93ab30446_1.goals ≠ [] ∧
      (∀ g ∈ check_d7c93ab30446_1.goals, e.supported g = true) ∧
      (∀ s, check_d7c93ab30446_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d7c93ab30446_1.background = some s → e.identified s = true) :=
  linked_iff check_d7c93ab30446_1 e
set_option maxRecDepth 4096 in
example : tests check_d7c93ab30446_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第一条（节选）　为保障律师依法执业，规范律师的执业行为，维护当事人的合法权益，维护法律的正确实施，根据《中华人民共和国律师法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_772230c88c82_1 : Rule :=
  ⟨["保障律师依法执业", "规范律师的执业行为", "维护当事人的合法权益", "维护法律的正确实施"], some "根据《中华人民共和国律师法》和有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_772230c88c82_1 (e : Review) :
    linked check_772230c88c82_1 e = true ↔ e.sameVersion = true ∧ check_772230c88c82_1.goals ≠ [] ∧
      (∀ g ∈ check_772230c88c82_1.goals, e.supported g = true) ∧
      (∀ s, check_772230c88c82_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_772230c88c82_1.background = some s → e.identified s = true) :=
  linked_iff check_772230c88c82_1 e
set_option maxRecDepth 4096 in
example : tests check_772230c88c82_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88
原文节选
第一条（节选）　为了促进数字经济发展，加快数字经济与实体经济深度融合，建设数字经济强省，全方位推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a5742c337488_1 : Rule :=
  ⟨["促进数字经济发展", "加快数字经济与实体经济深度融合", "建设数字经济强省", "全方位推动高质量发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_a5742c337488_1 (e : Review) :
    linked check_a5742c337488_1 e = true ↔ e.sameVersion = true ∧ check_a5742c337488_1.goals ≠ [] ∧
      (∀ g ∈ check_a5742c337488_1.goals, e.supported g = true) ∧
      (∀ s, check_a5742c337488_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a5742c337488_1.background = some s → e.identified s = true) :=
  linked_iff check_a5742c337488_1 e
set_option maxRecDepth 4096 in
example : tests check_a5742c337488_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第一条（节选）　为了加强对文物的保护，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b8ccdbd0218a_1 : Rule :=
  ⟨["加强对文物的保护"], some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_b8ccdbd0218a_1 (e : Review) :
    linked check_b8ccdbd0218a_1 e = true ↔ e.sameVersion = true ∧ check_b8ccdbd0218a_1.goals ≠ [] ∧
      (∀ g ∈ check_b8ccdbd0218a_1.goals, e.supported g = true) ∧
      (∀ s, check_b8ccdbd0218a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b8ccdbd0218a_1.background = some s → e.identified s = true) :=
  linked_iff check_b8ccdbd0218a_1 e
set_option maxRecDepth 4096 in
example : tests check_b8ccdbd0218a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cb49d8ffcad8_1 : Rule :=
  ⟨["保护未成年人身心健康", "保障未成年人合法权益", "促进未成年人德智体美劳全面发展", "培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人", "培养担当民族复兴大任的时代新人"], some "根据《中华人民共和国未成年人保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_cb49d8ffcad8_1 (e : Review) :
    linked check_cb49d8ffcad8_1 e = true ↔ e.sameVersion = true ∧ check_cb49d8ffcad8_1.goals ≠ [] ∧
      (∀ g ∈ check_cb49d8ffcad8_1.goals, e.supported g = true) ∧
      (∀ s, check_cb49d8ffcad8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cb49d8ffcad8_1.background = some s → e.identified s = true) :=
  linked_iff check_cb49d8ffcad8_1 e
set_option maxRecDepth 4096 in
example : tests check_cb49d8ffcad8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木品种选育、林木种子生产经营和管理行为，维护林木种子生产经营者、使用者的合法权益，提高林木种子质量，促进林业的发展，根据《中华人民共和国种子法》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a376b6d26471_1 : Rule :=
  ⟨["保护和合理利用林木种质资源", "规范林木品种选育、林木种子生产经营和管理行为", "维护林木种子生产经营者、使用者的合法权益", "提高林木种子质量", "促进林业的发展"], some "根据《中华人民共和国种子法》", some "结合本省实际"⟩
theorem rule_a376b6d26471_1 (e : Review) :
    linked check_a376b6d26471_1 e = true ↔ e.sameVersion = true ∧ check_a376b6d26471_1.goals ≠ [] ∧
      (∀ g ∈ check_a376b6d26471_1.goals, e.supported g = true) ∧
      (∀ s, check_a376b6d26471_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a376b6d26471_1.background = some s → e.identified s = true) :=
  linked_iff check_a376b6d26471_1 e
set_option maxRecDepth 4096 in
example : tests check_a376b6d26471_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第一条（节选）　为了加强档案管理，根据《中华人民共和国档案法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_41982529919a_1 : Rule :=
  ⟨["加强档案管理"], some "根据《中华人民共和国档案法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_41982529919a_1 (e : Review) :
    linked check_41982529919a_1 e = true ↔ e.sameVersion = true ∧ check_41982529919a_1.goals ≠ [] ∧
      (∀ g ∈ check_41982529919a_1.goals, e.supported g = true) ∧
      (∀ s, check_41982529919a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_41982529919a_1.background = some s → e.identified s = true) :=
  linked_iff check_41982529919a_1 e
set_option maxRecDepth 4096 in
example : tests check_41982529919a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132
原文节选
第一条（节选）　为维护残疾人的合法权益，发展残疾人事业，保障残疾人平等、充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_1f7b732711b3_1 : Rule :=
  ⟨["维护残疾人的合法权益", "发展残疾人事业", "保障残疾人平等、充分参与社会生活", "共享社会物质文化成果"], some "根据《中华人民共和国残疾人保障法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_1f7b732711b3_1 (e : Review) :
    linked check_1f7b732711b3_1 e = true ↔ e.sameVersion = true ∧ check_1f7b732711b3_1.goals ≠ [] ∧
      (∀ g ∈ check_1f7b732711b3_1.goals, e.supported g = true) ∧
      (∀ s, check_1f7b732711b3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f7b732711b3_1.background = some s → e.identified s = true) :=
  linked_iff check_1f7b732711b3_1 e
set_option maxRecDepth 4096 in
example : tests check_1f7b732711b3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第一条（节选）　为加强民用建筑节能管理，降低民用建筑能耗，提高能源利用效率，根据《中华人民共和国节约能源法》和《民用建筑节能条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fe8bf1208709_1 : Rule :=
  ⟨["加强民用建筑节能管理", "降低民用建筑能耗", "提高能源利用效率"], some "根据《中华人民共和国节约能源法》和《民用建筑节能条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_fe8bf1208709_1 (e : Review) :
    linked check_fe8bf1208709_1 e = true ↔ e.sameVersion = true ∧ check_fe8bf1208709_1.goals ≠ [] ∧
      (∀ g ∈ check_fe8bf1208709_1.goals, e.supported g = true) ∧
      (∀ s, check_fe8bf1208709_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fe8bf1208709_1.background = some s → e.identified s = true) :=
  linked_iff check_fe8bf1208709_1 e
set_option maxRecDepth 4096 in
example : tests check_fe8bf1208709_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第一条（节选）　为尊重回族等少数民族的清真饮食习惯，规范清真食品生产经营活动，促进清真食品行业发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_81b35950058a_1 : Rule :=
  ⟨["尊重回族等少数民族的清真饮食习惯", "规范清真食品生产经营活动", "促进清真食品行业发展"], some "根据有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_81b35950058a_1 (e : Review) :
    linked check_81b35950058a_1 e = true ↔ e.sameVersion = true ∧ check_81b35950058a_1.goals ≠ [] ∧
      (∀ g ∈ check_81b35950058a_1.goals, e.supported g = true) ∧
      (∀ s, check_81b35950058a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81b35950058a_1.background = some s → e.identified s = true) :=
  linked_iff check_81b35950058a_1 e
set_option maxRecDepth 4096 in
example : tests check_81b35950058a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省煤炭清洁高效利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a
原文节选
第一条（节选）　为了促进煤炭清洁高效利用，保障实现碳达峰、碳中和目标，全方位推动高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0606e41092f9_1 : Rule :=
  ⟨["促进煤炭清洁高效利用", "保障实现碳达峰、碳中和目标", "全方位推动高质量发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_0606e41092f9_1 (e : Review) :
    linked check_0606e41092f9_1 e = true ↔ e.sameVersion = true ∧ check_0606e41092f9_1.goals ≠ [] ∧
      (∀ g ∈ check_0606e41092f9_1.goals, e.supported g = true) ∧
      (∀ s, check_0606e41092f9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0606e41092f9_1.background = some s → e.identified s = true) :=
  linked_iff check_0606e41092f9_1 e
set_option maxRecDepth 4096 in
example : tests check_0606e41092f9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省经济林发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274
原文节选
第一条（节选）　为了促进全省经济林持续健康发展，增加农民收益，维护经营者合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9ec36233b1da_1 : Rule :=
  ⟨["促进全省经济林持续健康发展", "增加农民收益", "维护经营者合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_9ec36233b1da_1 (e : Review) :
    linked check_9ec36233b1da_1 e = true ↔ e.sameVersion = true ∧ check_9ec36233b1da_1.goals ≠ [] ∧
      (∀ g ∈ check_9ec36233b1da_1.goals, e.supported g = true) ∧
      (∀ s, check_9ec36233b1da_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9ec36233b1da_1.background = some s → e.identified s = true) :=
  linked_iff check_9ec36233b1da_1 e
set_option maxRecDepth 4096 in
example : tests check_9ec36233b1da_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第一条（节选）　为了规范行政执法行为，监督行政执法机关依法行使职权，保护公民、法人和其他组织的合法权益，推进依法行政，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_c7eb78371378_1 : Rule :=
  ⟨["规范行政执法行为", "监督行政执法机关依法行使职权", "保护公民、法人和其他组织的合法权益", "推进依法行政"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_c7eb78371378_1 (e : Review) :
    linked check_c7eb78371378_1 e = true ↔ e.sameVersion = true ∧ check_c7eb78371378_1.goals ≠ [] ∧
      (∀ g ∈ check_c7eb78371378_1.goals, e.supported g = true) ∧
      (∀ s, check_c7eb78371378_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c7eb78371378_1.background = some s → e.identified s = true) :=
  linked_iff check_c7eb78371378_1 e
set_option maxRecDepth 4096 in
example : tests check_c7eb78371378_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第一条（节选）　为了加强对预算的审查监督，规范预算行为，强化预算约束，增强监督实效，保障经济社会的健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b4b156ea0d40_1 : Rule :=
  ⟨["加强对预算的审查监督", "规范预算行为", "强化预算约束", "增强监督实效", "保障经济社会的健康发展"], some "根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_b4b156ea0d40_1 (e : Review) :
    linked check_b4b156ea0d40_1 e = true ↔ e.sameVersion = true ∧ check_b4b156ea0d40_1.goals ≠ [] ∧
      (∀ g ∈ check_b4b156ea0d40_1.goals, e.supported g = true) ∧
      (∀ s, check_b4b156ea0d40_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b4b156ea0d40_1.background = some s → e.identified s = true) :=
  linked_iff check_b4b156ea0d40_1 e
set_option maxRecDepth 4096 in
example : tests check_b4b156ea0d40_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
