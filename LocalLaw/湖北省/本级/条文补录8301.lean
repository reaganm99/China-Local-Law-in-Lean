import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第一条（节选）　为了规范价格行为，维护市场价格秩序，保护消费者、经营者合法权益和社会公共利益，促进经济和社会发展，根据《中华人民共和国价格法》、《中华人民共和国反垄断法》、《中华人民共和国反不正当竞争法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6de1381e0511_1 : Rule :=
  ⟨"规范价格行为，维护市场价格秩序，保护消费者、经营者合法权益和社会公共利益，促进经济和社会发展", ["中华人民共和国价格法", "中华人民共和国反垄断法", "中华人民共和国反不正当竞争法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_6de1381e0511_1 (e : Point → Fact) :
    review check_6de1381e0511_1 e = .consistent ↔
    e (.aim check_6de1381e0511_1.purpose) = .yes ∧ e (.localFacts check_6de1381e0511_1.locality) = .yes ∧
    (∀ s ∈ check_6de1381e0511_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6de1381e0511_1.general, e (.general s) = .yes) :=
  consistent_iff check_6de1381e0511_1 e
example : tests check_6de1381e0511_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第一条（节选）　为了引领、推动、规范和保障全面深化改革，加快体制机制创新，激励和保护改革者，增强改革发展动力和创业创新活力，根据法律、行政法规的有关规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_48e33b1633c8_1 : Rule :=
  ⟨"引领、推动、规范和保障全面深化改革，加快体制机制创新，激励和保护改革者，增强改革发展动力和创业创新活力", [], some "法律、行政法规的有关规定", "结合本省实际"⟩
theorem rule_48e33b1633c8_1 (e : Point → Fact) :
    review check_48e33b1633c8_1 e = .consistent ↔
    e (.aim check_48e33b1633c8_1.purpose) = .yes ∧ e (.localFacts check_48e33b1633c8_1.locality) = .yes ∧
    (∀ s ∈ check_48e33b1633c8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_48e33b1633c8_1.general, e (.general s) = .yes) :=
  consistent_iff check_48e33b1633c8_1 e
example : tests check_48e33b1633c8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第一条（节选）　为了加强内部审计工作，规范内部审计行为，发挥内部审计作用，增强审计监督整体效能，服务保障经济社会高质量发展，根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2db6416b9e89_1 : Rule :=
  ⟨"加强内部审计工作，规范内部审计行为，发挥内部审计作用，增强审计监督整体效能，服务保障经济社会高质量发展", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_2db6416b9e89_1 (e : Point → Fact) :
    review check_2db6416b9e89_1 e = .consistent ↔
    e (.aim check_2db6416b9e89_1.purpose) = .yes ∧ e (.localFacts check_2db6416b9e89_1.locality) = .yes ∧
    (∀ s ∈ check_2db6416b9e89_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2db6416b9e89_1.general, e (.general s) = .yes) :=
  consistent_iff check_2db6416b9e89_1 e
example : tests check_2db6416b9e89_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802ad46444c
原文节选
第一条（节选）　为了规范劳动和社会保障监察行为，维护劳动者的合法权益，促进经济发展和社会稳定，根据《中华人民共和国劳动法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_09dc49391441_1 : Rule :=
  ⟨"规范劳动和社会保障监察行为，维护劳动者的合法权益，促进经济发展和社会稳定", ["中华人民共和国劳动法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_09dc49391441_1 (e : Point → Fact) :
    review check_09dc49391441_1 e = .consistent ↔
    e (.aim check_09dc49391441_1.purpose) = .yes ∧ e (.localFacts check_09dc49391441_1.locality) = .yes ∧
    (∀ s ∈ check_09dc49391441_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_09dc49391441_1.general, e (.general s) = .yes) :=
  consistent_iff check_09dc49391441_1 e
example : tests check_09dc49391441_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第一条（节选）　为保证本省各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_8ce4bcdbcd26_1 : Rule :=
  ⟨"保证本省各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "等法律的规定", "结合本省实际"⟩
theorem rule_8ce4bcdbcd26_1 (e : Point → Fact) :
    review check_8ce4bcdbcd26_1 e = .consistent ↔
    e (.aim check_8ce4bcdbcd26_1.purpose) = .yes ∧ e (.localFacts check_8ce4bcdbcd26_1.locality) = .yes ∧
    (∀ s ∈ check_8ce4bcdbcd26_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8ce4bcdbcd26_1.general, e (.general s) = .yes) :=
  consistent_iff check_8ce4bcdbcd26_1 e
example : tests check_8ce4bcdbcd26_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad848b5aaa
原文节选
第一条（节选）　为了促进农民专业合作社发展，规范农民专业合作社组织及其行为，维护农民专业合作社及其成员的合法权益，根据《中华人民共和国农民专业合作社法》及有关法律法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_a62a4bae143c_1 : Rule :=
  ⟨"促进农民专业合作社发展，规范农民专业合作社组织及其行为，维护农民专业合作社及其成员的合法权益", ["中华人民共和国农民专业合作社法"], some "及有关法律法规", "结合本省实际"⟩
theorem rule_a62a4bae143c_1 (e : Point → Fact) :
    review check_a62a4bae143c_1 e = .consistent ↔
    e (.aim check_a62a4bae143c_1.purpose) = .yes ∧ e (.localFacts check_a62a4bae143c_1.locality) = .yes ∧
    (∀ s ∈ check_a62a4bae143c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a62a4bae143c_1.general, e (.general s) = .yes) :=
  consistent_iff check_a62a4bae143c_1 e
example : tests check_a62a4bae143c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第一条（节选）　为了保护和鼓励台湾同胞在本省投资，根据《中华人民共和国台湾同胞投资保护法》和有关法律、行政法规的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_fad502b8d07c_1 : Rule :=
  ⟨"保护和鼓励台湾同胞在本省投资", ["中华人民共和国台湾同胞投资保护法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_fad502b8d07c_1 (e : Point → Fact) :
    review check_fad502b8d07c_1 e = .consistent ↔
    e (.aim check_fad502b8d07c_1.purpose) = .yes ∧ e (.localFacts check_fad502b8d07c_1.locality) = .yes ∧
    (∀ s ∈ check_fad502b8d07c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fad502b8d07c_1.general, e (.general s) = .yes) :=
  consistent_iff check_fad502b8d07c_1 e
example : tests check_fad502b8d07c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》的规定，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_51376753f2ce_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本省实际"⟩
theorem rule_51376753f2ce_1 (e : Point → Fact) :
    review check_51376753f2ce_1 e = .consistent ↔
    e (.aim check_51376753f2ce_1.purpose) = .yes ∧ e (.localFacts check_51376753f2ce_1.locality) = .yes ∧
    (∀ s ∈ check_51376753f2ce_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_51376753f2ce_1.general, e (.general s) = .yes) :=
  consistent_iff check_51376753f2ce_1 e
example : tests check_51376753f2ce_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和有关法律、行政法规的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_b335d74bc9ca_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_b335d74bc9ca_1 (e : Point → Fact) :
    review check_b335d74bc9ca_1 e = .consistent ↔
    e (.aim check_b335d74bc9ca_1.purpose) = .yes ∧ e (.localFacts check_b335d74bc9ca_1.locality) = .yes ∧
    (∀ s ∈ check_b335d74bc9ca_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b335d74bc9ca_1.general, e (.general s) = .yes) :=
  consistent_iff check_b335d74bc9ca_1 e
example : tests check_b335d74bc9ca_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第一条（节选）　为了加速民族自治地方社会主义建设事业的发展，实现各民族的共同繁荣，根据《中华人民共和国民族区域自治法》，结合我省实际情况，制定本规定。
制定目的与具名依据核对
-/
def check_b8a9cbb76102_1 : Rule :=
  ⟨"加速民族自治地方社会主义建设事业的发展，实现各民族的共同繁荣", ["中华人民共和国民族区域自治法"], none, "结合我省实际情况"⟩
theorem rule_b8a9cbb76102_1 (e : Point → Fact) :
    review check_b8a9cbb76102_1 e = .consistent ↔
    e (.aim check_b8a9cbb76102_1.purpose) = .yes ∧ e (.localFacts check_b8a9cbb76102_1.locality) = .yes ∧
    (∀ s ∈ check_b8a9cbb76102_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b8a9cbb76102_1.general, e (.general s) = .yes) :=
  consistent_iff check_b8a9cbb76102_1 e
example : tests check_b8a9cbb76102_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第一条（节选）　为了保障未成年人健康成长，发挥良好家庭家教家风在社会治理中的重要作用，促进家庭教育事业发展，增进家庭幸福和社会和谐，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ab603a8d45d2_1 : Rule :=
  ⟨"保障未成年人健康成长，发挥良好家庭家教家风在社会治理中的重要作用，促进家庭教育事业发展，增进家庭幸福和社会和谐", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ab603a8d45d2_1 (e : Point → Fact) :
    review check_ab603a8d45d2_1 e = .consistent ↔
    e (.aim check_ab603a8d45d2_1.purpose) = .yes ∧ e (.localFacts check_ab603a8d45d2_1.locality) = .yes ∧
    (∀ s ∈ check_ab603a8d45d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab603a8d45d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab603a8d45d2_1 e
example : tests check_ab603a8d45d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第一条（节选）　为了促进森林资源保护和可持续利用，改善生态环境，规范森林资源流转行为，保护流转双方合法权益，根据《中华人民共和国民法典》、《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国农村土地承包法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e2a8a2e390c8_1 : Rule :=
  ⟨"促进森林资源保护和可持续利用，改善生态环境，规范森林资源流转行为，保护流转双方合法权益", ["中华人民共和国民法典", "中华人民共和国生态环境法典", "中华人民共和国森林法", "中华人民共和国农村土地承包法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_e2a8a2e390c8_1 (e : Point → Fact) :
    review check_e2a8a2e390c8_1 e = .consistent ↔
    e (.aim check_e2a8a2e390c8_1.purpose) = .yes ∧ e (.localFacts check_e2a8a2e390c8_1.locality) = .yes ∧
    (∀ s ∈ check_e2a8a2e390c8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e2a8a2e390c8_1.general, e (.general s) = .yes) :=
  consistent_iff check_e2a8a2e390c8_1 e
example : tests check_e2a8a2e390c8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第一条（节选）　为了规范涉案财物的价格认定行为，保障纪检监察、司法、行政执法办案工作客观公正，维护公共利益，保护公民、法人和其他组织的合法权益，根据《中华人民共和国价格法》等有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b5ad06b48b6d_1 : Rule :=
  ⟨"规范涉案财物的价格认定行为，保障纪检监察、司法、行政执法办案工作客观公正，维护公共利益，保护公民、法人和其他组织的合法权益", ["中华人民共和国价格法"], some "等有关法律、法规的规定", "结合本省实际"⟩
theorem rule_b5ad06b48b6d_1 (e : Point → Fact) :
    review check_b5ad06b48b6d_1 e = .consistent ↔
    e (.aim check_b5ad06b48b6d_1.purpose) = .yes ∧ e (.localFacts check_b5ad06b48b6d_1.locality) = .yes ∧
    (∀ s ∈ check_b5ad06b48b6d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b5ad06b48b6d_1.general, e (.general s) = .yes) :=
  consistent_iff check_b5ad06b48b6d_1 e
example : tests check_b5ad06b48b6d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第一条（节选）　为了贯彻绿色发展理念，推动城乡建设领域碳达峰碳中和，规范绿色建筑活动，改善人居环境，根据《中华人民共和国建筑法》、《中华人民共和国节约能源法》、《中华人民共和国可再生能源法》、《民用建筑节能条例》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_eae75f59858a_1 : Rule :=
  ⟨"贯彻绿色发展理念，推动城乡建设领域碳达峰碳中和，规范绿色建筑活动，改善人居环境", ["中华人民共和国建筑法", "中华人民共和国节约能源法", "中华人民共和国可再生能源法", "民用建筑节能条例"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_eae75f59858a_1 (e : Point → Fact) :
    review check_eae75f59858a_1 e = .consistent ↔
    e (.aim check_eae75f59858a_1.purpose) = .yes ∧ e (.localFacts check_eae75f59858a_1.locality) = .yes ∧
    (∀ s ∈ check_eae75f59858a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eae75f59858a_1.general, e (.general s) = .yes) :=
  consistent_iff check_eae75f59858a_1 e
example : tests check_eae75f59858a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第一条（节选）　为了规范道路运输经营和管理行为，维护道路运输市场秩序，保障道路运输安全，保护道路运输当事人的合法权益，促进道路运输业的发展，根据法律、行政法规的有关规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6c94a8a8a5c2_1 : Rule :=
  ⟨"规范道路运输经营和管理行为，维护道路运输市场秩序，保障道路运输安全，保护道路运输当事人的合法权益，促进道路运输业的发展", [], some "法律、行政法规的有关规定", "结合本省实际"⟩
theorem rule_6c94a8a8a5c2_1 (e : Point → Fact) :
    review check_6c94a8a8a5c2_1 e = .consistent ↔
    e (.aim check_6c94a8a8a5c2_1.purpose) = .yes ∧ e (.localFacts check_6c94a8a8a5c2_1.locality) = .yes ∧
    (∀ s ∈ check_6c94a8a8a5c2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6c94a8a8a5c2_1.general, e (.general s) = .yes) :=
  consistent_iff check_6c94a8a8a5c2_1 e
example : tests check_6c94a8a8a5c2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第一条（节选）　为了完善集体合同制度，规范集体协商行为，维护职工与用人单位的合法权益，构建和发展和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、《中华人民共和国工会法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a22c73038ed0_1 : Rule :=
  ⟨"完善集体合同制度，规范集体协商行为，维护职工与用人单位的合法权益，构建和发展和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a22c73038ed0_1 (e : Point → Fact) :
    review check_a22c73038ed0_1 e = .consistent ↔
    e (.aim check_a22c73038ed0_1.purpose) = .yes ∧ e (.localFacts check_a22c73038ed0_1.locality) = .yes ∧
    (∀ s ∈ check_a22c73038ed0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a22c73038ed0_1.general, e (.general s) = .yes) :=
  consistent_iff check_a22c73038ed0_1 e
example : tests check_a22c73038ed0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第一条（节选）　为了预防和查处窃电行为，维护供用电秩序和公共安全，保护电力企业和电力用户的合法权益，根据《中华人民共和国电力法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a86c08691218_1 : Rule :=
  ⟨"预防和查处窃电行为，维护供用电秩序和公共安全，保护电力企业和电力用户的合法权益", ["中华人民共和国电力法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_a86c08691218_1 (e : Point → Fact) :
    review check_a86c08691218_1 e = .consistent ↔
    e (.aim check_a86c08691218_1.purpose) = .yes ∧ e (.localFacts check_a86c08691218_1.locality) = .yes ∧
    (∀ s ∈ check_a86c08691218_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a86c08691218_1.general, e (.general s) = .yes) :=
  consistent_iff check_a86c08691218_1 e
example : tests check_a86c08691218_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
