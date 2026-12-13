import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa8b813b5a
原文节选
第一条（节选）　为规范自治区人民代表大会常务委员会依法行使讨论、决定重大事项的职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》及有关法律法规的规定，结合自治区实际，制定本规定。
制定目的与混合依据核对
-/
def check_b64dcdc4c1c4_1 : Rule :=
  ⟨"规范自治区人民代表大会常务委员会依法行使讨论、决定重大事项的职权", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "及有关法律法规的规定", "结合自治区实际"⟩
theorem rule_b64dcdc4c1c4_1 (e : Point → Fact) :
    review check_b64dcdc4c1c4_1 e = .consistent ↔
    e (.aim check_b64dcdc4c1c4_1.purpose) = .yes ∧ e (.localFacts check_b64dcdc4c1c4_1.locality) = .yes ∧
    (∀ s ∈ check_b64dcdc4c1c4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b64dcdc4c1c4_1.general, e (.general s) = .yes) :=
  consistent_iff check_b64dcdc4c1c4_1 e
example : tests check_b64dcdc4c1c4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第一条（节选）　为了改善中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康发展，扩大城乡就业，发挥中小企业在推进供给侧结构性改革、推动高质量发展、建设现代化产业体系中的重要作用，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_f0133d5db50e_1 : Rule :=
  ⟨"改善中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康发展，扩大城乡就业，发挥中小企业在推进供给侧结构性改革、推动高质量发展、建设现代化产业体系中的重要作用", ["中华人民共和国中小企业促进法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_f0133d5db50e_1 (e : Point → Fact) :
    review check_f0133d5db50e_1 e = .consistent ↔
    e (.aim check_f0133d5db50e_1.purpose) = .yes ∧ e (.localFacts check_f0133d5db50e_1.locality) = .yes ∧
    (∀ s ∈ check_f0133d5db50e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f0133d5db50e_1.general, e (.general s) = .yes) :=
  consistent_iff check_f0133d5db50e_1 e
example : tests check_f0133d5db50e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第一条（节选）　为了及时补选出缺的各级人民代表大会代表，及时反映选区或者选举单位的意见和要求，使该选区或者选举单位的权益不受影响，保持人民代表大会的完整性和权威性，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定，结合自治区实际，制定本办法。
制定目的与具名依据核对
-/
def check_41dd7a62095c_1 : Rule :=
  ⟨"及时补选出缺的各级人民代表大会代表，及时反映选区或者选举单位的意见和要求，使该选区或者选举单位的权益不受影响，保持人民代表大会的完整性和权威性", ["中华人民共和国全国人民代表大会和地方各级人民代表大会选举法"], none, "结合自治区实际"⟩
theorem rule_41dd7a62095c_1 (e : Point → Fact) :
    review check_41dd7a62095c_1 e = .consistent ↔
    e (.aim check_41dd7a62095c_1.purpose) = .yes ∧ e (.localFacts check_41dd7a62095c_1.locality) = .yes ∧
    (∀ s ∈ check_41dd7a62095c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_41dd7a62095c_1.general, e (.general s) = .yes) :=
  consistent_iff check_41dd7a62095c_1 e
example : tests check_41dd7a62095c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第一条（节选）　为了创建国家固边兴边富民行动示范区，促进边境地区边防安全巩固、经济社会发展、边民安居乐业，筑牢国家安全屏障，推进社会稳定和经济高质量发展，根据《中华人民共和国陆地国界法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_a6a525d62e0b_1 : Rule :=
  ⟨"创建国家固边兴边富民行动示范区，促进边境地区边防安全巩固、经济社会发展、边民安居乐业，筑牢国家安全屏障，推进社会稳定和经济高质量发展", ["中华人民共和国陆地国界法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_a6a525d62e0b_1 (e : Point → Fact) :
    review check_a6a525d62e0b_1 e = .consistent ↔
    e (.aim check_a6a525d62e0b_1.purpose) = .yes ∧ e (.localFacts check_a6a525d62e0b_1.locality) = .yes ∧
    (∀ s ∈ check_a6a525d62e0b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a6a525d62e0b_1.general, e (.general s) = .yes) :=
  consistent_iff check_a6a525d62e0b_1 e
example : tests check_a6a525d62e0b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第一条（节选）　为了全面贯彻落实新时代党的治藏方略，坚持生态保护第一，建设美丽西藏，把西藏打造成为国家生态文明高地，根据相关法律法规，结合自治区实际，制定本条例。
制定目的与概括依据核对
-/
def check_a6481f2fc140_1 : Rule :=
  ⟨"全面贯彻落实新时代党的治藏方略，坚持生态保护第一，建设美丽西藏，把西藏打造成为国家生态文明高地", [], some "相关法律法规", "结合自治区实际"⟩
theorem rule_a6481f2fc140_1 (e : Point → Fact) :
    review check_a6481f2fc140_1 e = .consistent ↔
    e (.aim check_a6481f2fc140_1.purpose) = .yes ∧ e (.localFacts check_a6481f2fc140_1.locality) = .yes ∧
    (∀ s ∈ check_a6481f2fc140_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a6481f2fc140_1.general, e (.general s) = .yes) :=
  consistent_iff check_a6481f2fc140_1 e
example : tests check_a6481f2fc140_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第一条（节选）　为了促进科技成果转化为现实生产力，规范科技成果转化活动，加速科学技术进步，加快实施创新驱动发展战略，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》，结合自治区实际，制定本办法。
制定目的与具名依据核对
-/
def check_62a7c8aac3fc_1 : Rule :=
  ⟨"促进科技成果转化为现实生产力，规范科技成果转化活动，加速科学技术进步，加快实施创新驱动发展战略，推动经济建设和社会发展", ["中华人民共和国促进科技成果转化法"], none, "结合自治区实际"⟩
theorem rule_62a7c8aac3fc_1 (e : Point → Fact) :
    review check_62a7c8aac3fc_1 e = .consistent ↔
    e (.aim check_62a7c8aac3fc_1.purpose) = .yes ∧ e (.localFacts check_62a7c8aac3fc_1.locality) = .yes ∧
    (∀ s ∈ check_62a7c8aac3fc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_62a7c8aac3fc_1.general, e (.general s) = .yes) :=
  consistent_iff check_62a7c8aac3fc_1 e
example : tests check_62a7c8aac3fc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第一条（节选）　为了保证各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_0dd80e945d31_1 : Rule :=
  ⟨"保证各级人民代表大会代表依法行使代表职权，履行代表义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "等法律", "结合自治区实际"⟩
theorem rule_0dd80e945d31_1 (e : Point → Fact) :
    review check_0dd80e945d31_1 e = .consistent ↔
    e (.aim check_0dd80e945d31_1.purpose) = .yes ∧ e (.localFacts check_0dd80e945d31_1.locality) = .yes ∧
    (∀ s ∈ check_0dd80e945d31_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0dd80e945d31_1.general, e (.general s) = .yes) :=
  consistent_iff check_0dd80e945d31_1 e
example : tests check_0dd80e945d31_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第一条（节选）　为了规范农牧民专业合作社的组织和行为，鼓励、支持、引导农牧民专业合作社的发展，保护农牧民专业合作社及其成员的合法权益，促进农牧业农牧区现代化，根据《中华人民共和国农民专业合作社法》等法律、行政法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_d65b11640eb8_1 : Rule :=
  ⟨"规范农牧民专业合作社的组织和行为，鼓励、支持、引导农牧民专业合作社的发展，保护农牧民专业合作社及其成员的合法权益，促进农牧业农牧区现代化", ["中华人民共和国农民专业合作社法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_d65b11640eb8_1 (e : Point → Fact) :
    review check_d65b11640eb8_1 e = .consistent ↔
    e (.aim check_d65b11640eb8_1.purpose) = .yes ∧ e (.localFacts check_d65b11640eb8_1.locality) = .yes ∧
    (∀ s ∈ check_d65b11640eb8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d65b11640eb8_1.general, e (.general s) = .yes) :=
  consistent_iff check_d65b11640eb8_1 e
example : tests check_d65b11640eb8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第一条（节选）　为了发挥工会组织在全面建设社会主义现代化新西藏事业中的重要作用，根据《中华人民共和国工会法》，结合自治区实际，制定本办法。
制定目的与具名依据核对
-/
def check_6b3e1c481ee2_1 : Rule :=
  ⟨"发挥工会组织在全面建设社会主义现代化新西藏事业中的重要作用", ["中华人民共和国工会法"], none, "结合自治区实际"⟩
theorem rule_6b3e1c481ee2_1 (e : Point → Fact) :
    review check_6b3e1c481ee2_1 e = .consistent ↔
    e (.aim check_6b3e1c481ee2_1.purpose) = .yes ∧ e (.localFacts check_6b3e1c481ee2_1.locality) = .yes ∧
    (∀ s ∈ check_6b3e1c481ee2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6b3e1c481ee2_1.general, e (.general s) = .yes) :=
  consistent_iff check_6b3e1c481ee2_1 e
example : tests check_6b3e1c481ee2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》《未成年人网络保护条例》等法律、行政法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_4bf38e4a815f_1 : Rule :=
  ⟨"保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法", "未成年人网络保护条例"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_4bf38e4a815f_1 (e : Point → Fact) :
    review check_4bf38e4a815f_1 e = .consistent ↔
    e (.aim check_4bf38e4a815f_1.purpose) = .yes ∧ e (.localFacts check_4bf38e4a815f_1.locality) = .yes ∧
    (∀ s ∈ check_4bf38e4a815f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4bf38e4a815f_1.general, e (.general s) = .yes) :=
  consistent_iff check_4bf38e4a815f_1 e
example : tests check_4bf38e4a815f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第一条（节选）　为了保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合自治区实际，制定本办法。
制定目的与具名依据核对
-/
def check_d25459ebc595_1 : Rule :=
  ⟨"保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设", ["中华人民共和国村民委员会组织法"], none, "结合自治区实际"⟩
theorem rule_d25459ebc595_1 (e : Point → Fact) :
    review check_d25459ebc595_1 e = .consistent ↔
    e (.aim check_d25459ebc595_1.purpose) = .yes ∧ e (.localFacts check_d25459ebc595_1.locality) = .yes ∧
    (∀ s ∈ check_d25459ebc595_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d25459ebc595_1.general, e (.general s) = .yes) :=
  consistent_iff check_d25459ebc595_1 e
example : tests check_d25459ebc595_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第一条（节选）　为了加强档案事业建设，规范档案管理，有效保护和利用档案，为自治区经济社会发展服务，根据《中华人民共和国档案法》等有关法律、法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_2baa97a9bbce_1 : Rule :=
  ⟨"加强档案事业建设，规范档案管理，有效保护和利用档案，为自治区经济社会发展服务", ["中华人民共和国档案法"], some "等有关法律、法规", "结合自治区实际"⟩
theorem rule_2baa97a9bbce_1 (e : Point → Fact) :
    review check_2baa97a9bbce_1 e = .consistent ↔
    e (.aim check_2baa97a9bbce_1.purpose) = .yes ∧ e (.localFacts check_2baa97a9bbce_1.locality) = .yes ∧
    (∀ s ∈ check_2baa97a9bbce_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2baa97a9bbce_1.general, e (.general s) = .yes) :=
  consistent_iff check_2baa97a9bbce_1 e
example : tests check_2baa97a9bbce_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，加快国土绿化，保障森林生态安全，筑牢国家生态安全屏障，建设美丽西藏和国家生态文明高地，推进人与自然和谐共生的现代化，根据《中华人民共和国森林法》、《中华人民共和国生态环境法典》、《中华人民共和国青藏高原生态保护法》、《中华人民共和国森林法实施条例》等法律、行政法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_e48b5233847f_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，加快国土绿化，保障森林生态安全，筑牢国家生态安全屏障，建设美丽西藏和国家生态文明高地，推进人与自然和谐共生的现代化", ["中华人民共和国森林法", "中华人民共和国生态环境法典", "中华人民共和国青藏高原生态保护法", "中华人民共和国森林法实施条例"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_e48b5233847f_1 (e : Point → Fact) :
    review check_e48b5233847f_1 e = .consistent ↔
    e (.aim check_e48b5233847f_1.purpose) = .yes ∧ e (.localFacts check_e48b5233847f_1.locality) = .yes ∧
    (∀ s ∈ check_e48b5233847f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e48b5233847f_1.general, e (.general s) = .yes) :=
  consistent_iff check_e48b5233847f_1 e
example : tests check_e48b5233847f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和有关法律、法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_1dfd55235607_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "和有关法律、法规", "结合自治区实际"⟩
theorem rule_1dfd55235607_1 (e : Point → Fact) :
    review check_1dfd55235607_1 e = .consistent ↔
    e (.aim check_1dfd55235607_1.purpose) = .yes ∧ e (.localFacts check_1dfd55235607_1.locality) = .yes ∧
    (∀ s ∈ check_1dfd55235607_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1dfd55235607_1.general, e (.general s) = .yes) :=
  consistent_iff check_1dfd55235607_1 e
example : tests check_1dfd55235607_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第一条（节选）　为了保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，保护植物新品种权，维护品种选育者、种子生产经营者和使用者的合法权益，提高种子质量，推动种子产业化，发展现代种业，保障供种安全、粮食安全和生态安全，促进农业、林草业发展，根据《中华人民共和国种子法》等有关法律、法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_ff32757226c4_1 : Rule :=
  ⟨"保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，保护植物新品种权，维护品种选育者、种子生产经营者和使用者的合法权益，提高种子质量，推动种子产业化，发展现代种业，保障供种安全、粮食安全和生态安全，促进农业、林草业发展", ["中华人民共和国种子法"], some "等有关法律、法规", "结合自治区实际"⟩
theorem rule_ff32757226c4_1 (e : Point → Fact) :
    review check_ff32757226c4_1 e = .consistent ↔
    e (.aim check_ff32757226c4_1.purpose) = .yes ∧ e (.localFacts check_ff32757226c4_1.locality) = .yes ∧
    (∀ s ∈ check_ff32757226c4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ff32757226c4_1.general, e (.general s) = .yes) :=
  consistent_iff check_ff32757226c4_1 e
example : tests check_ff32757226c4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第一条（节选）　为了科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在了解区情区力、服务经济社会发展中的重要作用，根据《中华人民共和国统计法》和有关法律、法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_e43192586c54_1 : Rule :=
  ⟨"科学、有效地组织统计工作，保障统计资料的真实性、准确性、完整性和及时性，发挥统计在了解区情区力、服务经济社会发展中的重要作用", ["中华人民共和国统计法"], some "和有关法律、法规", "结合自治区实际"⟩
theorem rule_e43192586c54_1 (e : Point → Fact) :
    review check_e43192586c54_1 e = .consistent ↔
    e (.aim check_e43192586c54_1.purpose) = .yes ∧ e (.localFacts check_e43192586c54_1.locality) = .yes ∧
    (∀ s ∈ check_e43192586c54_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e43192586c54_1.general, e (.general s) = .yes) :=
  consistent_iff check_e43192586c54_1 e
example : tests check_e43192586c54_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第一条（节选）　为了加强生态保护，防控生态风险，保障生态安全，建设美丽西藏和国家生态文明高地，筑牢国家生态安全屏障，促进经济社会可持续发展，实现人与自然和谐共生，根据《中华人民共和国青藏高原生态保护法》等法律、行政法规，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_ded72bf6e466_1 : Rule :=
  ⟨"加强生态保护，防控生态风险，保障生态安全，建设美丽西藏和国家生态文明高地，筑牢国家生态安全屏障，促进经济社会可持续发展，实现人与自然和谐共生", ["中华人民共和国青藏高原生态保护法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_ded72bf6e466_1 (e : Point → Fact) :
    review check_ded72bf6e466_1 e = .consistent ↔
    e (.aim check_ded72bf6e466_1.purpose) = .yes ∧ e (.localFacts check_ded72bf6e466_1.locality) = .yes ∧
    (∀ s ∈ check_ded72bf6e466_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ded72bf6e466_1.general, e (.general s) = .yes) :=
  consistent_iff check_ded72bf6e466_1 e
example : tests check_ded72bf6e466_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第一条（节选）　为了弘扬宪法精神，恪守宪法原则，履行宪法使命，彰显宪法权威，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》和有关法律规定，结合自治区实际，制定本办法。
制定目的与混合依据核对
-/
def check_8f54429fa6d9_1 : Rule :=
  ⟨"弘扬宪法精神，恪守宪法原则，履行宪法使命，彰显宪法权威", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], some "和有关法律规定", "结合自治区实际"⟩
theorem rule_8f54429fa6d9_1 (e : Point → Fact) :
    review check_8f54429fa6d9_1 e = .consistent ↔
    e (.aim check_8f54429fa6d9_1.purpose) = .yes ∧ e (.localFacts check_8f54429fa6d9_1.locality) = .yes ∧
    (∀ s ∈ check_8f54429fa6d9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8f54429fa6d9_1.general, e (.general s) = .yes) :=
  consistent_iff check_8f54429fa6d9_1 e
example : tests check_8f54429fa6d9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第一条（节选）　为了全面推进拉萨南北山绿化可持续发展，创建国家生态文明高地，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国青藏高原生态保护法》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_c480ad08e44b_1 : Rule :=
  ⟨"全面推进拉萨南北山绿化可持续发展，创建国家生态文明高地", ["中华人民共和国生态环境法典", "中华人民共和国森林法", "中华人民共和国青藏高原生态保护法"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_c480ad08e44b_1 (e : Point → Fact) :
    review check_c480ad08e44b_1 e = .consistent ↔
    e (.aim check_c480ad08e44b_1.purpose) = .yes ∧ e (.localFacts check_c480ad08e44b_1.locality) = .yes ∧
    (∀ s ∈ check_c480ad08e44b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c480ad08e44b_1.general, e (.general s) = .yes) :=
  consistent_iff check_c480ad08e44b_1 e
example : tests check_c480ad08e44b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第一条（节选）　为了加强对文物的保护，传承中华民族优秀历史文化遗产，促进科学研究工作，进行爱国主义和革命传统教育，建设社会主义精神文明和物质文明，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_51bd77633b37_1 : Rule :=
  ⟨"加强对文物的保护，传承中华民族优秀历史文化遗产，促进科学研究工作，进行爱国主义和革命传统教育，建设社会主义精神文明和物质文明", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "等法律、行政法规", "结合自治区实际"⟩
theorem rule_51bd77633b37_1 (e : Point → Fact) :
    review check_51bd77633b37_1 e = .consistent ↔
    e (.aim check_51bd77633b37_1.purpose) = .yes ∧ e (.localFacts check_51bd77633b37_1.locality) = .yes ∧
    (∀ s ∈ check_51bd77633b37_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_51bd77633b37_1.general, e (.general s) = .yes) :=
  consistent_iff check_51bd77633b37_1 e
example : tests check_51bd77633b37_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第一条（节选）　为了加强涉案财物价格认定管理，规范涉案财物价格认定，有效提供公共服务，维护公共利益以及公民、法人和其他组织的合法权益，保障纪检监察、司法、行政工作的客观公正和顺利进行，根据《中华人民共和国价格法》等法律、法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_d7f4c34d8333_1 : Rule :=
  ⟨"加强涉案财物价格认定管理，规范涉案财物价格认定，有效提供公共服务，维护公共利益以及公民、法人和其他组织的合法权益，保障纪检监察、司法、行政工作的客观公正和顺利进行", ["中华人民共和国价格法"], some "等法律、法规", "结合自治区实际"⟩
theorem rule_d7f4c34d8333_1 (e : Point → Fact) :
    review check_d7f4c34d8333_1 e = .consistent ↔
    e (.aim check_d7f4c34d8333_1.purpose) = .yes ∧ e (.localFacts check_d7f4c34d8333_1.locality) = .yes ∧
    (∀ s ∈ check_d7f4c34d8333_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d7f4c34d8333_1.general, e (.general s) = .yes) :=
  consistent_iff check_d7f4c34d8333_1 e
example : tests check_d7f4c34d8333_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第一条（节选）　为了加强和规范行政执法监督，督促和保障行政机关严格规范公正文明执法，推进法治政府建设，维护公民、法人和其他组织的合法权益，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关法律、行政法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_d6e4d08b4c84_1 : Rule :=
  ⟨"加强和规范行政执法监督，督促和保障行政机关严格规范公正文明执法，推进法治政府建设，维护公民、法人和其他组织的合法权益", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等有关法律、行政法规", "结合自治区实际"⟩
theorem rule_d6e4d08b4c84_1 (e : Point → Fact) :
    review check_d6e4d08b4c84_1 e = .consistent ↔
    e (.aim check_d6e4d08b4c84_1.purpose) = .yes ∧ e (.localFacts check_d6e4d08b4c84_1.locality) = .yes ∧
    (∀ s ∈ check_d6e4d08b4c84_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d6e4d08b4c84_1.general, e (.general s) = .yes) :=
  consistent_iff check_d6e4d08b4c84_1 e
example : tests check_d6e4d08b4c84_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第一条（节选）　为加强西藏自治区邮电通信管理，维护邮电通信的正常秩序，促进邮电通信事业的发展，以适应经济和社会发展需要，依照国家有关法律、法规，结合我区实际，制定本条例。
制定目的与概括依据核对
-/
def check_c351da1cef2c_1 : Rule :=
  ⟨"加强西藏自治区邮电通信管理，维护邮电通信的正常秩序，促进邮电通信事业的发展，以适应经济和社会发展需要", [], some "国家有关法律、法规", "结合我区实际"⟩
theorem rule_c351da1cef2c_1 (e : Point → Fact) :
    review check_c351da1cef2c_1 e = .consistent ↔
    e (.aim check_c351da1cef2c_1.purpose) = .yes ∧ e (.localFacts check_c351da1cef2c_1.locality) = .yes ∧
    (∀ s ∈ check_c351da1cef2c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c351da1cef2c_1.general, e (.general s) = .yes) :=
  consistent_iff check_c351da1cef2c_1 e
example : tests check_c351da1cef2c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《西藏自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177659bd38b0f15
原文节选
第一条（节选）　为了加强对预算的审查监督，规范政府收支行为，强化预算约束，保障经济社会健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国预算法实施条例》等有关法律、法规，结合自治区实际，制定本条例。
制定目的与混合依据核对
-/
def check_fff913ea8e78_1 : Rule :=
  ⟨"加强对预算的审查监督，规范政府收支行为，强化预算约束，保障经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法", "中华人民共和国预算法实施条例"], some "等有关法律、法规", "结合自治区实际"⟩
theorem rule_fff913ea8e78_1 (e : Point → Fact) :
    review check_fff913ea8e78_1 e = .consistent ↔
    e (.aim check_fff913ea8e78_1.purpose) = .yes ∧ e (.localFacts check_fff913ea8e78_1.locality) = .yes ∧
    (∀ s ∈ check_fff913ea8e78_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fff913ea8e78_1.general, e (.general s) = .yes) :=
  consistent_iff check_fff913ea8e78_1 e
example : tests check_fff913ea8e78_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
