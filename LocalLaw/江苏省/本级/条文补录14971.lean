import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一条（节选）　为了规范不动产登记行为，保护权利人合法权益，方便申请登记，根据《中华人民共和国民法典》、国务院《不动产登记暂行条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4b6702646b86_1 : Rule :=
  ⟨["规范不动产登记行为，保护权利人合法权益，方便申请登记"], some "根据《中华人民共和国民法典》、国务院《不动产登记暂行条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_4b6702646b86_1 (e : Review) :
    linked check_4b6702646b86_1 e = true ↔ e.sameVersion = true ∧ check_4b6702646b86_1.goals ≠ [] ∧
      (∀ g ∈ check_4b6702646b86_1.goals, e.supported g = true) ∧
      (∀ s, check_4b6702646b86_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4b6702646b86_1.background = some s → e.identified s = true) :=
  linked_iff check_4b6702646b86_1 e
set_option maxRecDepth 4096 in
example : tests check_4b6702646b86_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会议事程序，保障和规范其行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，总结省人民代表大会常务委员会工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_4ed353778875_1 : Rule :=
  ⟨["健全省人民代表大会常务委员会议事程序，保障和规范其行使职权"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，总结省人民代表大会常务委员会工作的实践经验", none⟩
theorem rule_4ed353778875_1 (e : Review) :
    linked check_4ed353778875_1 e = true ↔ e.sameVersion = true ∧ check_4ed353778875_1.goals ≠ [] ∧
      (∀ g ∈ check_4ed353778875_1.goals, e.supported g = true) ∧
      (∀ s, check_4ed353778875_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4ed353778875_1.background = some s → e.identified s = true) :=
  linked_iff check_4ed353778875_1 e
set_option maxRecDepth 4096 in
example : tests check_4ed353778875_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第一条（节选）　为了维护公共交通治安秩序，保障公共安全，保护乘客、公共交通经营者及其从业人员合法权益，根据《中华人民共和国治安管理处罚法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fc8eb89f6135_1 : Rule :=
  ⟨["维护公共交通治安秩序，保障公共安全，保护乘客、公共交通经营者及其从业人员合法权益"], some "根据《中华人民共和国治安管理处罚法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_fc8eb89f6135_1 (e : Review) :
    linked check_fc8eb89f6135_1 e = true ↔ e.sameVersion = true ∧ check_fc8eb89f6135_1.goals ≠ [] ∧
      (∀ g ∈ check_fc8eb89f6135_1.goals, e.supported g = true) ∧
      (∀ s, check_fc8eb89f6135_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc8eb89f6135_1.background = some s → e.identified s = true) :=
  linked_iff check_fc8eb89f6135_1 e
set_option maxRecDepth 4096 in
example : tests check_fc8eb89f6135_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第一条（节选）　为了维护公共场所治安秩序，保障公共安全和公民合法权益，促进经济与社会发展，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7932f6c1a851_1 : Rule :=
  ⟨["维护公共场所治安秩序，保障公共安全和公民合法权益，促进经济与社会发展"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7932f6c1a851_1 (e : Review) :
    linked check_7932f6c1a851_1 e = true ↔ e.sameVersion = true ∧ check_7932f6c1a851_1.goals ≠ [] ∧
      (∀ g ∈ check_7932f6c1a851_1.goals, e.supported g = true) ∧
      (∀ s, check_7932f6c1a851_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7932f6c1a851_1.background = some s → e.identified s = true) :=
  linked_iff check_7932f6c1a851_1 e
set_option maxRecDepth 4096 in
example : tests check_7932f6c1a851_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第一条（节选）　为了规范医疗保障关系，健全多层次医疗保障体系，维护公民医疗保障合法权益，增进人民福祉，推进医疗保障事业高质量发展，推动健康江苏建设，根据《中华人民共和国社会保险法》和国务院《医疗保障基金使用监督管理条例》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_270edf5e71bd_1 : Rule :=
  ⟨["规范医疗保障关系，健全多层次医疗保障体系，维护公民医疗保障合法权益，增进人民福祉，推进医疗保障事业高质量发展，推动健康江苏建设"], some "根据《中华人民共和国社会保险法》和国务院《医疗保障基金使用监督管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_270edf5e71bd_1 (e : Review) :
    linked check_270edf5e71bd_1 e = true ↔ e.sameVersion = true ∧ check_270edf5e71bd_1.goals ≠ [] ∧
      (∀ g ∈ check_270edf5e71bd_1.goals, e.supported g = true) ∧
      (∀ s, check_270edf5e71bd_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_270edf5e71bd_1.background = some s → e.identified s = true) :=
  linked_iff check_270edf5e71bd_1 e
set_option maxRecDepth 4096 in
example : tests check_270edf5e71bd_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第一条（节选）　为了有效预防与规范处理医疗纠纷，保护患者、医务人员和医疗机构的合法权益，维护正常医疗秩序，构建和谐医患关系，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_140d761491b5_1 : Rule :=
  ⟨["有效预防与规范处理医疗纠纷，保护患者、医务人员和医疗机构的合法权益，维护正常医疗秩序，构建和谐医患关系"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_140d761491b5_1 (e : Review) :
    linked check_140d761491b5_1 e = true ↔ e.sameVersion = true ∧ check_140d761491b5_1.goals ≠ [] ∧
      (∀ g ∈ check_140d761491b5_1.goals, e.supported g = true) ∧
      (∀ s, check_140d761491b5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_140d761491b5_1.background = some s → e.identified s = true) :=
  linked_iff check_140d761491b5_1 e
set_option maxRecDepth 4096 in
example : tests check_140d761491b5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第一条（节选）　为了健全完善基层卫生服务体系，推进基层卫生事业高质量发展，保障公民公平享有基本医疗卫生服务，推动健康江苏建设，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_cbe0ac9e59a3_1 : Rule :=
  ⟨["健全完善基层卫生服务体系，推进基层卫生事业高质量发展，保障公民公平享有基本医疗卫生服务，推动健康江苏建设"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_cbe0ac9e59a3_1 (e : Review) :
    linked check_cbe0ac9e59a3_1 e = true ↔ e.sameVersion = true ∧ check_cbe0ac9e59a3_1.goals ≠ [] ∧
      (∀ g ∈ check_cbe0ac9e59a3_1.goals, e.supported g = true) ∧
      (∀ s, check_cbe0ac9e59a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cbe0ac9e59a3_1.background = some s → e.identified s = true) :=
  linked_iff check_cbe0ac9e59a3_1 e
set_option maxRecDepth 4096 in
example : tests check_cbe0ac9e59a3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国义务教育法》，根据本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_d8eb20f487d2_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国义务教育法》"], none, some "根据本省实际"⟩
theorem rule_d8eb20f487d2_1 (e : Review) :
    linked check_d8eb20f487d2_1 e = true ↔ e.sameVersion = true ∧ check_d8eb20f487d2_1.goals ≠ [] ∧
      (∀ g ∈ check_d8eb20f487d2_1.goals, e.supported g = true) ∧
      (∀ s, check_d8eb20f487d2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d8eb20f487d2_1.background = some s → e.identified s = true) :=
  linked_iff check_d8eb20f487d2_1 e
set_option maxRecDepth 4096 in
example : tests check_d8eb20f487d2_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第一条（节选）　为实施《中华人民共和国工会法》（以下简称《工会法》），根据本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_7c677d2a6b44_1 : Rule :=
  ⟨["实施《中华人民共和国工会法》（以下简称《工会法》）"], none, some "根据本省实际"⟩
theorem rule_7c677d2a6b44_1 (e : Review) :
    linked check_7c677d2a6b44_1 e = true ↔ e.sameVersion = true ∧ check_7c677d2a6b44_1.goals ≠ [] ∧
      (∀ g ∈ check_7c677d2a6b44_1.goals, e.supported g = true) ∧
      (∀ s, check_7c677d2a6b44_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7c677d2a6b44_1.background = some s → e.identified s = true) :=
  linked_iff check_7c677d2a6b44_1 e
set_option maxRecDepth 4096 in
example : tests check_7c677d2a6b44_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第一条（节选）　为了创新社会管理，提升公共服务能力，保障和改善民生，推动建立长三角区域社会保障卡居民服务一卡通，推进长三角区域高质量一体化发展，根据《长江三角洲区域一体化发展规划纲要》以及相关法律、行政法规的规定，经上海市、江苏省、浙江省、安徽省人民代表大会常务委员会共同研究，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_a0f37e75dc86_1 : Rule :=
  ⟨["创新社会管理，提升公共服务能力，保障和改善民生，推动建立长三角区域社会保障卡居民服务一卡通，推进长三角区域高质量一体化发展"], some "根据《长江三角洲区域一体化发展规划纲要》以及相关法律、行政法规的规定，经上海市、江苏省、浙江省、安徽省人民代表大会常务委员会共同研究", some "结合本省实际"⟩
theorem rule_a0f37e75dc86_1 (e : Review) :
    linked check_a0f37e75dc86_1 e = true ↔ e.sameVersion = true ∧ check_a0f37e75dc86_1.goals ≠ [] ∧
      (∀ g ∈ check_a0f37e75dc86_1.goals, e.supported g = true) ∧
      (∀ s, check_a0f37e75dc86_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a0f37e75dc86_1.background = some s → e.identified s = true) :=
  linked_iff check_a0f37e75dc86_1 e
set_option maxRecDepth 4096 in
example : tests check_a0f37e75dc86_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第一条（节选）　为了规范气象灾害防御活动，加强气象灾害防御工作，保障人民生命财产安全，防止和减轻气象灾害造成的损失，促进经济社会发展，根据《中华人民共和国气象法》等有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_4eaed6f18972_1 : Rule :=
  ⟨["规范气象灾害防御活动，加强气象灾害防御工作，保障人民生命财产安全，防止和减轻气象灾害造成的损失，促进经济社会发展"], some "根据《中华人民共和国气象法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_4eaed6f18972_1 (e : Review) :
    linked check_4eaed6f18972_1 e = true ↔ e.sameVersion = true ∧ check_4eaed6f18972_1.goals ≠ [] ∧
      (∀ g ∈ check_4eaed6f18972_1.goals, e.supported g = true) ∧
      (∀ s, check_4eaed6f18972_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4eaed6f18972_1.background = some s → e.identified s = true) :=
  linked_iff check_4eaed6f18972_1 e
set_option maxRecDepth 4096 in
example : tests check_4eaed6f18972_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第一条（节选）　为了及时、有效地应对水上突发事件，规范水上搜寻救助活动，保护人命安全和水域环境，减少财产损失，根据《中华人民共和国突发事件应对法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_87c1b1e47fd8_1 : Rule :=
  ⟨["及时、有效地应对水上突发事件，规范水上搜寻救助活动，保护人命安全和水域环境，减少财产损失"], some "根据《中华人民共和国突发事件应对法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_87c1b1e47fd8_1 (e : Review) :
    linked check_87c1b1e47fd8_1 e = true ↔ e.sameVersion = true ∧ check_87c1b1e47fd8_1.goals ≠ [] ∧
      (∀ g ∈ check_87c1b1e47fd8_1.goals, e.supported g = true) ∧
      (∀ s, check_87c1b1e47fd8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_87c1b1e47fd8_1.background = some s → e.identified s = true) :=
  linked_iff check_87c1b1e47fd8_1 e
set_option maxRecDepth 4096 in
example : tests check_87c1b1e47fd8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，维护生态安全，保障经济社会可持续发展，根据《中华人民共和国水土保持法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b711265250c9_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，维护生态安全，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_b711265250c9_1 (e : Review) :
    linked check_b711265250c9_1 e = true ↔ e.sameVersion = true ∧ check_b711265250c9_1.goals ≠ [] ∧
      (∀ g ∈ check_b711265250c9_1.goals, e.supported g = true) ∧
      (∀ s, check_b711265250c9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b711265250c9_1.background = some s → e.identified s = true) :=
  linked_iff check_b711265250c9_1 e
set_option maxRecDepth 4096 in
example : tests check_b711265250c9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第一条（节选）　为加强社会治安综合治理，维护社会治安秩序，保护公民的合法权益，保障社会主义现代化建设和改革开放的顺利进行，巩固人民民主专政，根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》和有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_04dab6aed38c_1 : Rule :=
  ⟨["加强社会治安综合治理，维护社会治安秩序，保护公民的合法权益，保障社会主义现代化建设和改革开放的顺利进行，巩固人民民主专政"], some "根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》和有关法律、法规", some "结合本省实际"⟩
theorem rule_04dab6aed38c_1 (e : Review) :
    linked check_04dab6aed38c_1 e = true ↔ e.sameVersion = true ∧ check_04dab6aed38c_1.goals ≠ [] ∧
      (∀ g ∈ check_04dab6aed38c_1.goals, e.supported g = true) ∧
      (∀ s, check_04dab6aed38c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_04dab6aed38c_1.background = some s → e.identified s = true) :=
  linked_iff check_04dab6aed38c_1 e
set_option maxRecDepth 4096 in
example : tests check_04dab6aed38c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第一条（节选）　为了预防、控制和消除职业病危害，防治职业病，保护劳动者健康及其相关权益，推进健康江苏建设，促进经济社会高质量发展，根据《中华人民共和国基本医疗卫生与健康促进法》《中华人民共和国职业病防治法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c8722aaca1a0_1 : Rule :=
  ⟨["预防、控制和消除职业病危害，防治职业病，保护劳动者健康及其相关权益，推进健康江苏建设，促进经济社会高质量发展"], some "根据《中华人民共和国基本医疗卫生与健康促进法》《中华人民共和国职业病防治法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_c8722aaca1a0_1 (e : Review) :
    linked check_c8722aaca1a0_1 e = true ↔ e.sameVersion = true ∧ check_c8722aaca1a0_1.goals ≠ [] ∧
      (∀ g ∈ check_c8722aaca1a0_1.goals, e.supported g = true) ∧
      (∀ s, check_c8722aaca1a0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c8722aaca1a0_1.background = some s → e.identified s = true) :=
  linked_iff check_c8722aaca1a0_1 e
set_option maxRecDepth 4096 in
example : tests check_c8722aaca1a0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第一条（节选）　为了加强院前医疗急救体系建设，规范院前医疗急救行为，提高院前医疗急救服务水平，保障公民生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5104edbc44a2_1 : Rule :=
  ⟨["加强院前医疗急救体系建设，规范院前医疗急救行为，提高院前医疗急救服务水平，保障公民生命安全和身体健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_5104edbc44a2_1 (e : Review) :
    linked check_5104edbc44a2_1 e = true ↔ e.sameVersion = true ∧ check_5104edbc44a2_1.goals ≠ [] ∧
      (∀ g ∈ check_5104edbc44a2_1.goals, e.supported g = true) ∧
      (∀ s, check_5104edbc44a2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5104edbc44a2_1.background = some s → e.identified s = true) :=
  linked_iff check_5104edbc44a2_1 e
set_option maxRecDepth 4096 in
example : tests check_5104edbc44a2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第一条（节选）　为了有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_e484e80ff537_1 : Rule :=
  ⟨["有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_e484e80ff537_1 (e : Review) :
    linked check_e484e80ff537_1 e = true ↔ e.sameVersion = true ∧ check_e484e80ff537_1.goals ≠ [] ∧
      (∀ g ∈ check_e484e80ff537_1.goals, e.supported g = true) ∧
      (∀ s, check_e484e80ff537_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e484e80ff537_1.background = some s → e.identified s = true) :=
  linked_iff check_e484e80ff537_1 e
set_option maxRecDepth 4096 in
example : tests check_e484e80ff537_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
