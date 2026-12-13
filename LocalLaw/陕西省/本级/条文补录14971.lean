import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第一条（节选）　为了加强保健用品的监督管理，保障公民身体健康，规范和促进保健用品行业发展，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_96f5d98f296a_1 : Rule :=
  ⟨["加强保健用品的监督管理，保障公民身体健康，规范和促进保健用品行业发展"], none, some "根据本省实际"⟩
theorem rule_96f5d98f296a_1 (e : Review) :
    linked check_96f5d98f296a_1 e = true ↔ e.sameVersion = true ∧ check_96f5d98f296a_1.goals ≠ [] ∧
      (∀ g ∈ check_96f5d98f296a_1.goals, e.supported g = true) ∧
      (∀ s, check_96f5d98f296a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_96f5d98f296a_1.background = some s → e.identified s = true) :=
  linked_iff check_96f5d98f296a_1 e
set_option maxRecDepth 4096 in
example : tests check_96f5d98f296a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省医疗纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fd0c4b63b0a
原文节选
第一条（节选）　为了妥善处理医疗纠纷，保护医患双方合法权益，维护医疗秩序，保障医疗安全，促进社会和谐稳定，根据《中华人民共和国民法典》、《中华人民共和国人民调解法》、国务院《医疗纠纷预防和处理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_de60116f8dbe_1 : Rule :=
  ⟨["妥善处理医疗纠纷，保护医患双方合法权益，维护医疗秩序，保障医疗安全，促进社会和谐稳定"], some "根据《中华人民共和国民法典》、《中华人民共和国人民调解法》、国务院《医疗纠纷预防和处理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_de60116f8dbe_1 (e : Review) :
    linked check_de60116f8dbe_1 e = true ↔ e.sameVersion = true ∧ check_de60116f8dbe_1.goals ≠ [] ∧
      (∀ g ∈ check_de60116f8dbe_1.goals, e.supported g = true) ∧
      (∀ s, check_de60116f8dbe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_de60116f8dbe_1.background = some s → e.identified s = true) :=
  linked_iff check_de60116f8dbe_1 e
set_option maxRecDepth 4096 in
example : tests check_de60116f8dbe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第一条（节选）　为了规范和完善国有资产管理情况报告制度，加强人大国有资产监督职能，促进国有资产治理体系和治理能力现代化，根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，参照《全国人民代表大会常务委员会关于加强国有资产管理情况监督的决定》，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b507347d699a_1 : Rule :=
  ⟨["规范和完善国有资产管理情况报告制度，加强人大国有资产监督职能，促进国有资产治理体系和治理能力现代化"], some "根据《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，参照《全国人民代表大会常务委员会关于加强国有资产管理情况监督的决定》", some "结合本省实际"⟩
theorem rule_b507347d699a_1 (e : Review) :
    linked check_b507347d699a_1 e = true ↔ e.sameVersion = true ∧ check_b507347d699a_1.goals ≠ [] ∧
      (∀ g ∈ check_b507347d699a_1.goals, e.supported g = true) ∧
      (∀ s, check_b507347d699a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b507347d699a_1.background = some s → e.identified s = true) :=
  linked_iff check_b507347d699a_1 e
set_option maxRecDepth 4096 in
example : tests check_b507347d699a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文节选
第一条（节选）　为了有效防治地质灾害，避免和减轻地质灾害造成的损失，保护人民生命财产安全，促进生态文明建设，根据《中华人民共和国突发事件应对法》和国务院《地质灾害防治条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_370b732889c7_1 : Rule :=
  ⟨["有效防治地质灾害，避免和减轻地质灾害造成的损失，保护人民生命财产安全，促进生态文明建设"], some "根据《中华人民共和国突发事件应对法》和国务院《地质灾害防治条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_370b732889c7_1 (e : Review) :
    linked check_370b732889c7_1 e = true ↔ e.sameVersion = true ∧ check_370b732889c7_1.goals ≠ [] ∧
      (∀ g ∈ check_370b732889c7_1.goals, e.supported g = true) ∧
      (∀ s, check_370b732889c7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_370b732889c7_1.background = some s → e.identified s = true) :=
  linked_iff check_370b732889c7_1 e
set_option maxRecDepth 4096 in
example : tests check_370b732889c7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第一条（节选）　为了加强城市公共空间管理，保障社会公共利益，提升城市管理水平，改善人居环境，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_36bb073df22f_1 : Rule :=
  ⟨["加强城市公共空间管理，保障社会公共利益，提升城市管理水平，改善人居环境"], none, some "根据本省实际"⟩
theorem rule_36bb073df22f_1 (e : Review) :
    linked check_36bb073df22f_1 e = true ↔ e.sameVersion = true ∧ check_36bb073df22f_1.goals ≠ [] ∧
      (∀ g ∈ check_36bb073df22f_1.goals, e.supported g = true) ∧
      (∀ s, check_36bb073df22f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_36bb073df22f_1.background = some s → e.identified s = true) :=
  linked_iff check_36bb073df22f_1 e
set_option maxRecDepth 4096 in
example : tests check_36bb073df22f_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第一条（节选）　为了加强城市地下管线管理，保障地下管线的有序建设和安全运行，合理开发利用地下空间资源，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9243aba48f93_1 : Rule :=
  ⟨["加强城市地下管线管理，保障地下管线的有序建设和安全运行，合理开发利用地下空间资源"], none, some "根据本省实际"⟩
theorem rule_9243aba48f93_1 (e : Review) :
    linked check_9243aba48f93_1 e = true ↔ e.sameVersion = true ∧ check_9243aba48f93_1.goals ≠ [] ∧
      (∀ g ∈ check_9243aba48f93_1.goals, e.supported g = true) ∧
      (∀ s, check_9243aba48f93_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9243aba48f93_1.background = some s → e.identified s = true) :=
  linked_iff check_9243aba48f93_1 e
set_option maxRecDepth 4096 in
example : tests check_9243aba48f93_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第一条（节选）　为了推动全省城镇绿化事业发展，改善城镇生态环境和人居环境，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_71781dd3b785_1 : Rule :=
  ⟨["推动全省城镇绿化事业发展，改善城镇生态环境和人居环境"], none, some "根据本省实际"⟩
theorem rule_71781dd3b785_1 (e : Review) :
    linked check_71781dd3b785_1 e = true ↔ e.sameVersion = true ∧ check_71781dd3b785_1.goals ≠ [] ∧
      (∀ g ∈ check_71781dd3b785_1.goals, e.supported g = true) ∧
      (∀ s, check_71781dd3b785_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_71781dd3b785_1.background = some s → e.identified s = true) :=
  linked_iff check_71781dd3b785_1 e
set_option maxRecDepth 4096 in
example : tests check_71781dd3b785_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第一条（节选）　为了实施《中华人民共和国预防未成年人犯罪法》，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_77f92a76a749_1 : Rule :=
  ⟨["实施《中华人民共和国预防未成年人犯罪法》"], none, some "结合本省实际"⟩
theorem rule_77f92a76a749_1 (e : Review) :
    linked check_77f92a76a749_1 e = true ↔ e.sameVersion = true ∧ check_77f92a76a749_1.goals ≠ [] ∧
      (∀ g ∈ check_77f92a76a749_1.goals, e.supported g = true) ∧
      (∀ s, check_77f92a76a749_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77f92a76a749_1.background = some s → e.identified s = true) :=
  linked_iff check_77f92a76a749_1 e
set_option maxRecDepth 4096 in
example : tests check_77f92a76a749_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第一条（节选）　为了加强城乡建筑保护，传承优秀历史文化，节约社会资源，促进经济社会协调发展，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_08393770acca_1 : Rule :=
  ⟨["加强城乡建筑保护，传承优秀历史文化，节约社会资源，促进经济社会协调发展"], none, some "根据本省实际"⟩
theorem rule_08393770acca_1 (e : Review) :
    linked check_08393770acca_1 e = true ↔ e.sameVersion = true ∧ check_08393770acca_1.goals ≠ [] ∧
      (∀ g ∈ check_08393770acca_1.goals, e.supported g = true) ∧
      (∀ s, check_08393770acca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_08393770acca_1.background = some s → e.identified s = true) :=
  linked_iff check_08393770acca_1 e
set_option maxRecDepth 4096 in
example : tests check_08393770acca_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第一条（节选）　为了鼓励和规范志愿服务活动，维护和保障志愿者、志愿服务组织和志愿服务对象的合法权益，弘扬奉献、友爱、互助、进步的志愿服务精神，促进志愿服务事业健康发展，推进和谐社会建设，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_9a8640773da2_1 : Rule :=
  ⟨["鼓励和规范志愿服务活动，维护和保障志愿者、志愿服务组织和志愿服务对象的合法权益，弘扬奉献、友爱、互助、进步的志愿服务精神，促进志愿服务事业健康发展，推进和谐社会建设"], none, some "根据本省实际"⟩
theorem rule_9a8640773da2_1 (e : Review) :
    linked check_9a8640773da2_1 e = true ↔ e.sameVersion = true ∧ check_9a8640773da2_1.goals ≠ [] ∧
      (∀ g ∈ check_9a8640773da2_1.goals, e.supported g = true) ∧
      (∀ s, check_9a8640773da2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9a8640773da2_1.background = some s → e.identified s = true) :=
  linked_iff check_9a8640773da2_1 e
set_option maxRecDepth 4096 in
example : tests check_9a8640773da2_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，改善和保护生态环境，促进高质量发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_12e4d23439a2_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，改善和保护生态环境，促进高质量发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_12e4d23439a2_1 (e : Review) :
    linked check_12e4d23439a2_1 e = true ↔ e.sameVersion = true ∧ check_12e4d23439a2_1.goals ≠ [] ∧
      (∀ g ∈ check_12e4d23439a2_1.goals, e.supported g = true) ∧
      (∀ s, check_12e4d23439a2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_12e4d23439a2_1.background = some s → e.identified s = true) :=
  linked_iff check_12e4d23439a2_1 e
set_option maxRecDepth 4096 in
example : tests check_12e4d23439a2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展，根据《中华人民共和国水土保持法》及有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_882d21ad74e2_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态文明建设，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》及有关法律、行政法规", some "结合本省实际"⟩
theorem rule_882d21ad74e2_1 (e : Review) :
    linked check_882d21ad74e2_1 e = true ↔ e.sameVersion = true ∧ check_882d21ad74e2_1.goals ≠ [] ∧
      (∀ g ∈ check_882d21ad74e2_1.goals, e.supported g = true) ∧
      (∀ s, check_882d21ad74e2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_882d21ad74e2_1.background = some s → e.identified s = true) :=
  linked_iff check_882d21ad74e2_1 e
set_option maxRecDepth 4096 in
example : tests check_882d21ad74e2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第一条（节选）　为了治理货物运输车辆超限超载，保护人民群众生命财产安全，保障公路完好、安全和畅通，预防和减少交通事故，根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_11747e6df200_1 : Rule :=
  ⟨["治理货物运输车辆超限超载，保护人民群众生命财产安全，保障公路完好、安全和畅通，预防和减少交通事故"], some "根据《中华人民共和国公路法》、《中华人民共和国道路交通安全法》、《公路安全保护条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_11747e6df200_1 (e : Review) :
    linked check_11747e6df200_1 e = true ↔ e.sameVersion = true ∧ check_11747e6df200_1.goals ≠ [] ∧
      (∀ g ∈ check_11747e6df200_1.goals, e.supported g = true) ∧
      (∀ s, check_11747e6df200_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11747e6df200_1.background = some s → e.identified s = true) :=
  linked_iff check_11747e6df200_1 e
set_option maxRecDepth 4096 in
example : tests check_11747e6df200_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第一条（节选）　为了规范生态环境监测服务行为，加强生态环境监测服务机构的监督管理，保障生态环境监测数据真实性、准确性、完整性，推进生态文明建设，根据《中华人民共和国生态环境法典》、国务院《生态环境监测条例》等法律、行政法规，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_459b02bc5b9d_1 : Rule :=
  ⟨["规范生态环境监测服务行为，加强生态环境监测服务机构的监督管理，保障生态环境监测数据真实性、准确性、完整性，推进生态文明建设"], some "根据《中华人民共和国生态环境法典》、国务院《生态环境监测条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_459b02bc5b9d_1 (e : Review) :
    linked check_459b02bc5b9d_1 e = true ↔ e.sameVersion = true ∧ check_459b02bc5b9d_1.goals ≠ [] ∧
      (∀ g ∈ check_459b02bc5b9d_1.goals, e.supported g = true) ∧
      (∀ s, check_459b02bc5b9d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_459b02bc5b9d_1.background = some s → e.identified s = true) :=
  linked_iff check_459b02bc5b9d_1 e
set_option maxRecDepth 4096 in
example : tests check_459b02bc5b9d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第一条（节选）　为了加强社会治安综合治理，维护社会治安秩序和社会稳定，保障改革开放和社会主义现代化建设的顺利进行，根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》以及有关法律、法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ef23a25d815c_1 : Rule :=
  ⟨["加强社会治安综合治理，维护社会治安秩序和社会稳定，保障改革开放和社会主义现代化建设的顺利进行"], some "根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》以及有关法律、法规的规定", some "结合本省实际"⟩
theorem rule_ef23a25d815c_1 (e : Review) :
    linked check_ef23a25d815c_1 e = true ↔ e.sameVersion = true ∧ check_ef23a25d815c_1.goals ≠ [] ∧
      (∀ g ∈ check_ef23a25d815c_1.goals, e.supported g = true) ∧
      (∀ s, check_ef23a25d815c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ef23a25d815c_1.background = some s → e.identified s = true) :=
  linked_iff check_ef23a25d815c_1 e
set_option maxRecDepth 4096 in
example : tests check_ef23a25d815c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第一条（节选）　为了加强公安机关警务辅助人员的管理和监督，保障警务辅助人员依法履行职责，维护警务辅助人员合法权益，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e4fbd3fe73ca_1 : Rule :=
  ⟨["加强公安机关警务辅助人员的管理和监督，保障警务辅助人员依法履行职责，维护警务辅助人员合法权益"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e4fbd3fe73ca_1 (e : Review) :
    linked check_e4fbd3fe73ca_1 e = true ↔ e.sameVersion = true ∧ check_e4fbd3fe73ca_1.goals ≠ [] ∧
      (∀ g ∈ check_e4fbd3fe73ca_1.goals, e.supported g = true) ∧
      (∀ s, check_e4fbd3fe73ca_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e4fbd3fe73ca_1.background = some s → e.identified s = true) :=
  linked_iff check_e4fbd3fe73ca_1 e
set_option maxRecDepth 4096 in
example : tests check_e4fbd3fe73ca_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
