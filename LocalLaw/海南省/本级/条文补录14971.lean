import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第一条（节选）　为了加强省人民代表大会常务委员会(以下简称省人大常委会)同省人民代表大会代表(以下简称省人大代表)的联系，充分发挥省人大代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_fcd7e591397f_1 : Rule :=
  ⟨["加强省人民代表大会常务委员会(以下简称省人大常委会)同省人民代表大会代表(以下简称省人大代表)的联系，充分发挥省人大代表作用"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定", some "结合本省实际"⟩
theorem rule_fcd7e591397f_1 (e : Review) :
    linked check_fcd7e591397f_1 e = true ↔ e.sameVersion = true ∧ check_fcd7e591397f_1.goals ≠ [] ∧
      (∀ g ∈ check_fcd7e591397f_1.goals, e.supported g = true) ∧
      (∀ s, check_fcd7e591397f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fcd7e591397f_1.background = some s → e.identified s = true) :=
  linked_iff check_fcd7e591397f_1 e
set_option maxRecDepth 4096 in
example : tests check_fcd7e591397f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第一条（节选）　为了健全海南省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障其依法行使职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，总结常务委员会工作的实践经验，制定本规则。
首条整组目的和明示背景核对
-/
def check_03894ebd38e9_1 : Rule :=
  ⟨["健全海南省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障其依法行使职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律，总结常务委员会工作的实践经验", none⟩
theorem rule_03894ebd38e9_1 (e : Review) :
    linked check_03894ebd38e9_1 e = true ↔ e.sameVersion = true ∧ check_03894ebd38e9_1.goals ≠ [] ∧
      (∀ g ∈ check_03894ebd38e9_1.goals, e.supported g = true) ∧
      (∀ s, check_03894ebd38e9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_03894ebd38e9_1.background = some s → e.identified s = true) :=
  linked_iff check_03894ebd38e9_1 e
set_option maxRecDepth 4096 in
example : tests check_03894ebd38e9_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第一条（节选）　为了规范公安机关警务辅助人员（以下简称辅警）管理，充分发挥辅警在公安工作中的辅助作用，保障和监督辅警依法履行职责，维护辅警合法权益，根据有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1f63e24732fc_1 : Rule :=
  ⟨["规范公安机关警务辅助人员（以下简称辅警）管理，充分发挥辅警在公安工作中的辅助作用，保障和监督辅警依法履行职责，维护辅警合法权益"], some "根据有关法律、法规", some "结合本省实际"⟩
theorem rule_1f63e24732fc_1 (e : Review) :
    linked check_1f63e24732fc_1 e = true ↔ e.sameVersion = true ∧ check_1f63e24732fc_1.goals ≠ [] ∧
      (∀ g ∈ check_1f63e24732fc_1.goals, e.supported g = true) ∧
      (∀ s, check_1f63e24732fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f63e24732fc_1.background = some s → e.identified s = true) :=
  linked_iff check_1f63e24732fc_1 e
set_option maxRecDepth 4096 in
example : tests check_1f63e24732fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第一条（节选）　为保障城镇从业人员的基本医疗，合理利用医疗资源，建立和完善基本医疗保险制度，根据《中华人民共和国社会保险法》等法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_42f4603e0bfc_1 : Rule :=
  ⟨["保障城镇从业人员的基本医疗，合理利用医疗资源，建立和完善基本医疗保险制度"], some "根据《中华人民共和国社会保险法》等法律、法规", some "结合本省实际"⟩
theorem rule_42f4603e0bfc_1 (e : Review) :
    linked check_42f4603e0bfc_1 e = true ↔ e.sameVersion = true ∧ check_42f4603e0bfc_1.goals ≠ [] ∧
      (∀ g ∈ check_42f4603e0bfc_1.goals, e.supported g = true) ∧
      (∀ s, check_42f4603e0bfc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_42f4603e0bfc_1.background = some s → e.identified s = true) :=
  linked_iff check_42f4603e0bfc_1 e
set_option maxRecDepth 4096 in
example : tests check_42f4603e0bfc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第一条（节选）　为了维护从业人员的合法权益，保障从业人员在生育和实施计划生育手术期间得到基本的经济补偿和医疗保健，根据《中华人民共和国劳动法》、《中华人民共和国妇女权益保障法》、《中华人民共和国社会保险法》等有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fb8c9920aa3f_1 : Rule :=
  ⟨["维护从业人员的合法权益，保障从业人员在生育和实施计划生育手术期间得到基本的经济补偿和医疗保健"], some "根据《中华人民共和国劳动法》、《中华人民共和国妇女权益保障法》、《中华人民共和国社会保险法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_fb8c9920aa3f_1 (e : Review) :
    linked check_fb8c9920aa3f_1 e = true ↔ e.sameVersion = true ∧ check_fb8c9920aa3f_1.goals ≠ [] ∧
      (∀ g ∈ check_fb8c9920aa3f_1.goals, e.supported g = true) ∧
      (∀ s, check_fb8c9920aa3f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fb8c9920aa3f_1.background = some s → e.identified s = true) :=
  linked_iff check_fb8c9920aa3f_1 e
set_option maxRecDepth 4096 in
example : tests check_fb8c9920aa3f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态省建设，根据《中华人民共和国水土保持法》等有关法律、法规，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_1a0fea2e80a9_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，促进生态省建设"], some "根据《中华人民共和国水土保持法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_1a0fea2e80a9_1 (e : Review) :
    linked check_1a0fea2e80a9_1 e = true ↔ e.sameVersion = true ∧ check_1a0fea2e80a9_1.goals ≠ [] ∧
      (∀ g ∈ check_1a0fea2e80a9_1.goals, e.supported g = true) ∧
      (∀ s, check_1a0fea2e80a9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1a0fea2e80a9_1.background = some s → e.identified s = true) :=
  linked_iff check_1a0fea2e80a9_1 e
set_option maxRecDepth 4096 in
example : tests check_1a0fea2e80a9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d56e2c927a1
原文节选
第一条（节选）　为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_8dff7c4621df_1 : Rule :=
  ⟨["加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规", some "结合本省实际"⟩
theorem rule_8dff7c4621df_1 (e : Review) :
    linked check_8dff7c4621df_1 e = true ↔ e.sameVersion = true ∧ check_8dff7c4621df_1.goals ≠ [] ∧
      (∀ g ∈ check_8dff7c4621df_1.goals, e.supported g = true) ∧
      (∀ s, check_8dff7c4621df_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8dff7c4621df_1.background = some s → e.identified s = true) :=
  linked_iff check_8dff7c4621df_1 e
set_option maxRecDepth 4096 in
example : tests check_8dff7c4621df_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第一条（节选）　为加强沿海边防治安管理，维护沿海边防治安秩序，保障公民、法人和其他组织的合法权益，促进沿海地区经济社会发展，根据《中华人民共和国治安管理处罚法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_6ac0902661c9_1 : Rule :=
  ⟨["加强沿海边防治安管理，维护沿海边防治安秩序，保障公民、法人和其他组织的合法权益，促进沿海地区经济社会发展"], some "根据《中华人民共和国治安管理处罚法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_6ac0902661c9_1 (e : Review) :
    linked check_6ac0902661c9_1 e = true ↔ e.sameVersion = true ∧ check_6ac0902661c9_1.goals ≠ [] ∧
      (∀ g ∈ check_6ac0902661c9_1.goals, e.supported g = true) ∧
      (∀ s, check_6ac0902661c9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6ac0902661c9_1.background = some s → e.identified s = true) :=
  linked_iff check_6ac0902661c9_1 e
set_option maxRecDepth 4096 in
example : tests check_6ac0902661c9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第一条（节选）　为了规范海上搜寻救助工作，及时、有效搜救海上遇险人员，保障海上人命安全，根据《中华人民共和国突发事件应对法》、《中华人民共和国海上交通安全法》等有关法律法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_40a5c8f5e54a_1 : Rule :=
  ⟨["规范海上搜寻救助工作，及时、有效搜救海上遇险人员，保障海上人命安全"], some "根据《中华人民共和国突发事件应对法》、《中华人民共和国海上交通安全法》等有关法律法规", some "结合本省实际"⟩
theorem rule_40a5c8f5e54a_1 (e : Review) :
    linked check_40a5c8f5e54a_1 e = true ↔ e.sameVersion = true ∧ check_40a5c8f5e54a_1.goals ≠ [] ∧
      (∀ g ∈ check_40a5c8f5e54a_1.goals, e.supported g = true) ∧
      (∀ s, check_40a5c8f5e54a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_40a5c8f5e54a_1.background = some s → e.identified s = true) :=
  linked_iff check_40a5c8f5e54a_1 e
set_option maxRecDepth 4096 in
example : tests check_40a5c8f5e54a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省海岸治安管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03cf4e8d1f7c
原文节选
第一条（节选）　为了加强海岸治安管理，维护沿海治安秩序，保障公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》等法律、法规，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_86af813c2d78_1 : Rule :=
  ⟨["加强海岸治安管理，维护沿海治安秩序，保障公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》等法律、法规", some "结合本省实际"⟩
theorem rule_86af813c2d78_1 (e : Review) :
    linked check_86af813c2d78_1 e = true ↔ e.sameVersion = true ∧ check_86af813c2d78_1.goals ≠ [] ∧
      (∀ g ∈ check_86af813c2d78_1.goals, e.supported g = true) ∧
      (∀ s, check_86af813c2d78_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_86af813c2d78_1.background = some s → e.identified s = true) :=
  linked_iff check_86af813c2d78_1 e
set_option maxRecDepth 4096 in
example : tests check_86af813c2d78_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第一条（节选）　为了加强燃气管理，规范燃气经营和使用行为，防止和减少燃气安全事故，保障人民群众生命财产安全和社会公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等有关法律法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_1f668803a248_1 : Rule :=
  ⟨["加强燃气管理，规范燃气经营和使用行为，防止和减少燃气安全事故，保障人民群众生命财产安全和社会公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业高质量发展"], some "根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等有关法律法规", some "结合本省实际"⟩
theorem rule_1f668803a248_1 (e : Review) :
    linked check_1f668803a248_1 e = true ↔ e.sameVersion = true ∧ check_1f668803a248_1.goals ≠ [] ∧
      (∀ g ∈ check_1f668803a248_1.goals, e.supported g = true) ∧
      (∀ s, check_1f668803a248_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f668803a248_1.background = some s → e.identified s = true) :=
  linked_iff check_1f668803a248_1 e
set_option maxRecDepth 4096 in
example : tests check_1f668803a248_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第一条（节选）　为了加强社会治安的综合治理，维护社会治安秩序，保障改革开放和经济建设的顺利进行，根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》以及有关法律、法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_87004d71769d_1 : Rule :=
  ⟨["加强社会治安的综合治理，维护社会治安秩序，保障改革开放和经济建设的顺利进行"], some "根据全国人民代表大会常务委员会《关于加强社会治安综合治理的决定》以及有关法律、法规", some "结合本省实际"⟩
theorem rule_87004d71769d_1 (e : Review) :
    linked check_87004d71769d_1 e = true ↔ e.sameVersion = true ∧ check_87004d71769d_1.goals ≠ [] ∧
      (∀ g ∈ check_87004d71769d_1.goals, e.supported g = true) ∧
      (∀ s, check_87004d71769d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_87004d71769d_1.background = some s → e.identified s = true) :=
  linked_iff check_87004d71769d_1 e
set_option maxRecDepth 4096 in
example : tests check_87004d71769d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第一条（节选）　为了保障公众生命健康权益，规范院前医疗急救行为，提高院前医疗急救服务能力和水平，促进院前医疗急救事业高质量发展，服务保障海南自由贸易港建设，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规，结合本省实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_8e86b1c274aa_1 : Rule :=
  ⟨["保障公众生命健康权益，规范院前医疗急救行为，提高院前医疗急救服务能力和水平，促进院前医疗急救事业高质量发展，服务保障海南自由贸易港建设"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_8e86b1c274aa_1 (e : Review) :
    linked check_8e86b1c274aa_1 e = true ↔ e.sameVersion = true ∧ check_8e86b1c274aa_1.goals ≠ [] ∧
      (∀ g ∈ check_8e86b1c274aa_1.goals, e.supported g = true) ∧
      (∀ s, check_8e86b1c274aa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8e86b1c274aa_1.background = some s → e.identified s = true) :=
  linked_iff check_8e86b1c274aa_1 e
set_option maxRecDepth 4096 in
example : tests check_8e86b1c274aa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
