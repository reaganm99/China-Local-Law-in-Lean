import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第一条（节选）　为了预防与处理医疗纠纷，保护患者及其近亲属、医疗机构及其医务人员的合法权益，维护医疗秩序，根据《中华人民共和国民法典》《中华人民共和国人民调解法》和国务院《医疗事故处理条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_6bc161365c4e_1 : Rule :=
  ⟨["预防与处理医疗纠纷，保护患者及其近亲属、医疗机构及其医务人员的合法权益，维护医疗秩序"], some "根据《中华人民共和国民法典》《中华人民共和国人民调解法》和国务院《医疗事故处理条例》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_6bc161365c4e_1 (e : Review) :
    linked check_6bc161365c4e_1 e = true ↔ e.sameVersion = true ∧ check_6bc161365c4e_1.goals ≠ [] ∧
      (∀ g ∈ check_6bc161365c4e_1.goals, e.supported g = true) ∧
      (∀ s, check_6bc161365c4e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6bc161365c4e_1.background = some s → e.identified s = true) :=
  linked_iff check_6bc161365c4e_1 e
set_option maxRecDepth 4096 in
example : tests check_6bc161365c4e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第一条（节选）　为了防治地质灾害，避免和减轻地质灾害造成的损失，维护人民生命和财产安全，促进经济和社会可持续发展，根据《中华人民共和国突发事件应对法》《地质灾害防治条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7ae6630cecfb_1 : Rule :=
  ⟨["防治地质灾害，避免和减轻地质灾害造成的损失，维护人民生命和财产安全，促进经济和社会可持续发展"], some "根据《中华人民共和国突发事件应对法》《地质灾害防治条例》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_7ae6630cecfb_1 (e : Review) :
    linked check_7ae6630cecfb_1 e = true ↔ e.sameVersion = true ∧ check_7ae6630cecfb_1.goals ≠ [] ∧
      (∀ g ∈ check_7ae6630cecfb_1.goals, e.supported g = true) ∧
      (∀ s, check_7ae6630cecfb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7ae6630cecfb_1.background = some s → e.identified s = true) :=
  linked_iff check_7ae6630cecfb_1 e
set_option maxRecDepth 4096 in
example : tests check_7ae6630cecfb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障经济社会可持续发展，根据《中华人民共和国水土保持法》的规定，结合本省实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_9635c3aa9001_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》的规定", some "结合本省实际"⟩
theorem rule_9635c3aa9001_1 (e : Review) :
    linked check_9635c3aa9001_1 e = true ↔ e.sameVersion = true ∧ check_9635c3aa9001_1.goals ≠ [] ∧
      (∀ g ∈ check_9635c3aa9001_1.goals, e.supported g = true) ∧
      (∀ s, check_9635c3aa9001_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9635c3aa9001_1.background = some s → e.identified s = true) :=
  linked_iff check_9635c3aa9001_1 e
set_option maxRecDepth 4096 in
example : tests check_9635c3aa9001_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第一条（节选）　为了保证《中华人民共和国集会游行示威法》在本省实施，制定本办法。
首条整组目的和明示背景核对
-/
def check_406dceff1c4c_1 : Rule :=
  ⟨["保证《中华人民共和国集会游行示威法》在本省实施"], none, none⟩
theorem rule_406dceff1c4c_1 (e : Review) :
    linked check_406dceff1c4c_1 e = true ↔ e.sameVersion = true ∧ check_406dceff1c4c_1.goals ≠ [] ∧
      (∀ g ∈ check_406dceff1c4c_1.goals, e.supported g = true) ∧
      (∀ s, check_406dceff1c4c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_406dceff1c4c_1.background = some s → e.identified s = true) :=
  linked_iff check_406dceff1c4c_1 e
set_option maxRecDepth 4096 in
example : tests check_406dceff1c4c_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第一条（节选）　为了预防和抗御干旱灾害，减轻干旱灾害造成的损失，保障生活用水，协调生产、生态用水，促进经济社会全面、协调、可持续发展，根据《中华人民共和国水法》《中华人民共和国抗旱条例》等法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_71cb889bf1d7_1 : Rule :=
  ⟨["预防和抗御干旱灾害，减轻干旱灾害造成的损失，保障生活用水，协调生产、生态用水，促进经济社会全面、协调、可持续发展"], some "根据《中华人民共和国水法》《中华人民共和国抗旱条例》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_71cb889bf1d7_1 (e : Review) :
    linked check_71cb889bf1d7_1 e = true ↔ e.sameVersion = true ∧ check_71cb889bf1d7_1.goals ≠ [] ∧
      (∀ g ∈ check_71cb889bf1d7_1.goals, e.supported g = true) ∧
      (∀ s, check_71cb889bf1d7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_71cb889bf1d7_1.background = some s → e.identified s = true) :=
  linked_iff check_71cb889bf1d7_1 e
set_option maxRecDepth 4096 in
example : tests check_71cb889bf1d7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第一条（节选）　为了加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济和社会发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_161f3c56700e_1 : Rule :=
  ⟨["加强气象灾害的防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济和社会发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_161f3c56700e_1 (e : Review) :
    linked check_161f3c56700e_1 e = true ↔ e.sameVersion = true ∧ check_161f3c56700e_1.goals ≠ [] ∧
      (∀ g ∈ check_161f3c56700e_1.goals, e.supported g = true) ∧
      (∀ s, check_161f3c56700e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_161f3c56700e_1.background = some s → e.identified s = true) :=
  linked_iff check_161f3c56700e_1 e
set_option maxRecDepth 4096 in
example : tests check_161f3c56700e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca441e743feb
原文节选
第一条（节选）　为了加强水域治安管理，维护水域治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，根据《中华人民共和国治安管理处罚法》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a45a8e9afb35_1 : Rule :=
  ⟨["加强水域治安管理，维护水域治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国治安管理处罚法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_a45a8e9afb35_1 (e : Review) :
    linked check_a45a8e9afb35_1 e = true ↔ e.sameVersion = true ∧ check_a45a8e9afb35_1.goals ≠ [] ∧
      (∀ g ∈ check_a45a8e9afb35_1.goals, e.supported g = true) ∧
      (∀ s, check_a45a8e9afb35_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a45a8e9afb35_1.background = some s → e.identified s = true) :=
  linked_iff check_a45a8e9afb35_1 e
set_option maxRecDepth 4096 in
example : tests check_a45a8e9afb35_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第一条（节选）　为了加强财政监督，规范财政监督行为，维护财经秩序，保障财政资金安全，提高财政资金使用效益，根据《中华人民共和国预算法》《中华人民共和国会计法》、国务院《财政违法行为处罚处分条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_423aa4a7cf33_1 : Rule :=
  ⟨["加强财政监督，规范财政监督行为，维护财经秩序，保障财政资金安全，提高财政资金使用效益"], some "根据《中华人民共和国预算法》《中华人民共和国会计法》、国务院《财政违法行为处罚处分条例》等有关法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_423aa4a7cf33_1 (e : Review) :
    linked check_423aa4a7cf33_1 e = true ↔ e.sameVersion = true ∧ check_423aa4a7cf33_1.goals ≠ [] ∧
      (∀ g ∈ check_423aa4a7cf33_1.goals, e.supported g = true) ∧
      (∀ s, check_423aa4a7cf33_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_423aa4a7cf33_1.background = some s → e.identified s = true) :=
  linked_iff check_423aa4a7cf33_1 e
set_option maxRecDepth 4096 in
example : tests check_423aa4a7cf33_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
