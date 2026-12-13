import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第一条（节选）　为了疏解北京非首都功能，建设市级行政中心，打造国际一流的和谐宜居之都示范区、新型城镇化示范区和京津冀区域协同发展示范区，推动北京城市副中心（以下简称城市副中心）高质量发展，根据有关法律、行政法规，结合实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a6bfe7439702_1 : Rule :=
  ⟨["疏解北京非首都功能", "建设市级行政中心", "打造国际一流的和谐宜居之都示范区、新型城镇化示范区和京津冀区域协同发展示范区", "推动北京城市副中心（以下简称城市副中心）高质量发展"], some "根据有关法律、行政法规", some "结合实际"⟩
theorem rule_a6bfe7439702_1 (e : Review) :
    linked check_a6bfe7439702_1 e = true ↔ e.sameVersion = true ∧ check_a6bfe7439702_1.goals ≠ [] ∧
      (∀ g ∈ check_a6bfe7439702_1.goals, e.supported g = true) ∧
      (∀ s, check_a6bfe7439702_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a6bfe7439702_1.background = some s → e.identified s = true) :=
  linked_iff check_a6bfe7439702_1 e
set_option maxRecDepth 4096 in
example : tests check_a6bfe7439702_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第一条（节选）　为了实施《中华人民共和国人口与计划生育法》，结合本市实际情况，制定本条例。
制定目的与本地前提核对
-/
def check_5640cfd8d364_1 : Rule :=
  ⟨["实施《中华人民共和国人口与计划生育法》"], none, some "结合本市实际情况"⟩
theorem rule_5640cfd8d364_1 (e : Review) :
    linked check_5640cfd8d364_1 e = true ↔ e.sameVersion = true ∧ check_5640cfd8d364_1.goals ≠ [] ∧
      (∀ g ∈ check_5640cfd8d364_1.goals, e.supported g = true) ∧
      (∀ s, check_5640cfd8d364_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5640cfd8d364_1.background = some s → e.identified s = true) :=
  linked_iff check_5640cfd8d364_1 e
set_option maxRecDepth 4096 in
example : tests check_5640cfd8d364_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文节选
第一条（节选）　为了规范北京市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员的活动，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他法律的有关规定，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_95b0e28bf0f0_1 : Rule :=
  ⟨["规范北京市人民代表大会常务委员会（以下简称市人大常委会）任免国家机关工作人员的活动"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他法律的有关规定", some "结合本市实际情况"⟩
theorem rule_95b0e28bf0f0_1 (e : Review) :
    linked check_95b0e28bf0f0_1 e = true ↔ e.sameVersion = true ∧ check_95b0e28bf0f0_1.goals ≠ [] ∧
      (∀ g ∈ check_95b0e28bf0f0_1.goals, e.supported g = true) ∧
      (∀ s, check_95b0e28bf0f0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_95b0e28bf0f0_1.background = some s → e.identified s = true) :=
  linked_iff check_95b0e28bf0f0_1 e
set_option maxRecDepth 4096 in
example : tests check_95b0e28bf0f0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第一条（节选）　为了保持国家机关同人民群众的密切联系，保护信访人的合法权益，规范信访工作和信访行为，保障信访活动依法有序进行，促进社会主义和谐社会建设，根据《中华人民共和国宪法》、《信访条例》和其他有关法律、行政法规，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_dc11849470fc_1 : Rule :=
  ⟨["保持国家机关同人民群众的密切联系", "保护信访人的合法权益", "规范信访工作和信访行为", "保障信访活动依法有序进行", "促进社会主义和谐社会建设"], some "根据《中华人民共和国宪法》、《信访条例》和其他有关法律、行政法规", some "结合本市实际情况"⟩
theorem rule_dc11849470fc_1 (e : Review) :
    linked check_dc11849470fc_1 e = true ↔ e.sameVersion = true ∧ check_dc11849470fc_1.goals ≠ [] ∧
      (∀ g ∈ check_dc11849470fc_1.goals, e.supported g = true) ∧
      (∀ s, check_dc11849470fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_dc11849470fc_1.background = some s → e.identified s = true) :=
  linked_iff check_dc11849470fc_1 e
set_option maxRecDepth 4096 in
example : tests check_dc11849470fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第一条（节选）　为了规范地方金融组织及其经营行为，加强地方金融监督管理，防范化解地方金融风险，维护金融消费者合法权益，促进金融服务经济高质量发展，服务国家金融管理中心建设，根据有关法律、行政法规和国家对地方金融工作职责的规定，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_29dd9e4fd8af_1 : Rule :=
  ⟨["规范地方金融组织及其经营行为", "加强地方金融监督管理", "防范化解地方金融风险", "维护金融消费者合法权益", "促进金融服务经济高质量发展", "服务国家金融管理中心建设"], some "根据有关法律、行政法规和国家对地方金融工作职责的规定", some "结合本市实际情况"⟩
theorem rule_29dd9e4fd8af_1 (e : Review) :
    linked check_29dd9e4fd8af_1 e = true ↔ e.sameVersion = true ∧ check_29dd9e4fd8af_1.goals ≠ [] ∧
      (∀ g ∈ check_29dd9e4fd8af_1.goals, e.supported g = true) ∧
      (∀ s, check_29dd9e4fd8af_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_29dd9e4fd8af_1.background = some s → e.identified s = true) :=
  linked_iff check_29dd9e4fd8af_1 e
set_option maxRecDepth 4096 in
example : tests check_29dd9e4fd8af_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第一条（节选）　为了规范本市城市基础设施特许经营活动，扩大融资渠道，保障社会公共利益和公共安全，保证公共产品和服务的质量，保护特许经营者的合法权益，根据有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_fa34ceb6e8d4_1 : Rule :=
  ⟨["规范本市城市基础设施特许经营活动", "扩大融资渠道", "保障社会公共利益和公共安全", "保证公共产品和服务的质量", "保护特许经营者的合法权益"], some "根据有关法律、法规", none⟩
theorem rule_fa34ceb6e8d4_1 (e : Review) :
    linked check_fa34ceb6e8d4_1 e = true ↔ e.sameVersion = true ∧ check_fa34ceb6e8d4_1.goals ≠ [] ∧
      (∀ g ∈ check_fa34ceb6e8d4_1.goals, e.supported g = true) ∧
      (∀ s, check_fa34ceb6e8d4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fa34ceb6e8d4_1.background = some s → e.identified s = true) :=
  linked_iff check_fa34ceb6e8d4_1 e
set_option maxRecDepth 4096 in
example : tests check_fa34ceb6e8d4_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第一条（节选）　为了实施《中华人民共和国义务教育法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_92bcc0147d61_1 : Rule :=
  ⟨["实施《中华人民共和国义务教育法》"], none, some "结合本市实际情况"⟩
theorem rule_92bcc0147d61_1 (e : Review) :
    linked check_92bcc0147d61_1 e = true ↔ e.sameVersion = true ∧ check_92bcc0147d61_1.goals ≠ [] ∧
      (∀ g ∈ check_92bcc0147d61_1.goals, e.supported g = true) ∧
      (∀ s, check_92bcc0147d61_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_92bcc0147d61_1.background = some s → e.identified s = true) :=
  linked_iff check_92bcc0147d61_1 e
set_option maxRecDepth 4096 in
example : tests check_92bcc0147d61_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第一条（节选）　为了实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，保证本市各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_c2c574d595ee_1 : Rule :=
  ⟨["实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》", "保证本市各级人民代表大会代表依法行使代表的职权", "履行代表的义务", "发挥代表作用"], none, some "结合本市实际"⟩
theorem rule_c2c574d595ee_1 (e : Review) :
    linked check_c2c574d595ee_1 e = true ↔ e.sameVersion = true ∧ check_c2c574d595ee_1.goals ≠ [] ∧
      (∀ g ∈ check_c2c574d595ee_1.goals, e.supported g = true) ∧
      (∀ s, check_c2c574d595ee_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c2c574d595ee_1.background = some s → e.identified s = true) :=
  linked_iff check_c2c574d595ee_1 e
set_option maxRecDepth 4096 in
example : tests check_c2c574d595ee_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第一条（节选）　为了实施《中华人民共和国农业技术推广法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_d0c79d6bb059_1 : Rule :=
  ⟨["实施《中华人民共和国农业技术推广法》"], none, some "结合本市实际情况"⟩
theorem rule_d0c79d6bb059_1 (e : Review) :
    linked check_d0c79d6bb059_1 e = true ↔ e.sameVersion = true ∧ check_d0c79d6bb059_1.goals ≠ [] ∧
      (∀ g ∈ check_d0c79d6bb059_1.goals, e.supported g = true) ∧
      (∀ s, check_d0c79d6bb059_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d0c79d6bb059_1.background = some s → e.identified s = true) :=
  linked_iff check_d0c79d6bb059_1 e
set_option maxRecDepth 4096 in
example : tests check_d0c79d6bb059_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第一条（节选）　为了实施《中华人民共和国农民专业合作社法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_964a54902e2e_1 : Rule :=
  ⟨["实施《中华人民共和国农民专业合作社法》"], none, some "结合本市实际情况"⟩
theorem rule_964a54902e2e_1 (e : Review) :
    linked check_964a54902e2e_1 e = true ↔ e.sameVersion = true ∧ check_964a54902e2e_1.goals ≠ [] ∧
      (∀ g ∈ check_964a54902e2e_1.goals, e.supported g = true) ∧
      (∀ s, check_964a54902e2e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_964a54902e2e_1.background = some s → e.identified s = true) :=
  linked_iff check_964a54902e2e_1 e
set_option maxRecDepth 4096 in
example : tests check_964a54902e2e_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第一条（节选）　为了实施《中华人民共和国国家通用语言文字法》，结合本市实际情况，制定本规定。
制定目的与本地前提核对
-/
def check_99d9be40e227_1 : Rule :=
  ⟨["实施《中华人民共和国国家通用语言文字法》"], none, some "结合本市实际情况"⟩
theorem rule_99d9be40e227_1 (e : Review) :
    linked check_99d9be40e227_1 e = true ↔ e.sameVersion = true ∧ check_99d9be40e227_1.goals ≠ [] ∧
      (∀ g ∈ check_99d9be40e227_1.goals, e.supported g = true) ∧
      (∀ s, check_99d9be40e227_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_99d9be40e227_1.background = some s → e.identified s = true) :=
  linked_iff check_99d9be40e227_1 e
set_option maxRecDepth 4096 in
example : tests check_99d9be40e227_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第一条（节选）　为了实施《中华人民共和国城市居民委员会组织法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_d951e40849cc_1 : Rule :=
  ⟨["实施《中华人民共和国城市居民委员会组织法》"], none, some "结合本市实际"⟩
theorem rule_d951e40849cc_1 (e : Review) :
    linked check_d951e40849cc_1 e = true ↔ e.sameVersion = true ∧ check_d951e40849cc_1.goals ≠ [] ∧
      (∀ g ∈ check_d951e40849cc_1.goals, e.supported g = true) ∧
      (∀ s, check_d951e40849cc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d951e40849cc_1.background = some s → e.identified s = true) :=
  linked_iff check_d951e40849cc_1 e
set_option maxRecDepth 4096 in
example : tests check_d951e40849cc_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第一条（节选）　为了实施《中华人民共和国妇女权益保障法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_608c67bfe4b5_1 : Rule :=
  ⟨["实施《中华人民共和国妇女权益保障法》"], none, some "结合本市实际情况"⟩
theorem rule_608c67bfe4b5_1 (e : Review) :
    linked check_608c67bfe4b5_1 e = true ↔ e.sameVersion = true ∧ check_608c67bfe4b5_1.goals ≠ [] ∧
      (∀ g ∈ check_608c67bfe4b5_1.goals, e.supported g = true) ∧
      (∀ s, check_608c67bfe4b5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_608c67bfe4b5_1.background = some s → e.identified s = true) :=
  linked_iff check_608c67bfe4b5_1 e
set_option maxRecDepth 4096 in
example : tests check_608c67bfe4b5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第一条（节选）　为了实施《中华人民共和国工会法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_b6dee3f2f244_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》"], none, some "结合本市实际"⟩
theorem rule_b6dee3f2f244_1 (e : Review) :
    linked check_b6dee3f2f244_1 e = true ↔ e.sameVersion = true ∧ check_b6dee3f2f244_1.goals ≠ [] ∧
      (∀ g ∈ check_b6dee3f2f244_1.goals, e.supported g = true) ∧
      (∀ s, check_b6dee3f2f244_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b6dee3f2f244_1.background = some s → e.identified s = true) :=
  linked_iff check_b6dee3f2f244_1 e
set_option maxRecDepth 4096 in
example : tests check_b6dee3f2f244_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第一条（节选）　为了实施《中华人民共和国村民委员会组织法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_7a1c3c943ebe_1 : Rule :=
  ⟨["实施《中华人民共和国村民委员会组织法》"], none, some "结合本市实际"⟩
theorem rule_7a1c3c943ebe_1 (e : Review) :
    linked check_7a1c3c943ebe_1 e = true ↔ e.sameVersion = true ∧ check_7a1c3c943ebe_1.goals ≠ [] ∧
      (∀ g ∈ check_7a1c3c943ebe_1.goals, e.supported g = true) ∧
      (∀ s, check_7a1c3c943ebe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7a1c3c943ebe_1.background = some s → e.identified s = true) :=
  linked_iff check_7a1c3c943ebe_1 e
set_option maxRecDepth 4096 in
example : tests check_7a1c3c943ebe_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第一条（节选）　为了实施《中华人民共和国档案法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_0a6927abf77a_1 : Rule :=
  ⟨["实施《中华人民共和国档案法》"], none, some "结合本市实际情况"⟩
theorem rule_0a6927abf77a_1 (e : Review) :
    linked check_0a6927abf77a_1 e = true ↔ e.sameVersion = true ∧ check_0a6927abf77a_1.goals ≠ [] ∧
      (∀ g ∈ check_0a6927abf77a_1.goals, e.supported g = true) ∧
      (∀ s, check_0a6927abf77a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0a6927abf77a_1.background = some s → e.identified s = true) :=
  linked_iff check_0a6927abf77a_1 e
set_option maxRecDepth 4096 in
example : tests check_0a6927abf77a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第一条（节选）　为了实施《中华人民共和国残疾人保障法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_d4c0b22ca88a_1 : Rule :=
  ⟨["实施《中华人民共和国残疾人保障法》"], none, some "结合本市实际情况"⟩
theorem rule_d4c0b22ca88a_1 (e : Review) :
    linked check_d4c0b22ca88a_1 e = true ↔ e.sameVersion = true ∧ check_d4c0b22ca88a_1.goals ≠ [] ∧
      (∀ g ∈ check_d4c0b22ca88a_1.goals, e.supported g = true) ∧
      (∀ s, check_d4c0b22ca88a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4c0b22ca88a_1.background = some s → e.identified s = true) :=
  linked_iff check_d4c0b22ca88a_1 e
set_option maxRecDepth 4096 in
example : tests check_d4c0b22ca88a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第一条（节选）　为了实施《中华人民共和国母婴保健法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_2d953da17fac_1 : Rule :=
  ⟨["实施《中华人民共和国母婴保健法》"], none, some "结合本市实际情况"⟩
theorem rule_2d953da17fac_1 (e : Review) :
    linked check_2d953da17fac_1 e = true ↔ e.sameVersion = true ∧ check_2d953da17fac_1.goals ≠ [] ∧
      (∀ g ∈ check_2d953da17fac_1.goals, e.supported g = true) ∧
      (∀ s, check_2d953da17fac_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2d953da17fac_1.background = some s → e.identified s = true) :=
  linked_iff check_2d953da17fac_1 e
set_option maxRecDepth 4096 in
example : tests check_2d953da17fac_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第一条（节选）　为了实施《中华人民共和国气象法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_de0bb4aa3ade_1 : Rule :=
  ⟨["实施《中华人民共和国气象法》"], none, some "结合本市实际情况"⟩
theorem rule_de0bb4aa3ade_1 (e : Review) :
    linked check_de0bb4aa3ade_1 e = true ↔ e.sameVersion = true ∧ check_de0bb4aa3ade_1.goals ≠ [] ∧
      (∀ g ∈ check_de0bb4aa3ade_1.goals, e.supported g = true) ∧
      (∀ s, check_de0bb4aa3ade_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_de0bb4aa3ade_1.background = some s → e.identified s = true) :=
  linked_iff check_de0bb4aa3ade_1 e
set_option maxRecDepth 4096 in
example : tests check_de0bb4aa3ade_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第一条（节选）　为了实施《中华人民共和国水法》（以下简称《水法》），结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_2799126a165f_1 : Rule :=
  ⟨["实施《中华人民共和国水法》（以下简称《水法》）"], none, some "结合本市实际情况"⟩
theorem rule_2799126a165f_1 (e : Review) :
    linked check_2799126a165f_1 e = true ↔ e.sameVersion = true ∧ check_2799126a165f_1.goals ≠ [] ∧
      (∀ g ∈ check_2799126a165f_1.goals, e.supported g = true) ∧
      (∀ s, check_2799126a165f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2799126a165f_1.background = some s → e.identified s = true) :=
  linked_iff check_2799126a165f_1 e
set_option maxRecDepth 4096 in
example : tests check_2799126a165f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第一条（节选）　为了实施《中华人民共和国消费者权益保护法》（以下简称《消费者权益保护法》），结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_6a7f1ac0321c_1 : Rule :=
  ⟨["实施《中华人民共和国消费者权益保护法》（以下简称《消费者权益保护法》）"], none, some "结合本市实际情况"⟩
theorem rule_6a7f1ac0321c_1 (e : Review) :
    linked check_6a7f1ac0321c_1 e = true ↔ e.sameVersion = true ∧ check_6a7f1ac0321c_1.goals ≠ [] ∧
      (∀ g ∈ check_6a7f1ac0321c_1.goals, e.supported g = true) ∧
      (∀ s, check_6a7f1ac0321c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6a7f1ac0321c_1.background = some s → e.identified s = true) :=
  linked_iff check_6a7f1ac0321c_1 e
set_option maxRecDepth 4096 in
example : tests check_6a7f1ac0321c_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7
原文节选
第一条（节选）　为实施《中华人民共和国红十字会法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_660db7bdec4b_1 : Rule :=
  ⟨["实施《中华人民共和国红十字会法》"], none, some "结合本市实际"⟩
theorem rule_660db7bdec4b_1 (e : Review) :
    linked check_660db7bdec4b_1 e = true ↔ e.sameVersion = true ∧ check_660db7bdec4b_1.goals ≠ [] ∧
      (∀ g ∈ check_660db7bdec4b_1.goals, e.supported g = true) ∧
      (∀ s, check_660db7bdec4b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_660db7bdec4b_1.background = some s → e.identified s = true) :=
  linked_iff check_660db7bdec4b_1 e
set_option maxRecDepth 4096 in
example : tests check_660db7bdec4b_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第一条（节选）　为实施《中华人民共和国职业教育法》，结合本市实际，制定本办法。
制定目的与本地前提核对
-/
def check_27499f068498_1 : Rule :=
  ⟨["实施《中华人民共和国职业教育法》"], none, some "结合本市实际"⟩
theorem rule_27499f068498_1 (e : Review) :
    linked check_27499f068498_1 e = true ↔ e.sameVersion = true ∧ check_27499f068498_1.goals ≠ [] ∧
      (∀ g ∈ check_27499f068498_1.goals, e.supported g = true) ∧
      (∀ s, check_27499f068498_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_27499f068498_1.background = some s → e.identified s = true) :=
  linked_iff check_27499f068498_1 e
set_option maxRecDepth 4096 in
example : tests check_27499f068498_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第一条（节选）　为了实施《中华人民共和国节约能源法》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_5f0023bddd78_1 : Rule :=
  ⟨["实施《中华人民共和国节约能源法》"], none, some "结合本市实际情况"⟩
theorem rule_5f0023bddd78_1 (e : Review) :
    linked check_5f0023bddd78_1 e = true ↔ e.sameVersion = true ∧ check_5f0023bddd78_1.goals ≠ [] ∧
      (∀ g ∈ check_5f0023bddd78_1.goals, e.supported g = true) ∧
      (∀ s, check_5f0023bddd78_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f0023bddd78_1.background = some s → e.identified s = true) :=
  linked_iff check_5f0023bddd78_1 e
set_option maxRecDepth 4096 in
example : tests check_5f0023bddd78_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第一条（节选）　为了实施《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》，结合本市实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_b63be49b9f98_1 : Rule :=
  ⟨["实施《中华人民共和国道路交通安全法》和《中华人民共和国道路交通安全法实施条例》"], none, some "结合本市实际情况"⟩
theorem rule_b63be49b9f98_1 (e : Review) :
    linked check_b63be49b9f98_1 e = true ↔ e.sameVersion = true ∧ check_b63be49b9f98_1.goals ≠ [] ∧
      (∀ g ∈ check_b63be49b9f98_1.goals, e.supported g = true) ∧
      (∀ s, check_b63be49b9f98_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b63be49b9f98_1.background = some s → e.identified s = true) :=
  linked_iff check_b63be49b9f98_1 e
set_option maxRecDepth 4096 in
example : tests check_b63be49b9f98_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提高公民思想觉悟、道德水准和文明素养，促进社会文明进步，根据宪法和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f169fc7964b5_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", "引导和促进文明行为", "提高公民思想觉悟、道德水准和文明素养", "促进社会文明进步"], some "根据宪法和有关法律、法规", some "结合本市实际"⟩
theorem rule_f169fc7964b5_1 (e : Review) :
    linked check_f169fc7964b5_1 e = true ↔ e.sameVersion = true ∧ check_f169fc7964b5_1.goals ≠ [] ∧
      (∀ g ∈ check_f169fc7964b5_1.goals, e.supported g = true) ∧
      (∀ s, check_f169fc7964b5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f169fc7964b5_1.background = some s → e.identified s = true) :=
  linked_iff check_f169fc7964b5_1 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第一条（节选）　为加强河湖保护和管理，保持河湖水域面积，改善水生态和水环境，保障河湖防洪、供水功能，维护河湖健康，促进经济社会全面、协调、可持续发展，根据有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_67ba9cb96090_1 : Rule :=
  ⟨["加强河湖保护和管理", "保持河湖水域面积", "改善水生态和水环境", "保障河湖防洪、供水功能", "维护河湖健康", "促进经济社会全面、协调、可持续发展"], some "根据有关法律、法规", none⟩
theorem rule_67ba9cb96090_1 (e : Review) :
    linked check_67ba9cb96090_1 e = true ↔ e.sameVersion = true ∧ check_67ba9cb96090_1.goals ≠ [] ∧
      (∀ g ∈ check_67ba9cb96090_1.goals, e.supported g = true) ∧
      (∀ s, check_67ba9cb96090_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67ba9cb96090_1.background = some s → e.identified s = true) :=
  linked_iff check_67ba9cb96090_1 e
set_option maxRecDepth 4096 in
example : tests check_67ba9cb96090_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第一条（节选）　为了保障经济困难或者符合法定条件的公民获得必要的法律服务，规范法律援助行为，促进法律援助事业发展，根据国务院《法律援助条例》和有关法律、行政法规，结合本市实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6e07009da71d_1 : Rule :=
  ⟨["保障经济困难或者符合法定条件的公民获得必要的法律服务", "规范法律援助行为", "促进法律援助事业发展"], some "根据国务院《法律援助条例》和有关法律、行政法规", some "结合本市实际情况"⟩
theorem rule_6e07009da71d_1 (e : Review) :
    linked check_6e07009da71d_1 e = true ↔ e.sameVersion = true ∧ check_6e07009da71d_1.goals ≠ [] ∧
      (∀ g ∈ check_6e07009da71d_1.goals, e.supported g = true) ∧
      (∀ s, check_6e07009da71d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6e07009da71d_1.background = some s → e.identified s = true) :=
  linked_iff check_6e07009da71d_1 e
set_option maxRecDepth 4096 in
example : tests check_6e07009da71d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
