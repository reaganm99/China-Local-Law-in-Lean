import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第一条（节选）　根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关法律，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_c57462ae784f_1 : Rule :=
  ⟨"根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国监察法》《中华人民共和国人民法院组织法》《中华人民共和国人民检察院组织法》等有关法律，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_c57462ae784f_1 (e : Evidence) :
    review check_c57462ae784f_1 e = .recorded ↔ e.scope check_c57462ae784f_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_c57462ae784f_1 e = .yes ∧ e.record check_c57462ae784f_1.action = .yes ∧
      e.follows check_c57462ae784f_1.basis check_c57462ae784f_1.action = .yes :=
  recorded_iff check_c57462ae784f_1 e
example : tests check_c57462ae784f_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第一条（节选）　〔立法目的〕为了推进企业民主管理，保障职工民主权利，构建和谐劳动关系，促进企业发展，根据相关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_e69b71c6de7d_1 : Rule :=
  ⟨"〔立法目的〕为了推进企业民主管理，保障职工民主权利，构建和谐劳动关系，促进企业发展，根据相关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_e69b71c6de7d_1 (e : Evidence) :
    review check_e69b71c6de7d_1 e = .recorded ↔ e.scope check_e69b71c6de7d_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_e69b71c6de7d_1 e = .yes ∧ e.record check_e69b71c6de7d_1.action = .yes ∧
      e.follows check_e69b71c6de7d_1.basis check_e69b71c6de7d_1.action = .yes :=
  recorded_iff check_e69b71c6de7d_1 e
example : tests check_e69b71c6de7d_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第一条（节选）　〔立法目的〕为了规范公共信用信息的征集、披露和使用活动，建立社会信用体系，实现公共信用信息资源共享，为经济社会发展提供信用信息服务，促进诚信社会建设，根据本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_dc5012fa6e24_1 : Rule :=
  ⟨"〔立法目的〕为了规范公共信用信息的征集、披露和使用活动，建立社会信用体系，实现公共信用信息资源共享，为经济社会发展提供信用信息服务，促进诚信社会建设，", .circumstance, "根据本省实际", "制定本条例"⟩
theorem rule_dc5012fa6e24_1 (e : Evidence) :
    review check_dc5012fa6e24_1 e = .recorded ↔ e.scope check_dc5012fa6e24_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_dc5012fa6e24_1 e = .yes ∧ e.record check_dc5012fa6e24_1.action = .yes ∧
      e.follows check_dc5012fa6e24_1.basis check_dc5012fa6e24_1.action = .yes :=
  recorded_iff check_dc5012fa6e24_1 e
example : tests check_dc5012fa6e24_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第一条（节选）　为了实施《中华人民共和国反家庭暴力法》，弘扬和践行社会主义核心价值观，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9820746e7b81_1 : Rule :=
  ⟨"为了实施《中华人民共和国反家庭暴力法》，弘扬和践行社会主义核心价值观，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_9820746e7b81_1 (e : Evidence) :
    review check_9820746e7b81_1 e = .recorded ↔ e.scope check_9820746e7b81_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9820746e7b81_1 e = .yes ∧ e.record check_9820746e7b81_1.action = .yes ∧
      e.follows check_9820746e7b81_1.basis check_9820746e7b81_1.action = .yes :=
  recorded_iff check_9820746e7b81_1 e
example : tests check_9820746e7b81_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第一条（节选）　根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_1882bff3fd14_1 : Rule :=
  ⟨"根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》等法律、行政法规，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_1882bff3fd14_1 (e : Evidence) :
    review check_1882bff3fd14_1 e = .recorded ↔ e.scope check_1882bff3fd14_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_1882bff3fd14_1 e = .yes ∧ e.record check_1882bff3fd14_1.action = .yes ∧
      e.follows check_1882bff3fd14_1.basis check_1882bff3fd14_1.action = .yes :=
  recorded_iff check_1882bff3fd14_1 e
example : tests check_1882bff3fd14_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文节选
第一条（节选）　为了实施《中华人民共和国禁毒法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_22c99d627fbe_1 : Rule :=
  ⟨"为了实施《中华人民共和国禁毒法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_22c99d627fbe_1 (e : Evidence) :
    review check_22c99d627fbe_1 e = .recorded ↔ e.scope check_22c99d627fbe_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_22c99d627fbe_1 e = .yes ∧ e.record check_22c99d627fbe_1.action = .yes ∧
      e.follows check_22c99d627fbe_1.basis check_22c99d627fbe_1.action = .yes :=
  recorded_iff check_22c99d627fbe_1 e
example : tests check_22c99d627fbe_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第一条（节选）　〔立法目的〕为了规范突发事件应对活动，预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，提高突发事件应对效能，保护人民生命财产安全，根据《中华人民共和国突发事件应对法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_8aee92e0b832_1 : Rule :=
  ⟨"〔立法目的〕为了规范突发事件应对活动，预防和减少突发事件的发生，控制、减轻和消除突发事件引起的严重社会危害，提高突发事件应对效能，保护人民生命财产安全，根据《中华人民共和国突发事件应对法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_8aee92e0b832_1 (e : Evidence) :
    review check_8aee92e0b832_1 e = .recorded ↔ e.scope check_8aee92e0b832_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8aee92e0b832_1 e = .yes ∧ e.record check_8aee92e0b832_1.action = .yes ∧
      e.follows check_8aee92e0b832_1.basis check_8aee92e0b832_1.action = .yes :=
  recorded_iff check_8aee92e0b832_1 e
example : tests check_8aee92e0b832_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第一条（节选）　为了实施《中华人民共和国野生动物保护法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_0c9f6a7a60d7_1 : Rule :=
  ⟨"为了实施《中华人民共和国野生动物保护法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_0c9f6a7a60d7_1 (e : Evidence) :
    review check_0c9f6a7a60d7_1 e = .recorded ↔ e.scope check_0c9f6a7a60d7_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0c9f6a7a60d7_1 e = .yes ∧ e.record check_0c9f6a7a60d7_1.action = .yes ∧
      e.follows check_0c9f6a7a60d7_1.basis check_0c9f6a7a60d7_1.action = .yes :=
  recorded_iff check_0c9f6a7a60d7_1 e
example : tests check_0c9f6a7a60d7_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省实行宪法宣誓制度组织办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f5990c7d3c1a
原文节选
第一条（节选）　根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_53526cf54b87_1 : Rule :=
  ⟨"根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_53526cf54b87_1 (e : Evidence) :
    review check_53526cf54b87_1 e = .recorded ↔ e.scope check_53526cf54b87_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_53526cf54b87_1 e = .yes ∧ e.record check_53526cf54b87_1.action = .yes ∧
      e.follows check_53526cf54b87_1.basis check_53526cf54b87_1.action = .yes :=
  recorded_iff check_53526cf54b87_1 e
example : tests check_53526cf54b87_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第一条（节选）　〔立法目的〕为了规范村民委员会的选举，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
地方制定条款中的本地实际
-/
def check_9aa1d2537adf_1 : Rule :=
  ⟨"〔立法目的〕为了规范村民委员会的选举，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，", .circumstance, "结合本省实际", "制定本办法"⟩
theorem rule_9aa1d2537adf_1 (e : Evidence) :
    review check_9aa1d2537adf_1 e = .recorded ↔ e.scope check_9aa1d2537adf_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_9aa1d2537adf_1 e = .yes ∧ e.record check_9aa1d2537adf_1.action = .yes ∧
      e.follows check_9aa1d2537adf_1.basis check_9aa1d2537adf_1.action = .yes :=
  recorded_iff check_9aa1d2537adf_1 e
example : tests check_9aa1d2537adf_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第一条（节选）　为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，结合本省实际，制定本条例。
地方制定条款中的本地实际
-/
def check_0e4ea36d8450_1 : Rule :=
  ⟨"为了防御和减轻地震灾害，保护人民生命和财产安全，促进经济社会可持续发展，根据《中华人民共和国防震减灾法》和有关法律、行政法规，", .circumstance, "结合本省实际", "制定本条例"⟩
theorem rule_0e4ea36d8450_1 (e : Evidence) :
    review check_0e4ea36d8450_1 e = .recorded ↔ e.scope check_0e4ea36d8450_1.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0e4ea36d8450_1 e = .yes ∧ e.record check_0e4ea36d8450_1.action = .yes ∧
      e.follows check_0e4ea36d8450_1.basis check_0e4ea36d8450_1.action = .yes :=
  recorded_iff check_0e4ea36d8450_1 e
example : tests check_0e4ea36d8450_1 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .differentFacts, .pending, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
