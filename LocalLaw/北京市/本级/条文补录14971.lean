import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第一条（节选）　为了促进和保障中关村国家自主创新示范区建设，制定本条例。
首条整组目的和明示背景核对
-/
def check_735b9808b856_1 : Rule :=
  ⟨["促进和保障中关村国家自主创新示范区建设"], none, none⟩
theorem rule_735b9808b856_1 (e : Review) :
    linked check_735b9808b856_1 e = true ↔ e.sameVersion = true ∧ check_735b9808b856_1.goals ≠ [] ∧
      (∀ g ∈ check_735b9808b856_1.goals, e.supported g = true) ∧
      (∀ s, check_735b9808b856_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_735b9808b856_1.background = some s → e.identified s = true) :=
  linked_iff check_735b9808b856_1 e
set_option maxRecDepth 4096 in
example : tests check_735b9808b856_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第一条（节选）　为了加强本市医院安全管理，维护医院安全秩序，惩治涉医违法犯罪行为，保护医务人员安全和社会公众利益，依据有关法律法规，结合本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_407049c81aa3_1 : Rule :=
  ⟨["加强本市医院安全管理，维护医院安全秩序，惩治涉医违法犯罪行为，保护医务人员安全和社会公众利益"], some "依据有关法律法规", some "结合本市实际"⟩
theorem rule_407049c81aa3_1 (e : Review) :
    linked check_407049c81aa3_1 e = true ↔ e.sameVersion = true ∧ check_407049c81aa3_1.goals ≠ [] ∧
      (∀ g ∈ check_407049c81aa3_1.goals, e.supported g = true) ∧
      (∀ s, check_407049c81aa3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_407049c81aa3_1.background = some s → e.identified s = true) :=
  linked_iff check_407049c81aa3_1 e
set_option maxRecDepth 4096 in
example : tests check_407049c81aa3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第一条（节选）　为了加强危险废物管理，防治危险废物污染环境，保障公众健康，维护生态安全，推进生态文明建设，根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》《医疗废物管理条例》等法律法规的规定，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_e7a45bffd17e_1 : Rule :=
  ⟨["加强危险废物管理，防治危险废物污染环境，保障公众健康，维护生态安全，推进生态文明建设"], some "根据《中华人民共和国环境保护法》《中华人民共和国固体废物污染环境防治法》《医疗废物管理条例》等法律法规的规定", some "结合本市实际情况"⟩
theorem rule_e7a45bffd17e_1 (e : Review) :
    linked check_e7a45bffd17e_1 e = true ↔ e.sameVersion = true ∧ check_e7a45bffd17e_1.goals ≠ [] ∧
      (∀ g ∈ check_e7a45bffd17e_1.goals, e.supported g = true) ∧
      (∀ s, check_e7a45bffd17e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e7a45bffd17e_1.background = some s → e.identified s = true) :=
  linked_iff check_e7a45bffd17e_1 e
set_option maxRecDepth 4096 in
example : tests check_e7a45bffd17e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第一条（节选）　为了加强古树名木的保护管理，维护古都风貌，根据本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_f821c3e47422_1 : Rule :=
  ⟨["加强古树名木的保护管理，维护古都风貌"], none, some "根据本市实际情况"⟩
theorem rule_f821c3e47422_1 (e : Review) :
    linked check_f821c3e47422_1 e = true ↔ e.sameVersion = true ∧ check_f821c3e47422_1.goals ≠ [] ∧
      (∀ g ∈ check_f821c3e47422_1.goals, e.supported g = true) ∧
      (∀ s, check_f821c3e47422_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f821c3e47422_1.background = some s → e.identified s = true) :=
  linked_iff check_f821c3e47422_1 e
set_option maxRecDepth 4096 in
example : tests check_f821c3e47422_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第一条（节选）　为了规范本市各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，维护宪法、法律权威，根据宪法和《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律，以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7b82e8237dfb_1 : Rule :=
  ⟨["规范本市各级人民代表大会常务委员会规范性文件备案审查工作，加强对规范性文件的监督，维护宪法、法律权威"], some "根据宪法和《中华人民共和国立法法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律，以及《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》", some "结合本市实际"⟩
theorem rule_7b82e8237dfb_1 (e : Review) :
    linked check_7b82e8237dfb_1 e = true ↔ e.sameVersion = true ∧ check_7b82e8237dfb_1.goals ≠ [] ∧
      (∀ g ∈ check_7b82e8237dfb_1.goals, e.supported g = true) ∧
      (∀ s, check_7b82e8237dfb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7b82e8237dfb_1.background = some s → e.identified s = true) :=
  linked_iff check_7b82e8237dfb_1 e
set_option maxRecDepth 4096 in
example : tests check_7b82e8237dfb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第一条（节选）　为了保障图书馆事业的发展，满足人民群众对科学文化知识的需求，促进社会主义物质文明和精神文明建设，根据本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_f4d13b260f20_1 : Rule :=
  ⟨["保障图书馆事业的发展，满足人民群众对科学文化知识的需求，促进社会主义物质文明和精神文明建设"], none, some "根据本市实际情况"⟩
theorem rule_f4d13b260f20_1 (e : Review) :
    linked check_f4d13b260f20_1 e = true ↔ e.sameVersion = true ∧ check_f4d13b260f20_1.goals ≠ [] ∧
      (∀ g ∈ check_f4d13b260f20_1.goals, e.supported g = true) ∧
      (∀ s, check_f4d13b260f20_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f4d13b260f20_1.background = some s → e.identified s = true) :=
  linked_iff check_f4d13b260f20_1 e
set_option maxRecDepth 4096 in
example : tests check_f4d13b260f20_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第一条（节选）　为了实施《中华人民共和国突发事件应对法》，根据本市实际情况，制定本办法。
首条整组目的和明示背景核对
-/
def check_c747a087ce4a_1 : Rule :=
  ⟨["实施《中华人民共和国突发事件应对法》"], none, some "根据本市实际情况"⟩
theorem rule_c747a087ce4a_1 (e : Review) :
    linked check_c747a087ce4a_1 e = true ↔ e.sameVersion = true ∧ check_c747a087ce4a_1.goals ≠ [] ∧
      (∀ g ∈ check_c747a087ce4a_1.goals, e.supported g = true) ∧
      (∀ s, check_c747a087ce4a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c747a087ce4a_1.background = some s → e.identified s = true) :=
  linked_iff check_c747a087ce4a_1 e
set_option maxRecDepth 4096 in
example : tests check_c747a087ce4a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第一条（节选）　为了保障客运安全和乘客合法权益，规范本市客运市场秩序，打击非法客运行为，根据国家和本市相关法律法规，结合本市实际情况，制定本规定。
首条整组目的和明示背景核对
-/
def check_55e51e2ce587_1 : Rule :=
  ⟨["保障客运安全和乘客合法权益，规范本市客运市场秩序，打击非法客运行为"], some "根据国家和本市相关法律法规", some "结合本市实际情况"⟩
theorem rule_55e51e2ce587_1 (e : Review) :
    linked check_55e51e2ce587_1 e = true ↔ e.sameVersion = true ∧ check_55e51e2ce587_1.goals ≠ [] ∧
      (∀ g ∈ check_55e51e2ce587_1.goals, e.supported g = true) ∧
      (∀ s, check_55e51e2ce587_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_55e51e2ce587_1.background = some s → e.identified s = true) :=
  linked_iff check_55e51e2ce587_1 e
set_option maxRecDepth 4096 in
example : tests check_55e51e2ce587_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第一条（节选）　为了加强气象灾害防御，避免和减轻气象灾害造成的损失，维护城市正常运行，保障人民生命财产安全，根据《中华人民共和国气象法》《中华人民共和国突发事件应对法》《气象灾害防御条例》等法律、行政法规，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_3672cad15814_1 : Rule :=
  ⟨["加强气象灾害防御，避免和减轻气象灾害造成的损失，维护城市正常运行，保障人民生命财产安全"], some "根据《中华人民共和国气象法》《中华人民共和国突发事件应对法》《气象灾害防御条例》等法律、行政法规", some "结合本市实际情况"⟩
theorem rule_3672cad15814_1 (e : Review) :
    linked check_3672cad15814_1 e = true ↔ e.sameVersion = true ∧ check_3672cad15814_1.goals ≠ [] ∧
      (∀ g ∈ check_3672cad15814_1.goals, e.supported g = true) ∧
      (∀ s, check_3672cad15814_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3672cad15814_1.background = some s → e.identified s = true) :=
  linked_iff check_3672cad15814_1 e
set_option maxRecDepth 4096 in
example : tests check_3672cad15814_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第一条（节选）　为加强矿产资源的勘查、开发利用和保护工作，规范矿产资源管理，促进矿业可持续发展，根据本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_d3a0e77d33e0_1 : Rule :=
  ⟨["加强矿产资源的勘查、开发利用和保护工作，规范矿产资源管理，促进矿业可持续发展"], none, some "根据本市实际情况"⟩
theorem rule_d3a0e77d33e0_1 (e : Review) :
    linked check_d3a0e77d33e0_1 e = true ↔ e.sameVersion = true ∧ check_d3a0e77d33e0_1.goals ≠ [] ∧
      (∀ g ∈ check_d3a0e77d33e0_1.goals, e.supported g = true) ∧
      (∀ s, check_d3a0e77d33e0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d3a0e77d33e0_1.background = some s → e.identified s = true) :=
  linked_iff check_d3a0e77d33e0_1 e
set_option maxRecDepth 4096 in
example : tests check_d3a0e77d33e0_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第一条（节选）　为实施科教兴国和可持续发展战略，加强科学技术普及工作，提高公众的科学文化素质，根据本市的实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_d02355c26278_1 : Rule :=
  ⟨["实施科教兴国和可持续发展战略，加强科学技术普及工作，提高公众的科学文化素质"], none, some "根据本市的实际情况"⟩
theorem rule_d02355c26278_1 (e : Review) :
    linked check_d02355c26278_1 e = true ↔ e.sameVersion = true ∧ check_d02355c26278_1.goals ≠ [] ∧
      (∀ g ∈ check_d02355c26278_1.goals, e.supported g = true) ∧
      (∀ s, check_d02355c26278_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d02355c26278_1.background = some s → e.identified s = true) :=
  linked_iff check_d02355c26278_1 e
set_option maxRecDepth 4096 in
example : tests check_d02355c26278_1 =
    [true, false, false, false, false, true, false, false] := by rfl

end LocalLaw.Supplement
