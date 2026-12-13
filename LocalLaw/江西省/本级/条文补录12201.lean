import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第一条（节选）　为保证省人民代表大会常务委员会主任会议依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，制定本规则。
制定目的与明列依据核对
-/
def check_cd2936a0c4cb_1 : Rule :=
  ⟨["保证省人民代表大会常务委员会主任会议依法履行职责"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定", none⟩
theorem rule_cd2936a0c4cb_1 (e : Review) :
    linked check_cd2936a0c4cb_1 e = true ↔ e.sameVersion = true ∧ check_cd2936a0c4cb_1.goals ≠ [] ∧
      (∀ g ∈ check_cd2936a0c4cb_1.goals, e.supported g = true) ∧
      (∀ s, check_cd2936a0c4cb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cd2936a0c4cb_1.background = some s → e.identified s = true) :=
  linked_iff check_cd2936a0c4cb_1 e
set_option maxRecDepth 4096 in
example : tests check_cd2936a0c4cb_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第一条（节选）　为加强保护性开采的特定矿种（以下简称保护性矿种）的管理，做到合理开采、综合利用、有效保护，维护矿业秩序，促进矿业经济可持续发展，根据《中华人民共和国矿产资源法》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8c0f1066c9fe_1 : Rule :=
  ⟨["加强保护性开采的特定矿种（以下简称保护性矿种）的管理", "做到合理开采、综合利用、有效保护", "维护矿业秩序", "促进矿业经济可持续发展"], some "根据《中华人民共和国矿产资源法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8c0f1066c9fe_1 (e : Review) :
    linked check_8c0f1066c9fe_1 e = true ↔ e.sameVersion = true ∧ check_8c0f1066c9fe_1.goals ≠ [] ∧
      (∀ g ∈ check_8c0f1066c9fe_1.goals, e.supported g = true) ∧
      (∀ s, check_8c0f1066c9fe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8c0f1066c9fe_1.background = some s → e.identified s = true) :=
  linked_iff check_8c0f1066c9fe_1 e
set_option maxRecDepth 4096 in
example : tests check_8c0f1066c9fe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第一条（节选）　为实施《中华人民共和国会计法》(以下简称《会计法》)，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_306f0468118d_1 : Rule :=
  ⟨["实施《中华人民共和国会计法》(以下简称《会计法》)"], none, some "结合本省实际"⟩
theorem rule_306f0468118d_1 (e : Review) :
    linked check_306f0468118d_1 e = true ↔ e.sameVersion = true ∧ check_306f0468118d_1.goals ≠ [] ∧
      (∀ g ∈ check_306f0468118d_1.goals, e.supported g = true) ∧
      (∀ s, check_306f0468118d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_306f0468118d_1.background = some s → e.identified s = true) :=
  linked_iff check_306f0468118d_1 e
set_option maxRecDepth 4096 in
example : tests check_306f0468118d_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第一条（节选）　为了保证本省各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》(以下简称代表法)和其他有关法律规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_edbfb52739d6_1 : Rule :=
  ⟨["保证本省各级人民代表大会代表依法行使代表的职权", "履行代表的义务", "发挥代表作用"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》(以下简称代表法)和其他有关法律规定", some "结合本省实际"⟩
theorem rule_edbfb52739d6_1 (e : Review) :
    linked check_edbfb52739d6_1 e = true ↔ e.sameVersion = true ∧ check_edbfb52739d6_1.goals ≠ [] ∧
      (∀ g ∈ check_edbfb52739d6_1.goals, e.supported g = true) ∧
      (∀ s, check_edbfb52739d6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_edbfb52739d6_1.background = some s → e.identified s = true) :=
  linked_iff check_edbfb52739d6_1 e
set_option maxRecDepth 4096 in
example : tests check_edbfb52739d6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，弘扬和践行社会主义核心价值观，促进社会进步，共享发展成果，根据《中华人民共和国慈善法》（以下简称《慈善法》）等有关法律、行政法规的规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_b7594f51f245_1 : Rule :=
  ⟨["发展慈善事业", "弘扬慈善文化", "规范慈善活动", "保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益", "弘扬和践行社会主义核心价值观", "促进社会进步", "共享发展成果"], some "根据《中华人民共和国慈善法》（以下简称《慈善法》）等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_b7594f51f245_1 (e : Review) :
    linked check_b7594f51f245_1 e = true ↔ e.sameVersion = true ∧ check_b7594f51f245_1.goals ≠ [] ∧
      (∀ g ∈ check_b7594f51f245_1.goals, e.supported g = true) ∧
      (∀ s, check_b7594f51f245_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b7594f51f245_1.background = some s → e.identified s = true) :=
  linked_iff check_b7594f51f245_1 e
set_option maxRecDepth 4096 in
example : tests check_b7594f51f245_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第一条（节选）　为了规范招标投标活动，保护国家利益、社会公共利益和招标投标当事人的合法权益，提高资金使用效益，保证项目质量，预防腐败行为，根据《中华人民共和国招标投标法》（以下简称招标投标法）、《中华人民共和国招标投标法实施条例》（以下简称招标投标法实施条例）等有关法律、行政法规的规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_db8c38cd5f79_1 : Rule :=
  ⟨["规范招标投标活动", "保护国家利益、社会公共利益和招标投标当事人的合法权益", "提高资金使用效益", "保证项目质量", "预防腐败行为"], some "根据《中华人民共和国招标投标法》（以下简称招标投标法）、《中华人民共和国招标投标法实施条例》（以下简称招标投标法实施条例）等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_db8c38cd5f79_1 (e : Review) :
    linked check_db8c38cd5f79_1 e = true ↔ e.sameVersion = true ∧ check_db8c38cd5f79_1.goals ≠ [] ∧
      (∀ g ∈ check_db8c38cd5f79_1.goals, e.supported g = true) ∧
      (∀ s, check_db8c38cd5f79_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db8c38cd5f79_1.background = some s → e.identified s = true) :=
  linked_iff check_db8c38cd5f79_1 e
set_option maxRecDepth 4096 in
example : tests check_db8c38cd5f79_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第一条（节选）　为了实施《中华人民共和国气象法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_f9cd050fb1b9_1 : Rule :=
  ⟨["实施《中华人民共和国气象法》"], none, some "结合本省实际"⟩
theorem rule_f9cd050fb1b9_1 (e : Review) :
    linked check_f9cd050fb1b9_1 e = true ↔ e.sameVersion = true ∧ check_f9cd050fb1b9_1.goals ≠ [] ∧
      (∀ g ∈ check_f9cd050fb1b9_1.goals, e.supported g = true) ∧
      (∀ s, check_f9cd050fb1b9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f9cd050fb1b9_1.background = some s → e.identified s = true) :=
  linked_iff check_f9cd050fb1b9_1 e
set_option maxRecDepth 4096 in
example : tests check_f9cd050fb1b9_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第一条（节选）　为了注重家庭、注重家教、注重家风，推进家庭教育发展，促进未成年人健康成长，增进家庭和睦、社会和谐，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》和相关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_54b4d3be4eb1_1 : Rule :=
  ⟨["注重家庭、注重家教、注重家风", "推进家庭教育发展", "促进未成年人健康成长", "增进家庭和睦、社会和谐"], some "根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》和相关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_54b4d3be4eb1_1 (e : Review) :
    linked check_54b4d3be4eb1_1 e = true ↔ e.sameVersion = true ∧ check_54b4d3be4eb1_1.goals ≠ [] ∧
      (∀ g ∈ check_54b4d3be4eb1_1.goals, e.supported g = true) ∧
      (∀ s, check_54b4d3be4eb1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_54b4d3be4eb1_1.background = some s → e.identified s = true) :=
  linked_iff check_54b4d3be4eb1_1 e
set_option maxRecDepth 4096 in
example : tests check_54b4d3be4eb1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》以及其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_83579ad42747_1 : Rule :=
  ⟨["保护未成年人身心健康", "保障未成年人合法权益", "促进未成年人德智体美劳全面发展", "培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人", "培养担当民族复兴大任的时代新人"], some "根据《中华人民共和国未成年人保护法》以及其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_83579ad42747_1 (e : Review) :
    linked check_83579ad42747_1 e = true ↔ e.sameVersion = true ∧ check_83579ad42747_1.goals ≠ [] ∧
      (∀ g ∈ check_83579ad42747_1.goals, e.supported g = true) ∧
      (∀ s, check_83579ad42747_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_83579ad42747_1.background = some s → e.identified s = true) :=
  linked_iff check_83579ad42747_1 e
set_option maxRecDepth 4096 in
example : tests check_83579ad42747_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第一条（节选）　为了使法制宣传教育工作规范化、制度化，增强公民的法制观念和法律意识，保障宪法和法律、法规的实施，根据宪法和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_cfff438c4e64_1 : Rule :=
  ⟨["使法制宣传教育工作规范化、制度化", "增强公民的法制观念和法律意识", "保障宪法和法律、法规的实施"], some "根据宪法和有关法律、法规", some "结合本省实际"⟩
theorem rule_cfff438c4e64_1 (e : Review) :
    linked check_cfff438c4e64_1 e = true ↔ e.sameVersion = true ∧ check_cfff438c4e64_1.goals ≠ [] ∧
      (∀ g ∈ check_cfff438c4e64_1.goals, e.supported g = true) ∧
      (∀ s, check_cfff438c4e64_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfff438c4e64_1.background = some s → e.identified s = true) :=
  linked_iff check_cfff438c4e64_1 e
set_option maxRecDepth 4096 in
example : tests check_cfff438c4e64_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第一条（节选）　为了加强渡口的安全管理和建设，维护渡运秩序，保障人民群众生命财产安全，根据《中华人民共和国内河交通安全管理条例》的有关规定，特制定本条例。
制定目的与明列依据核对
-/
def check_d7b5c707d80f_1 : Rule :=
  ⟨["加强渡口的安全管理和建设", "维护渡运秩序", "保障人民群众生命财产安全"], some "根据《中华人民共和国内河交通安全管理条例》的有关规定", none⟩
theorem rule_d7b5c707d80f_1 (e : Review) :
    linked check_d7b5c707d80f_1 e = true ↔ e.sameVersion = true ∧ check_d7b5c707d80f_1.goals ≠ [] ∧
      (∀ g ∈ check_d7b5c707d80f_1.goals, e.supported g = true) ∧
      (∀ s, check_d7b5c707d80f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d7b5c707d80f_1.background = some s → e.identified s = true) :=
  linked_iff check_d7b5c707d80f_1 e
set_option maxRecDepth 4096 in
example : tests check_d7b5c707d80f_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第一条（节选）　为了加强和规范行政执法监督工作，促进严格规范公正文明执法，提升依法行政水平，强化法治政府建设，保障公民、法人和其他组织合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和国务院《行政执法监督条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a6f93a69e05a_1 : Rule :=
  ⟨["加强和规范行政执法监督工作", "促进严格规范公正文明执法", "提升依法行政水平", "强化法治政府建设", "保障公民、法人和其他组织合法权益"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和国务院《行政执法监督条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_a6f93a69e05a_1 (e : Review) :
    linked check_a6f93a69e05a_1 e = true ↔ e.sameVersion = true ∧ check_a6f93a69e05a_1.goals ≠ [] ∧
      (∀ g ∈ check_a6f93a69e05a_1.goals, e.supported g = true) ∧
      (∀ s, check_a6f93a69e05a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a6f93a69e05a_1.background = some s → e.identified s = true) :=
  linked_iff check_a6f93a69e05a_1 e
set_option maxRecDepth 4096 in
example : tests check_a6f93a69e05a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第一条（节选）　为了规范企业职工一方与企业进行平等协商、签订集体合同的行为，维护双方的合法权益，促进企业发展，根据《中华人民共和国劳动法》《中华人民共和国工会法》以及其他有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a9f5c93d8fb4_1 : Rule :=
  ⟨["规范企业职工一方与企业进行平等协商、签订集体合同的行为", "维护双方的合法权益", "促进企业发展"], some "根据《中华人民共和国劳动法》《中华人民共和国工会法》以及其他有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_a9f5c93d8fb4_1 (e : Review) :
    linked check_a9f5c93d8fb4_1 e = true ↔ e.sameVersion = true ∧ check_a9f5c93d8fb4_1.goals ≠ [] ∧
      (∀ g ∈ check_a9f5c93d8fb4_1.goals, e.supported g = true) ∧
      (∀ s, check_a9f5c93d8fb4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a9f5c93d8fb4_1.background = some s → e.identified s = true) :=
  linked_iff check_a9f5c93d8fb4_1 e
set_option maxRecDepth 4096 in
example : tests check_a9f5c93d8fb4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第一条（节选）　为了加强预算审查监督，健全完善预算审查监督制度，规范预算行为，提高预算绩效，保障和促进经济社会健康发展，根据《中华人民共和国预算法》（以下简称预算法）《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3bed69c150c6_1 : Rule :=
  ⟨["加强预算审查监督", "健全完善预算审查监督制度", "规范预算行为", "提高预算绩效", "保障和促进经济社会健康发展"], some "根据《中华人民共和国预算法》（以下简称预算法）《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_3bed69c150c6_1 (e : Review) :
    linked check_3bed69c150c6_1 e = true ↔ e.sameVersion = true ∧ check_3bed69c150c6_1.goals ≠ [] ∧
      (∀ g ∈ check_3bed69c150c6_1.goals, e.supported g = true) ∧
      (∀ s, check_3bed69c150c6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3bed69c150c6_1.background = some s → e.identified s = true) :=
  linked_iff check_3bed69c150c6_1 e
set_option maxRecDepth 4096 in
example : tests check_3bed69c150c6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
