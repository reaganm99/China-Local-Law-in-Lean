import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第一条（节选）　为了规范企业工资集体协商行为，维护职工和企业合法权益，促进劳动关系和谐稳定，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2e4dd505878b_1 : Rule :=
  ⟨"规范企业工资集体协商行为，维护职工和企业合法权益，促进劳动关系和谐稳定", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_2e4dd505878b_1 (e : Point → Fact) :
    review check_2e4dd505878b_1 e = .consistent ↔
    e (.aim check_2e4dd505878b_1.purpose) = .yes ∧ e (.localFacts check_2e4dd505878b_1.locality) = .yes ∧
    (∀ s ∈ check_2e4dd505878b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2e4dd505878b_1.general, e (.general s) = .yes) :=
  consistent_iff check_2e4dd505878b_1 e
example : tests check_2e4dd505878b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，推动中小企业创业创新创造，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a8c0584e3717_1 : Rule :=
  ⟨"优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，推动中小企业创业创新创造", ["中华人民共和国中小企业促进法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a8c0584e3717_1 (e : Point → Fact) :
    review check_a8c0584e3717_1 e = .consistent ↔
    e (.aim check_a8c0584e3717_1.purpose) = .yes ∧ e (.localFacts check_a8c0584e3717_1.locality) = .yes ∧
    (∀ s ∈ check_a8c0584e3717_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a8c0584e3717_1.general, e (.general s) = .yes) :=
  consistent_iff check_a8c0584e3717_1 e
example : tests check_a8c0584e3717_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第一条（节选）　为了加强可可西里自然遗产地保护，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a5cdea476cfb_1 : Rule :=
  ⟨"加强可可西里自然遗产地保护", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_a5cdea476cfb_1 (e : Point → Fact) :
    review check_a5cdea476cfb_1 e = .consistent ↔
    e (.aim check_a5cdea476cfb_1.purpose) = .yes ∧ e (.localFacts check_a5cdea476cfb_1.locality) = .yes ∧
    (∀ s ∈ check_a5cdea476cfb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a5cdea476cfb_1.general, e (.general s) = .yes) :=
  consistent_iff check_a5cdea476cfb_1 e
example : tests check_a5cdea476cfb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第一条（节选）　为了建设国家生态文明高地，筑牢国家重要生态安全屏障，促进经济社会可持续发展，推进人与自然和谐共生的现代化，根据《中华人民共和国环境保护法》《中华人民共和国青藏高原生态保护法》《中华人民共和国黄河保护法》《中华人民共和国长江保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_725980c6b219_1 : Rule :=
  ⟨"建设国家生态文明高地，筑牢国家重要生态安全屏障，促进经济社会可持续发展，推进人与自然和谐共生的现代化", ["中华人民共和国环境保护法", "中华人民共和国青藏高原生态保护法", "中华人民共和国黄河保护法", "中华人民共和国长江保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_725980c6b219_1 (e : Point → Fact) :
    review check_725980c6b219_1 e = .consistent ↔
    e (.aim check_725980c6b219_1.purpose) = .yes ∧ e (.localFacts check_725980c6b219_1.locality) = .yes ∧
    (∀ s ∈ check_725980c6b219_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_725980c6b219_1.general, e (.general s) = .yes) :=
  consistent_iff check_725980c6b219_1 e
example : tests check_725980c6b219_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943aee38bc51e8
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_34be0b939556_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本省实际"⟩
theorem rule_34be0b939556_1 (e : Point → Fact) :
    review check_34be0b939556_1 e = .consistent ↔
    e (.aim check_34be0b939556_1.purpose) = .yes ∧ e (.localFacts check_34be0b939556_1.locality) = .yes ∧
    (∀ s ∈ check_34be0b939556_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_34be0b939556_1.general, e (.general s) = .yes) :=
  consistent_iff check_34be0b939556_1 e
example : tests check_34be0b939556_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合我省实际，制定本办法。
制定目的与具名依据核对
-/
def check_5b031be392b9_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合我省实际"⟩
theorem rule_5b031be392b9_1 (e : Point → Fact) :
    review check_5b031be392b9_1 e = .consistent ↔
    e (.aim check_5b031be392b9_1.purpose) = .yes ∧ e (.localFacts check_5b031be392b9_1.locality) = .yes ∧
    (∀ s ∈ check_5b031be392b9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5b031be392b9_1.general, e (.general s) = .yes) :=
  consistent_iff check_5b031be392b9_1 e
example : tests check_5b031be392b9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》、《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_640598eb8fb8_1 : Rule :=
  ⟨"发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法", "中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_640598eb8fb8_1 (e : Point → Fact) :
    review check_640598eb8fb8_1 e = .consistent ↔
    e (.aim check_640598eb8fb8_1.purpose) = .yes ∧ e (.localFacts check_640598eb8fb8_1.locality) = .yes ∧
    (∀ s ∈ check_640598eb8fb8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_640598eb8fb8_1.general, e (.general s) = .yes) :=
  consistent_iff check_640598eb8fb8_1 e
example : tests check_640598eb8fb8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第一条（节选）　为了加强户外广告管理，规范户外广告行为，促进广告业的健康发展，保护消费者合法权益，维护社会经济秩序，根据《中华人民共和国广告法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0466b24a3275_1 : Rule :=
  ⟨"加强户外广告管理，规范户外广告行为，促进广告业的健康发展，保护消费者合法权益，维护社会经济秩序", ["中华人民共和国广告法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_0466b24a3275_1 (e : Point → Fact) :
    review check_0466b24a3275_1 e = .consistent ↔
    e (.aim check_0466b24a3275_1.purpose) = .yes ∧ e (.localFacts check_0466b24a3275_1.locality) = .yes ∧
    (∀ s ∈ check_0466b24a3275_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0466b24a3275_1.general, e (.general s) = .yes) :=
  consistent_iff check_0466b24a3275_1 e
example : tests check_0466b24a3275_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第一条（节选）　为了保护未成年人的身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d6fcc620bbf9_1 : Rule :=
  ⟨"保护未成年人的身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_d6fcc620bbf9_1 (e : Point → Fact) :
    review check_d6fcc620bbf9_1 e = .consistent ↔
    e (.aim check_d6fcc620bbf9_1.purpose) = .yes ∧ e (.localFacts check_d6fcc620bbf9_1.locality) = .yes ∧
    (∀ s ∈ check_d6fcc620bbf9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d6fcc620bbf9_1.general, e (.general s) = .yes) :=
  consistent_iff check_d6fcc620bbf9_1 e
example : tests check_d6fcc620bbf9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第一条（节选）　为了维护残疾人的合法权益，促进残疾人事业全面发展，保障残疾人平等充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_73df013f4bfe_1 : Rule :=
  ⟨"维护残疾人的合法权益，促进残疾人事业全面发展，保障残疾人平等充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_73df013f4bfe_1 (e : Point → Fact) :
    review check_73df013f4bfe_1 e = .consistent ↔
    e (.aim check_73df013f4bfe_1.purpose) = .yes ∧ e (.localFacts check_73df013f4bfe_1.locality) = .yes ∧
    (∀ s ∈ check_73df013f4bfe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_73df013f4bfe_1.general, e (.general s) = .yes) :=
  consistent_iff check_73df013f4bfe_1 e
example : tests check_73df013f4bfe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第一条（节选）　为了发展气象事业，规范气象工作，准确、及时地发布气象预报，防御气象灾害，合理开发利用和保护气候资源，为经济建设、社会发展和人民生活提供服务，根据《中华人民共和国气象法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_88d50fc3e043_1 : Rule :=
  ⟨"发展气象事业，规范气象工作，准确、及时地发布气象预报，防御气象灾害，合理开发利用和保护气候资源，为经济建设、社会发展和人民生活提供服务", ["中华人民共和国气象法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_88d50fc3e043_1 (e : Point → Fact) :
    review check_88d50fc3e043_1 e = .consistent ↔
    e (.aim check_88d50fc3e043_1.purpose) = .yes ∧ e (.localFacts check_88d50fc3e043_1.locality) = .yes ∧
    (∀ s ∈ check_88d50fc3e043_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88d50fc3e043_1.general, e (.general s) = .yes) :=
  consistent_iff check_88d50fc3e043_1 e
example : tests check_88d50fc3e043_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第一条（节选）　为了促进清洁能源产业高质量发展，建设国家清洁能源产业高地，加快形成新质生产力，改善能源结构，保障能源安全，推进碳达峰碳中和，保护生态环境，促进绿色低碳发展，根据《中华人民共和国能源法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_949359fca10f_1 : Rule :=
  ⟨"促进清洁能源产业高质量发展，建设国家清洁能源产业高地，加快形成新质生产力，改善能源结构，保障能源安全，推进碳达峰碳中和，保护生态环境，促进绿色低碳发展", ["中华人民共和国能源法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_949359fca10f_1 (e : Point → Fact) :
    review check_949359fca10f_1 e = .consistent ↔
    e (.aim check_949359fca10f_1.purpose) = .yes ∧ e (.localFacts check_949359fca10f_1.locality) = .yes ∧
    (∀ s ∈ check_949359fca10f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_949359fca10f_1.general, e (.general s) = .yes) :=
  consistent_iff check_949359fca10f_1 e
example : tests check_949359fca10f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第一条（节选）　为了保护和改善生态环境，防治污染和其他公害，保障公众健康，维护生态安全，推进生态文明建设，打造全国乃至国际生态文明高地，促进经济社会可持续发展，根据《中华人民共和国环境保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d11045ed66cf_1 : Rule :=
  ⟨"保护和改善生态环境，防治污染和其他公害，保障公众健康，维护生态安全，推进生态文明建设，打造全国乃至国际生态文明高地，促进经济社会可持续发展", ["中华人民共和国环境保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_d11045ed66cf_1 (e : Point → Fact) :
    review check_d11045ed66cf_1 e = .consistent ↔
    e (.aim check_d11045ed66cf_1.purpose) = .yes ∧ e (.localFacts check_d11045ed66cf_1.locality) = .yes ∧
    (∀ s ∈ check_d11045ed66cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d11045ed66cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_d11045ed66cf_1 e
example : tests check_d11045ed66cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2a62d1a4cdf
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，加强统计监督，发挥统计在服务经济社会高质量发展中的重要作用，根据《中华人民共和国统计法》、《中华人民共和国统计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2cfdc4feda78_1 : Rule :=
  ⟨"科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，加强统计监督，发挥统计在服务经济社会高质量发展中的重要作用", ["中华人民共和国统计法", "中华人民共和国统计法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_2cfdc4feda78_1 (e : Point → Fact) :
    review check_2cfdc4feda78_1 e = .consistent ↔
    e (.aim check_2cfdc4feda78_1.purpose) = .yes ∧ e (.localFacts check_2cfdc4feda78_1.locality) = .yes ∧
    (∀ s ∈ check_2cfdc4feda78_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2cfdc4feda78_1.general, e (.general s) = .yes) :=
  consistent_iff check_2cfdc4feda78_1 e
example : tests check_2cfdc4feda78_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第一条（节选）　为了规范行政机构设置和编制管理，转变政府职能，提高行政效率，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》及有关规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_889904a46535_1 : Rule :=
  ⟨"规范行政机构设置和编制管理，转变政府职能，提高行政效率", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "及有关规定", "结合本省实际"⟩
theorem rule_889904a46535_1 (e : Point → Fact) :
    review check_889904a46535_1 e = .consistent ↔
    e (.aim check_889904a46535_1.purpose) = .yes ∧ e (.localFacts check_889904a46535_1.locality) = .yes ∧
    (∀ s ∈ check_889904a46535_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_889904a46535_1.general, e (.general s) = .yes) :=
  consistent_iff check_889904a46535_1 e
example : tests check_889904a46535_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第一条（节选）　为了规范和监督行政许可行为，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政许可法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3b67ee5ada2f_1 : Rule :=
  ⟨"规范和监督行政许可行为，保护公民、法人和其他组织的合法权益", ["中华人民共和国行政许可法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_3b67ee5ada2f_1 (e : Point → Fact) :
    review check_3b67ee5ada2f_1 e = .consistent ↔
    e (.aim check_3b67ee5ada2f_1.purpose) = .yes ∧ e (.localFacts check_3b67ee5ada2f_1.locality) = .yes ∧
    (∀ s ∈ check_3b67ee5ada2f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3b67ee5ada2f_1.general, e (.general s) = .yes) :=
  consistent_iff check_3b67ee5ada2f_1 e
example : tests check_3b67ee5ada2f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第一条（节选）　为了加强非物质文化遗产保护、保存工作，继承和弘扬中华优秀传统文化，促进社会主义精神文明建设，铸牢中华民族共同体意识，根据《中华人民共和国非物质文化遗产法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5c83bb455641_1 : Rule :=
  ⟨"加强非物质文化遗产保护、保存工作，继承和弘扬中华优秀传统文化，促进社会主义精神文明建设，铸牢中华民族共同体意识", ["中华人民共和国非物质文化遗产法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_5c83bb455641_1 (e : Point → Fact) :
    review check_5c83bb455641_1 e = .consistent ↔
    e (.aim check_5c83bb455641_1.purpose) = .yes ∧ e (.localFacts check_5c83bb455641_1.locality) = .yes ∧
    (∀ s ∈ check_5c83bb455641_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5c83bb455641_1.general, e (.general s) = .yes) :=
  consistent_iff check_5c83bb455641_1 e
example : tests check_5c83bb455641_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第一条（节选）　为了规范非税收入管理，理顺政府分配关系，健全公共财政职能，加强政府宏观调控，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a90a90ede142_1 : Rule :=
  ⟨"规范非税收入管理，理顺政府分配关系，健全公共财政职能，加强政府宏观调控", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_a90a90ede142_1 (e : Point → Fact) :
    review check_a90a90ede142_1 e = .consistent ↔
    e (.aim check_a90a90ede142_1.purpose) = .yes ∧ e (.localFacts check_a90a90ede142_1.locality) = .yes ∧
    (∀ s ∈ check_a90a90ede142_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a90a90ede142_1.general, e (.general s) = .yes) :=
  consistent_iff check_a90a90ede142_1 e
example : tests check_a90a90ede142_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第一条（节选）　为了加强对预算的审查监督，增强监督实效，强化预算约束，规范政府收支行为，提高财政资金使用绩效，保障和促进经济社会健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0da8de37db15_1 : Rule :=
  ⟨"加强对预算的审查监督，增强监督实效，强化预算约束，规范政府收支行为，提高财政资金使用绩效，保障和促进经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_0da8de37db15_1 (e : Point → Fact) :
    review check_0da8de37db15_1 e = .consistent ↔
    e (.aim check_0da8de37db15_1.purpose) = .yes ∧ e (.localFacts check_0da8de37db15_1.locality) = .yes ∧
    (∀ s ∈ check_0da8de37db15_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0da8de37db15_1.general, e (.general s) = .yes) :=
  consistent_iff check_0da8de37db15_1 e
example : tests check_0da8de37db15_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第一条（节选）　为了规范食品生产加工小作坊和食品摊贩的生产经营行为，加强食品安全监督管理，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_356f829d330f_1 : Rule :=
  ⟨"规范食品生产加工小作坊和食品摊贩的生产经营行为，加强食品安全监督管理，保证食品安全，保障公众身体健康和生命安全", ["中华人民共和国食品安全法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_356f829d330f_1 (e : Point → Fact) :
    review check_356f829d330f_1 e = .consistent ↔
    e (.aim check_356f829d330f_1.purpose) = .yes ∧ e (.localFacts check_356f829d330f_1.locality) = .yes ∧
    (∀ s ∈ check_356f829d330f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_356f829d330f_1.general, e (.general s) = .yes) :=
  consistent_iff check_356f829d330f_1 e
example : tests check_356f829d330f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
