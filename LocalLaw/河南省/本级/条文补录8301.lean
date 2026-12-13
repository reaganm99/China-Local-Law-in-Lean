import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第一条（节选）　为了全面推进事业单位改革发展，重塑事业单位职能体系，优化布局结构，完善制度机制，提高服务保障水平，促进经济社会高质量发展，根据法律、行政法规有关规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c5bf98457382_1 : Rule :=
  ⟨"全面推进事业单位改革发展，重塑事业单位职能体系，优化布局结构，完善制度机制，提高服务保障水平，促进经济社会高质量发展", [], some "法律、行政法规有关规定", "结合本省实际"⟩
theorem rule_c5bf98457382_1 (e : Point → Fact) :
    review check_c5bf98457382_1 e = .consistent ↔
    e (.aim check_c5bf98457382_1.purpose) = .yes ∧ e (.localFacts check_c5bf98457382_1.locality) = .yes ∧
    (∀ s ∈ check_c5bf98457382_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c5bf98457382_1.general, e (.general s) = .yes) :=
  consistent_iff check_c5bf98457382_1 e
example : tests check_c5bf98457382_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第一条（节选）　为了加强价格监督检查，维护价格秩序，规范价格行为，保护生产者、经营者、消费者的合法权益，保障社会主义市场经济健康发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_36cc2c82e290_1 : Rule :=
  ⟨"加强价格监督检查，维护价格秩序，规范价格行为，保护生产者、经营者、消费者的合法权益，保障社会主义市场经济健康发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_36cc2c82e290_1 (e : Point → Fact) :
    review check_36cc2c82e290_1 e = .consistent ↔
    e (.aim check_36cc2c82e290_1.purpose) = .yes ∧ e (.localFacts check_36cc2c82e290_1.locality) = .yes ∧
    (∀ s ∈ check_36cc2c82e290_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_36cc2c82e290_1.general, e (.general s) = .yes) :=
  consistent_iff check_36cc2c82e290_1 e
example : tests check_36cc2c82e290_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文节选
第一条（节选）　为了规范企业工资集体协商行为，维护职工和企业双方的合法权益，促进劳动关系的和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1cd99d1303c2_1 : Rule :=
  ⟨"规范企业工资集体协商行为，维护职工和企业双方的合法权益，促进劳动关系的和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_1cd99d1303c2_1 (e : Point → Fact) :
    review check_1cd99d1303c2_1 e = .consistent ↔
    e (.aim check_1cd99d1303c2_1.purpose) = .yes ∧ e (.localFacts check_1cd99d1303c2_1.locality) = .yes ∧
    (∀ s ∈ check_1cd99d1303c2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1cd99d1303c2_1.general, e (.general s) = .yes) :=
  consistent_iff check_1cd99d1303c2_1 e
example : tests check_1cd99d1303c2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第一条（节选）　为了保护职工和企业的合法权益，规范集体合同双方行为，协调劳动关系，促进企业发展，根据《中华人民共和国劳动法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7badb2e6bccf_1 : Rule :=
  ⟨"保护职工和企业的合法权益，规范集体合同双方行为，协调劳动关系，促进企业发展", ["中华人民共和国劳动法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_7badb2e6bccf_1 (e : Point → Fact) :
    review check_7badb2e6bccf_1 e = .consistent ↔
    e (.aim check_7badb2e6bccf_1.purpose) = .yes ∧ e (.localFacts check_7badb2e6bccf_1.locality) = .yes ∧
    (∀ s ∈ check_7badb2e6bccf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7badb2e6bccf_1.general, e (.general s) = .yes) :=
  consistent_iff check_7badb2e6bccf_1 e
example : tests check_7badb2e6bccf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第一条（节选）　为规范供用电行为，维护供用电秩序，保障供用电安全和社会公共利益，保护用电人和供电企业的合法权益，促进经济社会发展，根据《中华人民共和国电力法》等有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_257d9f1ff3e6_1 : Rule :=
  ⟨"规范供用电行为，维护供用电秩序，保障供用电安全和社会公共利益，保护用电人和供电企业的合法权益，促进经济社会发展", ["中华人民共和国电力法"], some "等有关法律、法规的规定", "结合本省实际"⟩
theorem rule_257d9f1ff3e6_1 (e : Point → Fact) :
    review check_257d9f1ff3e6_1 e = .consistent ↔
    e (.aim check_257d9f1ff3e6_1.purpose) = .yes ∧ e (.localFacts check_257d9f1ff3e6_1.locality) = .yes ∧
    (∀ s ∈ check_257d9f1ff3e6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_257d9f1ff3e6_1.general, e (.general s) = .yes) :=
  consistent_iff check_257d9f1ff3e6_1 e
example : tests check_257d9f1ff3e6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第一条（节选）　为了规范供销合作社的组织和行为，维护供销合作社及其社员的合法权益，实现供销合作社高质量发展、高效能治理，推进农业强省建设，服务乡村全面振兴和农业农村现代化，根据《中华人民共和国民法典》、《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_c61d383ebe2d_1 : Rule :=
  ⟨"规范供销合作社的组织和行为，维护供销合作社及其社员的合法权益，实现供销合作社高质量发展、高效能治理，推进农业强省建设，服务乡村全面振兴和农业农村现代化", ["中华人民共和国民法典", "中华人民共和国乡村振兴促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_c61d383ebe2d_1 (e : Point → Fact) :
    review check_c61d383ebe2d_1 e = .consistent ↔
    e (.aim check_c61d383ebe2d_1.purpose) = .yes ∧ e (.localFacts check_c61d383ebe2d_1.locality) = .yes ∧
    (∀ s ∈ check_c61d383ebe2d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c61d383ebe2d_1.general, e (.general s) = .yes) :=
  consistent_iff check_c61d383ebe2d_1 e
example : tests check_c61d383ebe2d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第一条（节选）　为了规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社的高质量发展，保护农民专业合作社及其成员的合法权益，推进乡村全面振兴，加快建设农业强省，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7d6005b5c16f_1 : Rule :=
  ⟨"规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社的高质量发展，保护农民专业合作社及其成员的合法权益，推进乡村全面振兴，加快建设农业强省", ["中华人民共和国农民专业合作社法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_7d6005b5c16f_1 (e : Point → Fact) :
    review check_7d6005b5c16f_1 e = .consistent ↔
    e (.aim check_7d6005b5c16f_1.purpose) = .yes ∧ e (.localFacts check_7d6005b5c16f_1.locality) = .yes ∧
    (∀ s ∈ check_7d6005b5c16f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7d6005b5c16f_1.general, e (.general s) = .yes) :=
  consistent_iff check_7d6005b5c16f_1 e
example : tests check_7d6005b5c16f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第一条（节选）　为了保护劳动者的合法权益，规范劳动保障行政执法行为，促进经济发展和社会稳定，根据《中华人民共和国劳动法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_693524add130_1 : Rule :=
  ⟨"保护劳动者的合法权益，规范劳动保障行政执法行为，促进经济发展和社会稳定", ["中华人民共和国劳动法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_693524add130_1 (e : Point → Fact) :
    review check_693524add130_1 e = .consistent ↔
    e (.aim check_693524add130_1.purpose) = .yes ∧ e (.localFacts check_693524add130_1.locality) = .yes ∧
    (∀ s ∈ check_693524add130_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_693524add130_1.general, e (.general s) = .yes) :=
  consistent_iff check_693524add130_1 e
example : tests check_693524add130_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第一条（节选）　为了加强历史文化名城的保护，根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_053fc9e6f8cb_1 : Rule :=
  ⟨"加强历史文化名城的保护", ["中华人民共和国文物保护法", "中华人民共和国城乡规划法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_053fc9e6f8cb_1 (e : Point → Fact) :
    review check_053fc9e6f8cb_1 e = .consistent ↔
    e (.aim check_053fc9e6f8cb_1.purpose) = .yes ∧ e (.localFacts check_053fc9e6f8cb_1.locality) = .yes ∧
    (∀ s ∈ check_053fc9e6f8cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_053fc9e6f8cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_053fc9e6f8cb_1 e
example : tests check_053fc9e6f8cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第一条（节选）　为了保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，根据《中华人民共和国反不正当竞争法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3f887d66067d_1 : Rule :=
  ⟨"保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益", ["中华人民共和国反不正当竞争法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_3f887d66067d_1 (e : Point → Fact) :
    review check_3f887d66067d_1 e = .consistent ↔
    e (.aim check_3f887d66067d_1.purpose) = .yes ∧ e (.localFacts check_3f887d66067d_1.locality) = .yes ∧
    (∀ s ∈ check_3f887d66067d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3f887d66067d_1.general, e (.general s) = .yes) :=
  consistent_iff check_3f887d66067d_1 e
example : tests check_3f887d66067d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第一条（节选）　为了规范全省发展规划的制定，保障发展规划的实施，发挥发展规划战略导向作用，强化各级各类规划的衔接协调，统筹推进高质量发展和高效能治理，根据《中华人民共和国国家发展规划法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d8803f276de1_1 : Rule :=
  ⟨"规范全省发展规划的制定，保障发展规划的实施，发挥发展规划战略导向作用，强化各级各类规划的衔接协调，统筹推进高质量发展和高效能治理", ["中华人民共和国国家发展规划法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_d8803f276de1_1 (e : Point → Fact) :
    review check_d8803f276de1_1 e = .consistent ↔
    e (.aim check_d8803f276de1_1.purpose) = .yes ∧ e (.localFacts check_d8803f276de1_1.locality) = .yes ∧
    (∀ s ∈ check_d8803f276de1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d8803f276de1_1.general, e (.general s) = .yes) :=
  consistent_iff check_d8803f276de1_1 e
example : tests check_d8803f276de1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d4546a37067f
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合我省实际，制定本办法。
制定目的与具名依据核对
-/
def check_31696aa1c56c_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合我省实际"⟩
theorem rule_31696aa1c56c_1 (e : Point → Fact) :
    review check_31696aa1c56c_1 e = .consistent ↔
    e (.aim check_31696aa1c56c_1.purpose) = .yes ∧ e (.localFacts check_31696aa1c56c_1.locality) = .yes ∧
    (∀ s ∈ check_31696aa1c56c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_31696aa1c56c_1.general, e (.general s) = .yes) :=
  consistent_iff check_31696aa1c56c_1 e
example : tests check_31696aa1c56c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第一条（节选）　为了保障土地管理法律、法规的实施，加强土地监察工作，依法查处土地违法行为，根据《中华人民共和国土地管理法》及有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_da4667a964d0_1 : Rule :=
  ⟨"保障土地管理法律、法规的实施，加强土地监察工作，依法查处土地违法行为", ["中华人民共和国土地管理法"], some "及有关法律、法规的规定", "结合本省实际"⟩
theorem rule_da4667a964d0_1 (e : Point → Fact) :
    review check_da4667a964d0_1 e = .consistent ↔
    e (.aim check_da4667a964d0_1.purpose) = .yes ∧ e (.localFacts check_da4667a964d0_1.locality) = .yes ∧
    (∀ s ∈ check_da4667a964d0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_da4667a964d0_1.general, e (.general s) = .yes) :=
  consistent_iff check_da4667a964d0_1 e
example : tests check_da4667a964d0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第一条（节选）　为了扶持和引导乡镇企业持续健康发展，保护乡镇企业的合法权益，规范乡镇企业行为，繁荣农村经济，推进农业和农村现代化，根据《中华人民共和国乡镇企业法》和有关法律、法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_40d2b33f9872_1 : Rule :=
  ⟨"扶持和引导乡镇企业持续健康发展，保护乡镇企业的合法权益，规范乡镇企业行为，繁荣农村经济，推进农业和农村现代化", ["中华人民共和国乡镇企业法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_40d2b33f9872_1 (e : Point → Fact) :
    review check_40d2b33f9872_1 e = .consistent ↔
    e (.aim check_40d2b33f9872_1.purpose) = .yes ∧ e (.localFacts check_40d2b33f9872_1.locality) = .yes ∧
    (∀ s ∈ check_40d2b33f9872_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_40d2b33f9872_1.general, e (.general s) = .yes) :=
  consistent_iff check_40d2b33f9872_1 e
example : tests check_40d2b33f9872_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第一条（节选）　为了保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_f1c7849e8b92_1 : Rule :=
  ⟨"保证本省地方各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等法律", "结合本省实际"⟩
theorem rule_f1c7849e8b92_1 (e : Point → Fact) :
    review check_f1c7849e8b92_1 e = .consistent ↔
    e (.aim check_f1c7849e8b92_1.purpose) = .yes ∧ e (.localFacts check_f1c7849e8b92_1.locality) = .yes ∧
    (∀ s ∈ check_f1c7849e8b92_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f1c7849e8b92_1.general, e (.general s) = .yes) :=
  consistent_iff check_f1c7849e8b92_1 e
example : tests check_f1c7849e8b92_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第一条（节选）　为了健全基层群众自治制度，由城市居民依法办理自己的事情，发展基层民主，维护居民的合法权益，推进基层治理体系和治理能力现代化，根据《中华人民共和国城市居民委员会组织法》等法律，结合本省实际情况，制定本办法。
制定目的与混合依据核对
-/
def check_d2dd28b37cc8_1 : Rule :=
  ⟨"健全基层群众自治制度，由城市居民依法办理自己的事情，发展基层民主，维护居民的合法权益，推进基层治理体系和治理能力现代化", ["中华人民共和国城市居民委员会组织法"], some "等法律", "结合本省实际情况"⟩
theorem rule_d2dd28b37cc8_1 (e : Point → Fact) :
    review check_d2dd28b37cc8_1 e = .consistent ↔
    e (.aim check_d2dd28b37cc8_1.purpose) = .yes ∧ e (.localFacts check_d2dd28b37cc8_1.locality) = .yes ∧
    (∀ s ∈ check_d2dd28b37cc8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d2dd28b37cc8_1.general, e (.general s) = .yes) :=
  consistent_iff check_d2dd28b37cc8_1 e
example : tests check_d2dd28b37cc8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权利和利益，根据《中华人民共和国归侨侨眷权益保护法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_89606e9ec8ea_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权利和利益", ["中华人民共和国归侨侨眷权益保护法"], none, "结合本省实际"⟩
theorem rule_89606e9ec8ea_1 (e : Point → Fact) :
    review check_89606e9ec8ea_1 e = .consistent ↔
    e (.aim check_89606e9ec8ea_1.purpose) = .yes ∧ e (.localFacts check_89606e9ec8ea_1.locality) = .yes ∧
    (∀ s ∈ check_89606e9ec8ea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_89606e9ec8ea_1.general, e (.general s) = .yes) :=
  consistent_iff check_89606e9ec8ea_1 e
example : tests check_89606e9ec8ea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第一条（节选）　为了健全基层群众自治制度，由村民依法办理自己的事情，发展基层民主，维护村民的合法权益，促进乡村全面振兴，推进基层治理体系和治理能力现代化，根据《中华人民共和国村民委员会组织法》等法律，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_d0c5150030bb_1 : Rule :=
  ⟨"健全基层群众自治制度，由村民依法办理自己的事情，发展基层民主，维护村民的合法权益，促进乡村全面振兴，推进基层治理体系和治理能力现代化", ["中华人民共和国村民委员会组织法"], some "等法律", "结合本省实际"⟩
theorem rule_d0c5150030bb_1 (e : Point → Fact) :
    review check_d0c5150030bb_1 e = .consistent ↔
    e (.aim check_d0c5150030bb_1.purpose) = .yes ∧ e (.localFacts check_d0c5150030bb_1.locality) = .yes ∧
    (∀ s ∈ check_d0c5150030bb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d0c5150030bb_1.general, e (.general s) = .yes) :=
  consistent_iff check_d0c5150030bb_1 e
example : tests check_d0c5150030bb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第一条（节选）　为了加强黄河流域生态环境保护，保障黄河安澜，推进水资源节约集约利用，推动高质量发展，保护传承弘扬黄河文化，促进人与自然和谐共生，让黄河成为造福人民的幸福河，根据《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》等有关法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_4cc19201a494_1 : Rule :=
  ⟨"加强黄河流域生态环境保护，保障黄河安澜，推进水资源节约集约利用，推动高质量发展，保护传承弘扬黄河文化，促进人与自然和谐共生，让黄河成为造福人民的幸福河", ["中华人民共和国生态环境法典", "中华人民共和国黄河保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_4cc19201a494_1 (e : Point → Fact) :
    review check_4cc19201a494_1 e = .consistent ↔
    e (.aim check_4cc19201a494_1.purpose) = .yes ∧ e (.localFacts check_4cc19201a494_1.locality) = .yes ∧
    (∀ s ∈ check_4cc19201a494_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4cc19201a494_1.general, e (.general s) = .yes) :=
  consistent_iff check_4cc19201a494_1 e
example : tests check_4cc19201a494_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第一条（节选）　为了规范扶贫开发工作，提高扶贫开发的效益，加快贫困地区经济社会发展，全面建成小康社会，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_67d22869f36d_1 : Rule :=
  ⟨"规范扶贫开发工作，提高扶贫开发的效益，加快贫困地区经济社会发展，全面建成小康社会", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_67d22869f36d_1 (e : Point → Fact) :
    review check_67d22869f36d_1 e = .consistent ↔
    e (.aim check_67d22869f36d_1.purpose) = .yes ∧ e (.localFacts check_67d22869f36d_1.locality) = .yes ∧
    (∀ s ∈ check_67d22869f36d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67d22869f36d_1.general, e (.general s) = .yes) :=
  consistent_iff check_67d22869f36d_1 e
example : tests check_67d22869f36d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第一条（节选）　为了加强对政府投资建设项目的审计监督，规范政府投资行为，提高投资效益，促进廉政建设，根据《中华人民共和国审计法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_53c7c4463d2e_1 : Rule :=
  ⟨"加强对政府投资建设项目的审计监督，规范政府投资行为，提高投资效益，促进廉政建设", ["中华人民共和国审计法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_53c7c4463d2e_1 (e : Point → Fact) :
    review check_53c7c4463d2e_1 e = .consistent ↔
    e (.aim check_53c7c4463d2e_1.purpose) = .yes ∧ e (.localFacts check_53c7c4463d2e_1.locality) = .yes ∧
    (∀ s ∈ check_53c7c4463d2e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_53c7c4463d2e_1.general, e (.general s) = .yes) :=
  consistent_iff check_53c7c4463d2e_1 e
example : tests check_53c7c4463d2e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第一条（节选）　为加强政府非税收入管理，规范政府非税收入分配行为，增强政府宏观调控和公共服务能力，保护公民、法人和其他组织的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_f9862573d194_1 : Rule :=
  ⟨"加强政府非税收入管理，规范政府非税收入分配行为，增强政府宏观调控和公共服务能力，保护公民、法人和其他组织的合法权益", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_f9862573d194_1 (e : Point → Fact) :
    review check_f9862573d194_1 e = .consistent ↔
    e (.aim check_f9862573d194_1.purpose) = .yes ∧ e (.localFacts check_f9862573d194_1.locality) = .yes ∧
    (∀ s ∈ check_f9862573d194_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f9862573d194_1.general, e (.general s) = .yes) :=
  consistent_iff check_f9862573d194_1 e
example : tests check_f9862573d194_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第一条（节选）　为了治理货物运输车辆超限超载，保障公路完好、安全和畅通，保护人民群众生命财产安全，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《中华人民共和国道路运输条例》《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_980af972a570_1 : Rule :=
  ⟨"治理货物运输车辆超限超载，保障公路完好、安全和畅通，保护人民群众生命财产安全", ["中华人民共和国公路法", "中华人民共和国道路交通安全法", "中华人民共和国道路运输条例", "公路安全保护条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_980af972a570_1 (e : Point → Fact) :
    review check_980af972a570_1 e = .consistent ↔
    e (.aim check_980af972a570_1.purpose) = .yes ∧ e (.localFacts check_980af972a570_1.locality) = .yes ∧
    (∀ s ∈ check_980af972a570_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_980af972a570_1.general, e (.general s) = .yes) :=
  consistent_iff check_980af972a570_1 e
example : tests check_980af972a570_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，加强统计监督，发挥统计在服务经济社会高质量发展中的重要作用，根据《中华人民共和国统计法》等有关法律、法规规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_13b32714f667_1 : Rule :=
  ⟨"科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，加强统计监督，发挥统计在服务经济社会高质量发展中的重要作用", ["中华人民共和国统计法"], some "等有关法律、法规规定", "结合本省实际"⟩
theorem rule_13b32714f667_1 (e : Point → Fact) :
    review check_13b32714f667_1 e = .consistent ↔
    e (.aim check_13b32714f667_1.purpose) = .yes ∧ e (.localFacts check_13b32714f667_1.locality) = .yes ∧
    (∀ s ∈ check_13b32714f667_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_13b32714f667_1.general, e (.general s) = .yes) :=
  consistent_iff check_13b32714f667_1 e
example : tests check_13b32714f667_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第一条（节选）　为了贯彻绿色发展理念，促进建筑高质量发展，规范绿色建筑活动，节约资源，建设高品质绿色建筑，转变城乡建设发展方式，推进城乡建设领域碳达峰、碳中和，改善人居环境，根据《中华人民共和国建筑法》《中华人民共和国节约能源法》《民用建筑节能条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_9e22f5844bb1_1 : Rule :=
  ⟨"贯彻绿色发展理念，促进建筑高质量发展，规范绿色建筑活动，节约资源，建设高品质绿色建筑，转变城乡建设发展方式，推进城乡建设领域碳达峰、碳中和，改善人居环境", ["中华人民共和国建筑法", "中华人民共和国节约能源法", "民用建筑节能条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_9e22f5844bb1_1 (e : Point → Fact) :
    review check_9e22f5844bb1_1 e = .consistent ↔
    e (.aim check_9e22f5844bb1_1.purpose) = .yes ∧ e (.localFacts check_9e22f5844bb1_1.locality) = .yes ∧
    (∀ s ∈ check_9e22f5844bb1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9e22f5844bb1_1.general, e (.general s) = .yes) :=
  consistent_iff check_9e22f5844bb1_1 e
example : tests check_9e22f5844bb1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第一条（节选）　为了推动职业教育高质量发展，提高劳动者素质和技术技能水平，培养高素质技术技能人才，促进就业创业，建设教育强省、人力资源强省和技能型社会，推进经济社会高质量发展，根据《中华人民共和国职业教育法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_c0c90a627d25_1 : Rule :=
  ⟨"推动职业教育高质量发展，提高劳动者素质和技术技能水平，培养高素质技术技能人才，促进就业创业，建设教育强省、人力资源强省和技能型社会，推进经济社会高质量发展", ["中华人民共和国职业教育法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_c0c90a627d25_1 (e : Point → Fact) :
    review check_c0c90a627d25_1 e = .consistent ↔
    e (.aim check_c0c90a627d25_1.purpose) = .yes ∧ e (.localFacts check_c0c90a627d25_1.locality) = .yes ∧
    (∀ s ∈ check_c0c90a627d25_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c0c90a627d25_1.general, e (.general s) = .yes) :=
  consistent_iff check_c0c90a627d25_1 e
example : tests check_c0c90a627d25_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第一条（节选）　为了规范行政执法行为，加强行政执法监督，保护公民、法人和其他组织的合法权益，推进依法行政，建设法治政府，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_65b80b004d44_1 : Rule :=
  ⟨"规范行政执法行为，加强行政执法监督，保护公民、法人和其他组织的合法权益，推进依法行政，建设法治政府", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_65b80b004d44_1 (e : Point → Fact) :
    review check_65b80b004d44_1 e = .consistent ↔
    e (.aim check_65b80b004d44_1.purpose) = .yes ∧ e (.localFacts check_65b80b004d44_1.locality) = .yes ∧
    (∀ s ∈ check_65b80b004d44_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_65b80b004d44_1.general, e (.general s) = .yes) :=
  consistent_iff check_65b80b004d44_1 e
example : tests check_65b80b004d44_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬社会正气，鼓励见义勇为，保障见义勇为人员合法权益，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_2ddc3bb664dd_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，弘扬社会正气，鼓励见义勇为，保障见义勇为人员合法权益", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_2ddc3bb664dd_1 (e : Point → Fact) :
    review check_2ddc3bb664dd_1 e = .consistent ↔
    e (.aim check_2ddc3bb664dd_1.purpose) = .yes ∧ e (.localFacts check_2ddc3bb664dd_1.locality) = .yes ∧
    (∀ s ∈ check_2ddc3bb664dd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2ddc3bb664dd_1.general, e (.general s) = .yes) :=
  consistent_iff check_2ddc3bb664dd_1 e
example : tests check_2ddc3bb664dd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第一条（节选）　为了维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业高质量发展，积极融入服务全国统一大市场，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路运输条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_aaf8dcfed04b_1 : Rule :=
  ⟨"维护道路运输市场秩序，保障道路运输安全，保护道路运输有关各方当事人的合法权益，促进道路运输业高质量发展，积极融入服务全国统一大市场", ["中华人民共和国道路交通安全法", "中华人民共和国道路运输条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_aaf8dcfed04b_1 (e : Point → Fact) :
    review check_aaf8dcfed04b_1 e = .consistent ↔
    e (.aim check_aaf8dcfed04b_1.purpose) = .yes ∧ e (.localFacts check_aaf8dcfed04b_1.locality) = .yes ∧
    (∀ s ∈ check_aaf8dcfed04b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aaf8dcfed04b_1.general, e (.general s) = .yes) :=
  consistent_iff check_aaf8dcfed04b_1 e
example : tests check_aaf8dcfed04b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第一条（节选）　为了促进革命老区振兴发展，弘扬革命老区精神，传承红色基因，把革命老区建设得更好，让老区人民过上更好生活，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_55b46a71c163_1 : Rule :=
  ⟨"促进革命老区振兴发展，弘扬革命老区精神，传承红色基因，把革命老区建设得更好，让老区人民过上更好生活", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_55b46a71c163_1 (e : Point → Fact) :
    review check_55b46a71c163_1 e = .consistent ↔
    e (.aim check_55b46a71c163_1.purpose) = .yes ∧ e (.localFacts check_55b46a71c163_1.locality) = .yes ∧
    (∀ s ∈ check_55b46a71c163_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_55b46a71c163_1.general, e (.general s) = .yes) :=
  consistent_iff check_55b46a71c163_1 e
example : tests check_55b46a71c163_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第一条（节选）　为了加强对预算的审查监督，强化预算约束，增强监督实效，实施全面规范、公开透明的预算制度，保障经济社会的健康发展，根据《中华人民共和国预算法》《中华人民共和国审计法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cf2a0aa1c7dd_1 : Rule :=
  ⟨"加强对预算的审查监督，强化预算约束，增强监督实效，实施全面规范、公开透明的预算制度，保障经济社会的健康发展", ["中华人民共和国预算法", "中华人民共和国审计法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_cf2a0aa1c7dd_1 (e : Point → Fact) :
    review check_cf2a0aa1c7dd_1 e = .consistent ↔
    e (.aim check_cf2a0aa1c7dd_1.purpose) = .yes ∧ e (.localFacts check_cf2a0aa1c7dd_1.locality) = .yes ∧
    (∀ s ∈ check_cf2a0aa1c7dd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cf2a0aa1c7dd_1.general, e (.general s) = .yes) :=
  consistent_iff check_cf2a0aa1c7dd_1 e
example : tests check_cf2a0aa1c7dd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第一条（节选）　为了规范食品小作坊、小经营店和小摊点的生产经营行为，加强食品安全管理，保障公众健康和生命安全，根据《中华人民共和国食品安全法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a3d89c95c867_1 : Rule :=
  ⟨"规范食品小作坊、小经营店和小摊点的生产经营行为，加强食品安全管理，保障公众健康和生命安全", ["中华人民共和国食品安全法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_a3d89c95c867_1 (e : Point → Fact) :
    review check_a3d89c95c867_1 e = .consistent ↔
    e (.aim check_a3d89c95c867_1.purpose) = .yes ∧ e (.localFacts check_a3d89c95c867_1.locality) = .yes ∧
    (∀ s ∈ check_a3d89c95c867_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a3d89c95c867_1.general, e (.general s) = .yes) :=
  consistent_iff check_a3d89c95c867_1 e
example : tests check_a3d89c95c867_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
