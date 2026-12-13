import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第一条（节选）　为了加强产业工人队伍建设，激励产业工人建功立业，维护产业工人合法权益，推动经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e801fdbc44eb_1 : Rule :=
  ⟨"加强产业工人队伍建设，激励产业工人建功立业，维护产业工人合法权益，推动经济社会高质量发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_e801fdbc44eb_1 (e : Point → Fact) :
    review check_e801fdbc44eb_1 e = .consistent ↔
    e (.aim check_e801fdbc44eb_1.purpose) = .yes ∧ e (.localFacts check_e801fdbc44eb_1.locality) = .yes ∧
    (∀ s ∈ check_e801fdbc44eb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e801fdbc44eb_1.general, e (.general s) = .yes) :=
  consistent_iff check_e801fdbc44eb_1 e
example : tests check_e801fdbc44eb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第一条（节选）　为了规范价格行为，维护市场价格秩序，保护消费者和经营者的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_236e3f1c5b66_1 : Rule :=
  ⟨"规范价格行为，维护市场价格秩序，保护消费者和经营者的合法权益", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_236e3f1c5b66_1 (e : Point → Fact) :
    review check_236e3f1c5b66_1 e = .consistent ↔
    e (.aim check_236e3f1c5b66_1.purpose) = .yes ∧ e (.localFacts check_236e3f1c5b66_1.locality) = .yes ∧
    (∀ s ∈ check_236e3f1c5b66_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_236e3f1c5b66_1.general, e (.general s) = .yes) :=
  consistent_iff check_236e3f1c5b66_1 e
example : tests check_236e3f1c5b66_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第一条（节选）　为了规范养犬行为，保障人身安全和健康，维护市容环境卫生，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6c7afb5ef876_1 : Rule :=
  ⟨"规范养犬行为，保障人身安全和健康，维护市容环境卫生", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_6c7afb5ef876_1 (e : Point → Fact) :
    review check_6c7afb5ef876_1 e = .consistent ↔
    e (.aim check_6c7afb5ef876_1.purpose) = .yes ∧ e (.localFacts check_6c7afb5ef876_1.locality) = .yes ∧
    (∀ s ∈ check_6c7afb5ef876_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c7afb5ef876_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c7afb5ef876_1 e
example : tests check_6c7afb5ef876_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第一条（节选）　为了推动品牌建设，实施品牌强市战略，大力发展新质生产力，引领经济社会高质量发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c76aa3e69189_1 : Rule :=
  ⟨"推动品牌建设，实施品牌强市战略，大力发展新质生产力，引领经济社会高质量发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_c76aa3e69189_1 (e : Point → Fact) :
    review check_c76aa3e69189_1 e = .consistent ↔
    e (.aim check_c76aa3e69189_1.purpose) = .yes ∧ e (.localFacts check_c76aa3e69189_1.locality) = .yes ∧
    (∀ s ∈ check_c76aa3e69189_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c76aa3e69189_1.general, e (.general s) = .yes) :=
  consistent_iff check_c76aa3e69189_1 e
example : tests check_c76aa3e69189_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第一条（节选）　为了规范房地产开发经营行为，维护房地产开发经营活动当事人的合法权益，促进房地产业持续健康发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3758a3a7b6e2_1 : Rule :=
  ⟨"规范房地产开发经营行为，维护房地产开发经营活动当事人的合法权益，促进房地产业持续健康发展", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_3758a3a7b6e2_1 (e : Point → Fact) :
    review check_3758a3a7b6e2_1 e = .consistent ↔
    e (.aim check_3758a3a7b6e2_1.purpose) = .yes ∧ e (.localFacts check_3758a3a7b6e2_1.locality) = .yes ∧
    (∀ s ∈ check_3758a3a7b6e2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3758a3a7b6e2_1.general, e (.general s) = .yes) :=
  consistent_iff check_3758a3a7b6e2_1 e
example : tests check_3758a3a7b6e2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第一条（节选）　为了加强城市风貌保护，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f8e0212388ad_1 : Rule :=
  ⟨"加强城市风貌保护", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_f8e0212388ad_1 (e : Point → Fact) :
    review check_f8e0212388ad_1 e = .consistent ↔
    e (.aim check_f8e0212388ad_1.purpose) = .yes ∧ e (.localFacts check_f8e0212388ad_1.locality) = .yes ∧
    (∀ s ∈ check_f8e0212388ad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f8e0212388ad_1.general, e (.general s) = .yes) :=
  consistent_iff check_f8e0212388ad_1 e
example : tests check_f8e0212388ad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第一条（节选）　为了规范客运出租汽车经营行为，维护客运出租汽车市场秩序，保障营运安全和各方当事人的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ad6801cd932a_1 : Rule :=
  ⟨"规范客运出租汽车经营行为，维护客运出租汽车市场秩序，保障营运安全和各方当事人的合法权益", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ad6801cd932a_1 (e : Point → Fact) :
    review check_ad6801cd932a_1 e = .consistent ↔
    e (.aim check_ad6801cd932a_1.purpose) = .yes ∧ e (.localFacts check_ad6801cd932a_1.locality) = .yes ∧
    (∀ s ∈ check_ad6801cd932a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ad6801cd932a_1.general, e (.general s) = .yes) :=
  consistent_iff check_ad6801cd932a_1 e
example : tests check_ad6801cd932a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第一条（节选）　为了加强教育督导工作，保证教育法律、法规、规章和国家教育方针政策的贯彻执行，落实立德树人根本任务，推动教育优先发展和高质量发展，促进教育公平，培养德智体美劳全面发展的社会主义建设者和接班人，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b1ab4f580d0f_1 : Rule :=
  ⟨"加强教育督导工作，保证教育法律、法规、规章和国家教育方针政策的贯彻执行，落实立德树人根本任务，推动教育优先发展和高质量发展，促进教育公平，培养德智体美劳全面发展的社会主义建设者和接班人", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b1ab4f580d0f_1 (e : Point → Fact) :
    review check_b1ab4f580d0f_1 e = .consistent ↔
    e (.aim check_b1ab4f580d0f_1.purpose) = .yes ∧ e (.localFacts check_b1ab4f580d0f_1.locality) = .yes ∧
    (∀ s ∈ check_b1ab4f580d0f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b1ab4f580d0f_1.general, e (.general s) = .yes) :=
  consistent_iff check_b1ab4f580d0f_1 e
example : tests check_b1ab4f580d0f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第一条（节选）　为了弘扬社会主义核心价值观，促进文明行为，推动社会进步，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4d9f38e8a458_1 : Rule :=
  ⟨"弘扬社会主义核心价值观，促进文明行为，推动社会进步", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_4d9f38e8a458_1 (e : Point → Fact) :
    review check_4d9f38e8a458_1 e = .consistent ↔
    e (.aim check_4d9f38e8a458_1.purpose) = .yes ∧ e (.localFacts check_4d9f38e8a458_1.locality) = .yes ∧
    (∀ s ∈ check_4d9f38e8a458_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4d9f38e8a458_1.general, e (.general s) = .yes) :=
  consistent_iff check_4d9f38e8a458_1 e
example : tests check_4d9f38e8a458_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_99d386e0fb91_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_99d386e0fb91_1 (e : Point → Fact) :
    review check_99d386e0fb91_1 e = .consistent ↔
    e (.aim check_99d386e0fb91_1.purpose) = .yes ∧ e (.localFacts check_99d386e0fb91_1.locality) = .yes ∧
    (∀ s ∈ check_99d386e0fb91_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_99d386e0fb91_1.general, e (.general s) = .yes) :=
  consistent_iff check_99d386e0fb91_1 e
example : tests check_99d386e0fb91_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第一条（节选）　为了加强民用建筑节能管理，降低民用建筑使用过程中的能源消耗，提高能源利用效率，根据《中华人民共和国节约能源法》、《民用建筑节能条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f571ba7bf12b_1 : Rule :=
  ⟨"加强民用建筑节能管理，降低民用建筑使用过程中的能源消耗，提高能源利用效率", ["中华人民共和国节约能源法", "民用建筑节能条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_f571ba7bf12b_1 (e : Point → Fact) :
    review check_f571ba7bf12b_1 e = .consistent ↔
    e (.aim check_f571ba7bf12b_1.purpose) = .yes ∧ e (.localFacts check_f571ba7bf12b_1.locality) = .yes ∧
    (∀ s ∈ check_f571ba7bf12b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f571ba7bf12b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f571ba7bf12b_1 e
example : tests check_f571ba7bf12b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第一条（节选）　为了深入实施创新驱动发展战略，以科技创新推动产业创新，加快发展新质生产力，促进经济社会高质量发展，根据《中华人民共和国科学技术进步法》《中华人民共和国促进科技成果转化法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ab0717cf7995_1 : Rule :=
  ⟨"深入实施创新驱动发展战略，以科技创新推动产业创新，加快发展新质生产力，促进经济社会高质量发展", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_ab0717cf7995_1 (e : Point → Fact) :
    review check_ab0717cf7995_1 e = .consistent ↔
    e (.aim check_ab0717cf7995_1.purpose) = .yes ∧ e (.localFacts check_ab0717cf7995_1.locality) = .yes ∧
    (∀ s ∈ check_ab0717cf7995_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab0717cf7995_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab0717cf7995_1 e
example : tests check_ab0717cf7995_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第一条（节选）　为了保护胶州湾的环境和资源，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d42550b1628a_1 : Rule :=
  ⟨"保护胶州湾的环境和资源", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d42550b1628a_1 (e : Point → Fact) :
    review check_d42550b1628a_1 e = .consistent ↔
    e (.aim check_d42550b1628a_1.purpose) = .yes ∧ e (.localFacts check_d42550b1628a_1.locality) = .yes ∧
    (∀ s ∈ check_d42550b1628a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d42550b1628a_1.general, e (.general s) = .yes) :=
  consistent_iff check_d42550b1628a_1 e
example : tests check_d42550b1628a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第一条（节选）　为了加强对预算的审查监督，规范预算、决算行为，强化预算约束，推动全面实施绩效管理，保障经济和社会各项事业持续健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b6efe121ab1a_1 : Rule :=
  ⟨"加强对预算的审查监督，规范预算、决算行为，强化预算约束，推动全面实施绩效管理，保障经济和社会各项事业持续健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_b6efe121ab1a_1 (e : Point → Fact) :
    review check_b6efe121ab1a_1 e = .consistent ↔
    e (.aim check_b6efe121ab1a_1.purpose) = .yes ∧ e (.localFacts check_b6efe121ab1a_1.locality) = .yes ∧
    (∀ s ∈ check_b6efe121ab1a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b6efe121ab1a_1.general, e (.general s) = .yes) :=
  consistent_iff check_b6efe121ab1a_1 e
example : tests check_b6efe121ab1a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
