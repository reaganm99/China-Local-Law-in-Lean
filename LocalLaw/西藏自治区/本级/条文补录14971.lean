import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员合法权益，根据有关法律、行政法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_07d966e92372_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员合法权益"], some "根据有关法律、行政法规", some "结合自治区实际"⟩
theorem rule_07d966e92372_1 (e : Review) :
    linked check_07d966e92372_1 e = true ↔ e.sameVersion = true ∧ check_07d966e92372_1.goals ≠ [] ∧
      (∀ g ∈ check_07d966e92372_1.goals, e.supported g = true) ∧
      (∀ s, check_07d966e92372_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_07d966e92372_1.background = some s → e.identified s = true) :=
  linked_iff check_07d966e92372_1 e
set_option maxRecDepth 4096 in
example : tests check_07d966e92372_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第一条（节选）　为了维护国家安全，捍卫政治安全，保护人民根本利益，防范和应对国家安全领域风险挑战，推进西藏长治久安和高质量发展，根据《中华人民共和国国家安全法》等法律、行政法规，结合自治区实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_c64de994d8bc_1 : Rule :=
  ⟨["维护国家安全，捍卫政治安全，保护人民根本利益，防范和应对国家安全领域风险挑战，推进西藏长治久安和高质量发展"], some "根据《中华人民共和国国家安全法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_c64de994d8bc_1 (e : Review) :
    linked check_c64de994d8bc_1 e = true ↔ e.sameVersion = true ∧ check_c64de994d8bc_1.goals ≠ [] ∧
      (∀ g ∈ check_c64de994d8bc_1.goals, e.supported g = true) ∧
      (∀ s, check_c64de994d8bc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c64de994d8bc_1.background = some s → e.identified s = true) :=
  linked_iff check_c64de994d8bc_1 e
set_option maxRecDepth 4096 in
example : tests check_c64de994d8bc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，构建生态安全屏障，保障经济社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》，结合自治区实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_e236ca883642_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，构建生态安全屏障，保障经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水土保持法》", some "结合自治区实际"⟩
theorem rule_e236ca883642_1 (e : Review) :
    linked check_e236ca883642_1 e = true ↔ e.sameVersion = true ∧ check_e236ca883642_1.goals ≠ [] ∧
      (∀ g ∈ check_e236ca883642_1.goals, e.supported g = true) ∧
      (∀ s, check_e236ca883642_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e236ca883642_1.background = some s → e.identified s = true) :=
  linked_iff check_e236ca883642_1 e
set_option maxRecDepth 4096 in
example : tests check_e236ca883642_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规，结合自治区实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_b7d1c1323c52_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》等法律、行政法规", some "结合自治区实际"⟩
theorem rule_b7d1c1323c52_1 (e : Review) :
    linked check_b7d1c1323c52_1 e = true ↔ e.sameVersion = true ∧ check_b7d1c1323c52_1.goals ≠ [] ∧
      (∀ g ∈ check_b7d1c1323c52_1.goals, e.supported g = true) ∧
      (∀ s, check_b7d1c1323c52_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b7d1c1323c52_1.background = some s → e.identified s = true) :=
  linked_iff check_b7d1c1323c52_1 e
set_option maxRecDepth 4096 in
example : tests check_b7d1c1323c52_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第一条（节选）　为了预防和减轻干旱灾害及其造成的损失，保障生活用水，协调生产、生态用水，提高抗旱减灾能力，促进经济发展和社会稳定，根据《中华人民共和国抗旱条例》等法律法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_cc96109000b4_1 : Rule :=
  ⟨["预防和减轻干旱灾害及其造成的损失，保障生活用水，协调生产、生态用水，提高抗旱减灾能力，促进经济发展和社会稳定"], some "根据《中华人民共和国抗旱条例》等法律法规", some "结合自治区实际"⟩
theorem rule_cc96109000b4_1 (e : Review) :
    linked check_cc96109000b4_1 e = true ↔ e.sameVersion = true ∧ check_cc96109000b4_1.goals ≠ [] ∧
      (∀ g ∈ check_cc96109000b4_1.goals, e.supported g = true) ∧
      (∀ s, check_cc96109000b4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cc96109000b4_1.background = some s → e.identified s = true) :=
  linked_iff check_cc96109000b4_1 e
set_option maxRecDepth 4096 in
example : tests check_cc96109000b4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第一条（节选）　为了加强财政监督，规范财政监督行为，维护财经秩序，根据《中华人民共和国预算法》、《中华人民共和国会计法》、《财政违法行为处罚处分条例》等有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0ca0e597db78_1 : Rule :=
  ⟨["加强财政监督，规范财政监督行为，维护财经秩序"], some "根据《中华人民共和国预算法》、《中华人民共和国会计法》、《财政违法行为处罚处分条例》等有关法律、法规", some "结合自治区实际"⟩
theorem rule_0ca0e597db78_1 (e : Review) :
    linked check_0ca0e597db78_1 e = true ↔ e.sameVersion = true ∧ check_0ca0e597db78_1.goals ≠ [] ∧
      (∀ g ∈ check_0ca0e597db78_1.goals, e.supported g = true) ∧
      (∀ s, check_0ca0e597db78_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0ca0e597db78_1.background = some s → e.identified s = true) :=
  linked_iff check_0ca0e597db78_1 e
set_option maxRecDepth 4096 in
example : tests check_0ca0e597db78_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第一条（节选）　为了防御和减轻雷电灾害，保护人民群众生命财产安全，促进经济建设和社会发展，根据《中华人民共和国气象法》及有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_67c3ed3cee5e_1 : Rule :=
  ⟨["防御和减轻雷电灾害，保护人民群众生命财产安全，促进经济建设和社会发展"], some "根据《中华人民共和国气象法》及有关法律、法规", some "结合自治区实际"⟩
theorem rule_67c3ed3cee5e_1 (e : Review) :
    linked check_67c3ed3cee5e_1 e = true ↔ e.sameVersion = true ∧ check_67c3ed3cee5e_1.goals ≠ [] ∧
      (∀ g ∈ check_67c3ed3cee5e_1.goals, e.supported g = true) ∧
      (∀ s, check_67c3ed3cee5e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_67c3ed3cee5e_1.background = some s → e.identified s = true) :=
  linked_iff check_67c3ed3cee5e_1 e
set_option maxRecDepth 4096 in
example : tests check_67c3ed3cee5e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
