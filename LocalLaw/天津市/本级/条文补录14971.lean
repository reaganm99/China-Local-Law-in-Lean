import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第一条（节选）　为了规范人体器官捐献行为，保障捐献人的合法权益，倡导捐献人体器官挽救生命的人道主义精神，推动社会文明进步，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_d49b3a6daff5_1 : Rule :=
  ⟨["规范人体器官捐献行为，保障捐献人的合法权益，倡导捐献人体器官挽救生命的人道主义精神，推动社会文明进步"], none, some "结合本市实际情况"⟩
theorem rule_d49b3a6daff5_1 (e : Review) :
    linked check_d49b3a6daff5_1 e = true ↔ e.sameVersion = true ∧ check_d49b3a6daff5_1.goals ≠ [] ∧
      (∀ g ∈ check_d49b3a6daff5_1.goals, e.supported g = true) ∧
      (∀ s, check_d49b3a6daff5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d49b3a6daff5_1.background = some s → e.identified s = true) :=
  linked_iff check_d49b3a6daff5_1 e
set_option maxRecDepth 4096 in
example : tests check_d49b3a6daff5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第一条（节选）　为了加强对人工影响天气工作的管理，预防和减轻气象灾害，根据《中华人民共和国气象法》、国务院《人工影响天气管理条例》等法律、行政法规，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_f6cb13ad1e55_1 : Rule :=
  ⟨["加强对人工影响天气工作的管理，预防和减轻气象灾害"], some "根据《中华人民共和国气象法》、国务院《人工影响天气管理条例》等法律、行政法规", some "结合本市实际情况"⟩
theorem rule_f6cb13ad1e55_1 (e : Review) :
    linked check_f6cb13ad1e55_1 e = true ↔ e.sameVersion = true ∧ check_f6cb13ad1e55_1.goals ≠ [] ∧
      (∀ g ∈ check_f6cb13ad1e55_1.goals, e.supported g = true) ∧
      (∀ s, check_f6cb13ad1e55_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f6cb13ad1e55_1.background = some s → e.identified s = true) :=
  linked_iff check_f6cb13ad1e55_1 e
set_option maxRecDepth 4096 in
example : tests check_f6cb13ad1e55_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第一条（节选）　为了依法有效处置医疗纠纷，维护医疗秩序，保护患者、医疗机构和医务人员的合法权益，根据有关法律、行政法规规定，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_d66391822e46_1 : Rule :=
  ⟨["依法有效处置医疗纠纷，维护医疗秩序，保护患者、医疗机构和医务人员的合法权益"], some "根据有关法律、行政法规规定", some "结合本市实际情况"⟩
theorem rule_d66391822e46_1 (e : Review) :
    linked check_d66391822e46_1 e = true ↔ e.sameVersion = true ∧ check_d66391822e46_1.goals ≠ [] ∧
      (∀ g ∈ check_d66391822e46_1.goals, e.supported g = true) ∧
      (∀ s, check_d66391822e46_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d66391822e46_1.background = some s → e.identified s = true) :=
  linked_iff check_d66391822e46_1 e
set_option maxRecDepth 4096 in
example : tests check_d66391822e46_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第一条（节选）　为了加强医院安全管理，维护医院正常医疗秩序，保护医患双方合法权益，根据有关法律、行政法规的规定，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_2fec6f709158_1 : Rule :=
  ⟨["加强医院安全管理，维护医院正常医疗秩序，保护医患双方合法权益"], some "根据有关法律、行政法规的规定", some "结合本市实际情况"⟩
theorem rule_2fec6f709158_1 (e : Review) :
    linked check_2fec6f709158_1 e = true ↔ e.sameVersion = true ∧ check_2fec6f709158_1.goals ≠ [] ∧
      (∀ g ∈ check_2fec6f709158_1.goals, e.supported g = true) ∧
      (∀ s, check_2fec6f709158_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2fec6f709158_1.background = some s → e.identified s = true) :=
  linked_iff check_2fec6f709158_1 e
set_option maxRecDepth 4096 in
example : tests check_2fec6f709158_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第一条（节选）　为了规范基本医疗保险关系，维护公民参加基本医疗保险和享受基本医疗保险待遇的合法权益，促进基本医疗保险事业健康发展，根据《中华人民共和国社会保险法》等法律、行政法规，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_83ad3ddb4c04_1 : Rule :=
  ⟨["规范基本医疗保险关系，维护公民参加基本医疗保险和享受基本医疗保险待遇的合法权益，促进基本医疗保险事业健康发展"], some "根据《中华人民共和国社会保险法》等法律、行政法规", some "结合本市实际情况"⟩
theorem rule_83ad3ddb4c04_1 (e : Review) :
    linked check_83ad3ddb4c04_1 e = true ↔ e.sameVersion = true ∧ check_83ad3ddb4c04_1.goals ≠ [] ∧
      (∀ g ∈ check_83ad3ddb4c04_1.goals, e.supported g = true) ∧
      (∀ s, check_83ad3ddb4c04_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_83ad3ddb4c04_1.background = some s → e.identified s = true) :=
  linked_iff check_83ad3ddb4c04_1 e
set_option maxRecDepth 4096 in
example : tests check_83ad3ddb4c04_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第一条（节选）　为了预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，建设宜居城市，保障经济社会可持续发展，根据《中华人民共和国水土保持法》和其他有关法律、法规，结合本市实际情况，制定本办法。
首条整组目的和明示背景核对
-/
def check_7f837aac0764_1 : Rule :=
  ⟨["预防和治理水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，建设宜居城市，保障经济社会可持续发展"], some "根据《中华人民共和国水土保持法》和其他有关法律、法规", some "结合本市实际情况"⟩
theorem rule_7f837aac0764_1 (e : Review) :
    linked check_7f837aac0764_1 e = true ↔ e.sameVersion = true ∧ check_7f837aac0764_1.goals ≠ [] ∧
      (∀ g ∈ check_7f837aac0764_1.goals, e.supported g = true) ∧
      (∀ s, check_7f837aac0764_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7f837aac0764_1.background = some s → e.identified s = true) :=
  linked_iff check_7f837aac0764_1 e
set_option maxRecDepth 4096 in
example : tests check_7f837aac0764_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第一条（节选）　为了防御气象灾害，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进我市经济社会可持续发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_33053375771f_1 : Rule :=
  ⟨["防御气象灾害，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进我市经济社会可持续发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》等法律、法规", some "结合本市实际情况"⟩
theorem rule_33053375771f_1 (e : Review) :
    linked check_33053375771f_1 e = true ↔ e.sameVersion = true ∧ check_33053375771f_1.goals ≠ [] ∧
      (∀ g ∈ check_33053375771f_1.goals, e.supported g = true) ∧
      (∀ s, check_33053375771f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_33053375771f_1.background = some s → e.identified s = true) :=
  linked_iff check_33053375771f_1 e
set_option maxRecDepth 4096 in
example : tests check_33053375771f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第一条（节选）　为了维护沿海边防治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，促进经济社会发展，根据有关法律、行政法规的规定，结合本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_93b9635b56c0_1 : Rule :=
  ⟨["维护沿海边防治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，促进经济社会发展"], some "根据有关法律、行政法规的规定", some "结合本市实际情况"⟩
theorem rule_93b9635b56c0_1 (e : Review) :
    linked check_93b9635b56c0_1 e = true ↔ e.sameVersion = true ∧ check_93b9635b56c0_1.goals ≠ [] ∧
      (∀ g ∈ check_93b9635b56c0_1.goals, e.supported g = true) ∧
      (∀ s, check_93b9635b56c0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_93b9635b56c0_1.background = some s → e.identified s = true) :=
  linked_iff check_93b9635b56c0_1 e
set_option maxRecDepth 4096 in
example : tests check_93b9635b56c0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第一条（节选）　为了预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，提高突发事件预防和应对能力，规范突发事件应对活动，保护人民生命财产安全，维护国家安全、公共安全、生态环境安全和社会秩序，根据《中华人民共和国突发事件应对法》等有关法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_17aebc376d83_1 : Rule :=
  ⟨["预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，提高突发事件预防和应对能力，规范突发事件应对活动，保护人民生命财产安全，维护国家安全、公共安全、生态环境安全和社会秩序"], some "根据《中华人民共和国突发事件应对法》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_17aebc376d83_1 (e : Review) :
    linked check_17aebc376d83_1 e = true ↔ e.sameVersion = true ∧ check_17aebc376d83_1.goals ≠ [] ∧
      (∀ g ∈ check_17aebc376d83_1.goals, e.supported g = true) ∧
      (∀ s, check_17aebc376d83_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_17aebc376d83_1.background = some s → e.identified s = true) :=
  linked_iff check_17aebc376d83_1 e
set_option maxRecDepth 4096 in
example : tests check_17aebc376d83_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第一条（节选）　为了规范院前医疗急救服务行为，提高院前医疗急救服务水平，促进院前医疗急救服务事业发展，保障人民群众生命安全和身体健康，根据有关法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_846e66bfed8a_1 : Rule :=
  ⟨["规范院前医疗急救服务行为，提高院前医疗急救服务水平，促进院前医疗急救服务事业发展，保障人民群众生命安全和身体健康"], some "根据有关法律、行政法规", some "结合本市实际"⟩
theorem rule_846e66bfed8a_1 (e : Review) :
    linked check_846e66bfed8a_1 e = true ↔ e.sameVersion = true ∧ check_846e66bfed8a_1.goals ≠ [] ∧
      (∀ g ∈ check_846e66bfed8a_1.goals, e.supported g = true) ∧
      (∀ s, check_846e66bfed8a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_846e66bfed8a_1.background = some s → e.identified s = true) :=
  linked_iff check_846e66bfed8a_1 e
set_option maxRecDepth 4096 in
example : tests check_846e66bfed8a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
