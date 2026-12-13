import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《福建省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36fb66643926
原文节选
第一条（节选）　为了全面实施乡村振兴战略，加快农业农村现代化，在高质量发展中促进共同富裕，根据《中华人民共和国乡村振兴促进法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_08a28d5b3716_1 : Rule :=
  ⟨"全面实施乡村振兴战略，加快农业农村现代化，在高质量发展中促进共同富裕", ["中华人民共和国乡村振兴促进法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_08a28d5b3716_1 (e : Point → Fact) :
    review check_08a28d5b3716_1 e = .consistent ↔
    e (.aim check_08a28d5b3716_1.purpose) = .yes ∧ e (.localFacts check_08a28d5b3716_1.locality) = .yes ∧
    (∀ s ∈ check_08a28d5b3716_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_08a28d5b3716_1.general, e (.general s) = .yes) :=
  consistent_iff check_08a28d5b3716_1 e
example : tests check_08a28d5b3716_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第一条（节选）　为了加强交通建设工程质量安全工作，规范从业行为，保障交通建设工程质量和安全，保护人民生命财产安全，根据《中华人民共和国安全生产法》《建设工程质量管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_88fe87251209_1 : Rule :=
  ⟨"加强交通建设工程质量安全工作，规范从业行为，保障交通建设工程质量和安全，保护人民生命财产安全", ["中华人民共和国安全生产法", "建设工程质量管理条例"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_88fe87251209_1 (e : Point → Fact) :
    review check_88fe87251209_1 e = .consistent ↔
    e (.aim check_88fe87251209_1.purpose) = .yes ∧ e (.localFacts check_88fe87251209_1.locality) = .yes ∧
    (∀ s ∈ check_88fe87251209_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88fe87251209_1.general, e (.general s) = .yes) :=
  consistent_iff check_88fe87251209_1 e
example : tests check_88fe87251209_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第一条（节选）　为了规范价格行为，维护市场价格秩序，发挥价格合理配置资源的作用，稳定价格总水平，保护消费者和经营者的合法权益，促进社会主义市场经济健康发展，根据《中华人民共和国价格法》和其他有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_888be99381b8_1 : Rule :=
  ⟨"规范价格行为，维护市场价格秩序，发挥价格合理配置资源的作用，稳定价格总水平，保护消费者和经营者的合法权益，促进社会主义市场经济健康发展", ["中华人民共和国价格法"], some "和其他有关法律、法规", "结合本省实际"⟩
theorem rule_888be99381b8_1 (e : Point → Fact) :
    review check_888be99381b8_1 e = .consistent ↔
    e (.aim check_888be99381b8_1.purpose) = .yes ∧ e (.localFacts check_888be99381b8_1.locality) = .yes ∧
    (∀ s ∈ check_888be99381b8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_888be99381b8_1.general, e (.general s) = .yes) :=
  consistent_iff check_888be99381b8_1 e
example : tests check_888be99381b8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第一条（节选）　为了促进茶产业健康可持续发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_f3dcf22360fa_1 : Rule :=
  ⟨"促进茶产业健康可持续发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_f3dcf22360fa_1 (e : Point → Fact) :
    review check_f3dcf22360fa_1 e = .consistent ↔
    e (.aim check_f3dcf22360fa_1.purpose) = .yes ∧ e (.localFacts check_f3dcf22360fa_1.locality) = .yes ∧
    (∀ s ∈ check_f3dcf22360fa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f3dcf22360fa_1.general, e (.general s) = .yes) :=
  consistent_iff check_f3dcf22360fa_1 e
example : tests check_f3dcf22360fa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第一条（节选）　为保护和改善农业生态环境，防治农业生态环境污染，综合开发与合理利用农业资源，促进农业的可持续发展，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c793095b1b84_1 : Rule :=
  ⟨"保护和改善农业生态环境，防治农业生态环境污染，综合开发与合理利用农业资源，促进农业的可持续发展", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_c793095b1b84_1 (e : Point → Fact) :
    review check_c793095b1b84_1 e = .consistent ↔
    e (.aim check_c793095b1b84_1.purpose) = .yes ∧ e (.localFacts check_c793095b1b84_1.locality) = .yes ∧
    (∀ s ∈ check_c793095b1b84_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c793095b1b84_1.general, e (.general s) = .yes) :=
  consistent_iff check_c793095b1b84_1 e
example : tests check_c793095b1b84_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第一条（节选）　为了支持、引导农民专业合作社的发展，规范农民专业合作社的组织和行为，保护农民专业合作社及其成员的合法权益，根据《中华人民共和国农民专业合作社法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a8884e08eb54_1 : Rule :=
  ⟨"支持、引导农民专业合作社的发展，规范农民专业合作社的组织和行为，保护农民专业合作社及其成员的合法权益", ["中华人民共和国农民专业合作社法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_a8884e08eb54_1 (e : Point → Fact) :
    review check_a8884e08eb54_1 e = .consistent ↔
    e (.aim check_a8884e08eb54_1.purpose) = .yes ∧ e (.localFacts check_a8884e08eb54_1.locality) = .yes ∧
    (∀ s ∈ check_a8884e08eb54_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a8884e08eb54_1.general, e (.general s) = .yes) :=
  consistent_iff check_a8884e08eb54_1 e
example : tests check_a8884e08eb54_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第一条（节选）　为了加强华侨历史文化遗存的保护，传承弘扬中华优秀传统文化，凝聚侨心侨力，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_b7c73e090ffa_1 : Rule :=
  ⟨"加强华侨历史文化遗存的保护，传承弘扬中华优秀传统文化，凝聚侨心侨力", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_b7c73e090ffa_1 (e : Point → Fact) :
    review check_b7c73e090ffa_1 e = .consistent ↔
    e (.aim check_b7c73e090ffa_1.purpose) = .yes ∧ e (.localFacts check_b7c73e090ffa_1.locality) = .yes ∧
    (∀ s ∈ check_b7c73e090ffa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b7c73e090ffa_1.general, e (.general s) = .yes) :=
  consistent_iff check_b7c73e090ffa_1 e
example : tests check_b7c73e090ffa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第一条（节选）　为鼓励华侨捐赠兴办公益事业,保护捐赠人的合法权益，根据国家有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6549541c9c36_1 : Rule :=
  ⟨"鼓励华侨捐赠兴办公益事业,保护捐赠人的合法权益", [], some "国家有关法律、法规的规定", "结合本省实际"⟩
theorem rule_6549541c9c36_1 (e : Point → Fact) :
    review check_6549541c9c36_1 e = .consistent ↔
    e (.aim check_6549541c9c36_1.purpose) = .yes ∧ e (.localFacts check_6549541c9c36_1.locality) = .yes ∧
    (∀ s ∈ check_6549541c9c36_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6549541c9c36_1.general, e (.general s) = .yes) :=
  consistent_iff check_6549541c9c36_1 e
example : tests check_6549541c9c36_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第一条（节选）　为了保护华侨的合法权益，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_adcfa1acd905_1 : Rule :=
  ⟨"保护华侨的合法权益", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_adcfa1acd905_1 (e : Point → Fact) :
    review check_adcfa1acd905_1 e = .consistent ↔
    e (.aim check_adcfa1acd905_1.purpose) = .yes ∧ e (.localFacts check_adcfa1acd905_1.locality) = .yes ∧
    (∀ s ∈ check_adcfa1acd905_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_adcfa1acd905_1.general, e (.general s) = .yes) :=
  consistent_iff check_adcfa1acd905_1 e
example : tests check_adcfa1acd905_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016434e299f1749f
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_9dceb38df6b9_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合本省实际"⟩
theorem rule_9dceb38df6b9_1 (e : Point → Fact) :
    review check_9dceb38df6b9_1 e = .consistent ↔
    e (.aim check_9dceb38df6b9_1.purpose) = .yes ∧ e (.localFacts check_9dceb38df6b9_1.locality) = .yes ∧
    (∀ s ∈ check_9dceb38df6b9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9dceb38df6b9_1.general, e (.general s) = .yes) :=
  consistent_iff check_9dceb38df6b9_1 e
example : tests check_9dceb38df6b9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第一条（节选）　为及时、正确、妥善处理土地权属争议，规范土地权属争议处理行为，保护土地所有者、使用者的合法权益，根据《中华人民共和国土地管理法》等法律、法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_e799d3fb3980_1 : Rule :=
  ⟨"及时、正确、妥善处理土地权属争议，规范土地权属争议处理行为，保护土地所有者、使用者的合法权益", ["中华人民共和国土地管理法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_e799d3fb3980_1 (e : Point → Fact) :
    review check_e799d3fb3980_1 e = .consistent ↔
    e (.aim check_e799d3fb3980_1.purpose) = .yes ∧ e (.localFacts check_e799d3fb3980_1.locality) = .yes ∧
    (∀ s ∈ check_e799d3fb3980_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e799d3fb3980_1.general, e (.general s) = .yes) :=
  consistent_iff check_e799d3fb3980_1 e
example : tests check_e799d3fb3980_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第一条（节选）　为绿化、美化城市和改善城市生态环境，促进城市园林绿化事业的发展，根据国家有关法律法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_437065f75dd8_1 : Rule :=
  ⟨"绿化、美化城市和改善城市生态环境，促进城市园林绿化事业的发展", [], some "国家有关法律法规", "结合本省实际"⟩
theorem rule_437065f75dd8_1 (e : Point → Fact) :
    review check_437065f75dd8_1 e = .consistent ↔
    e (.aim check_437065f75dd8_1.purpose) = .yes ∧ e (.localFacts check_437065f75dd8_1.locality) = .yes ∧
    (∀ s ∈ check_437065f75dd8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_437065f75dd8_1.general, e (.general s) = .yes) :=
  consistent_iff check_437065f75dd8_1 e
example : tests check_437065f75dd8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第一条（节选）　为了规范和促进多元化解纠纷工作，提高社会治理水平，践行社会主义核心价值观，增进社会和谐，根据有关法律法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_9f21feb486e4_1 : Rule :=
  ⟨"规范和促进多元化解纠纷工作，提高社会治理水平，践行社会主义核心价值观，增进社会和谐", [], some "有关法律法规", "结合本省实际"⟩
theorem rule_9f21feb486e4_1 (e : Point → Fact) :
    review check_9f21feb486e4_1 e = .consistent ↔
    e (.aim check_9f21feb486e4_1.purpose) = .yes ∧ e (.localFacts check_9f21feb486e4_1.locality) = .yes ∧
    (∀ s ∈ check_9f21feb486e4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9f21feb486e4_1.general, e (.general s) = .yes) :=
  consistent_iff check_9f21feb486e4_1 e
example : tests check_9f21feb486e4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第一条（节选）　为了奖励和保护见义勇为人员，弘扬社会正气，保护国家、集体利益和公民的人身、财产合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_0f8ef197873c_1 : Rule :=
  ⟨"奖励和保护见义勇为人员，弘扬社会正气，保护国家、集体利益和公民的人身、财产合法权益", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_0f8ef197873c_1 (e : Point → Fact) :
    review check_0f8ef197873c_1 e = .consistent ↔
    e (.aim check_0f8ef197873c_1.purpose) = .yes ∧ e (.localFacts check_0f8ef197873c_1.locality) = .yes ∧
    (∀ s ∈ check_0f8ef197873c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0f8ef197873c_1.general, e (.general s) = .yes) :=
  consistent_iff check_0f8ef197873c_1 e
example : tests check_0f8ef197873c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第一条（节选）　为稳定和完善农村土地承包关系，维护承包当事人的合法权益，根据《中华人民共和国农村土地承包法》等有关法律、法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_7391ba17d580_1 : Rule :=
  ⟨"稳定和完善农村土地承包关系，维护承包当事人的合法权益", ["中华人民共和国农村土地承包法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_7391ba17d580_1 (e : Point → Fact) :
    review check_7391ba17d580_1 e = .consistent ↔
    e (.aim check_7391ba17d580_1.purpose) = .yes ∧ e (.localFacts check_7391ba17d580_1.locality) = .yes ∧
    (∀ s ∈ check_7391ba17d580_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7391ba17d580_1.general, e (.general s) = .yes) :=
  consistent_iff check_7391ba17d580_1 e
example : tests check_7391ba17d580_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_1d876f5b6e0a_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本省实际"⟩
theorem rule_1d876f5b6e0a_1 (e : Point → Fact) :
    review check_1d876f5b6e0a_1 e = .consistent ↔
    e (.aim check_1d876f5b6e0a_1.purpose) = .yes ∧ e (.localFacts check_1d876f5b6e0a_1.locality) = .yes ∧
    (∀ s ∈ check_1d876f5b6e0a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1d876f5b6e0a_1.general, e (.general s) = .yes) :=
  consistent_iff check_1d876f5b6e0a_1 e
example : tests check_1d876f5b6e0a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第一条（节选）　为了促进家庭教育事业发展，引导全社会注重家庭、注重家教、注重家风，保障未成年人健康成长，增进家庭幸福、社会和谐，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a6192947366f_1 : Rule :=
  ⟨"促进家庭教育事业发展，引导全社会注重家庭、注重家教、注重家风，保障未成年人健康成长，增进家庭幸福、社会和谐", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_a6192947366f_1 (e : Point → Fact) :
    review check_a6192947366f_1 e = .consistent ↔
    e (.aim check_a6192947366f_1.purpose) = .yes ∧ e (.localFacts check_a6192947366f_1.locality) = .yes ∧
    (∀ s ∈ check_a6192947366f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a6192947366f_1.general, e (.general s) = .yes) :=
  consistent_iff check_a6192947366f_1 e
example : tests check_a6192947366f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿服务精神，践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》及有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6a930fcade2b_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿服务精神，践行社会主义核心价值观，促进社会文明进步", ["志愿服务条例"], some "及有关法律、行政法规", "结合本省实际"⟩
theorem rule_6a930fcade2b_1 (e : Point → Fact) :
    review check_6a930fcade2b_1 e = .consistent ↔
    e (.aim check_6a930fcade2b_1.purpose) = .yes ∧ e (.localFacts check_6a930fcade2b_1.locality) = .yes ∧
    (∀ s ∈ check_6a930fcade2b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6a930fcade2b_1.general, e (.general s) = .yes) :=
  consistent_iff check_6a930fcade2b_1 e
example : tests check_6a930fcade2b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第一条（节选）　为便利台湾学生来福建省就学，根据《中华人民共和国教育法》等有关法律、法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_51b8f05c8d4d_1 : Rule :=
  ⟨"便利台湾学生来福建省就学", ["中华人民共和国教育法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_51b8f05c8d4d_1 (e : Point → Fact) :
    review check_51b8f05c8d4d_1 e = .consistent ↔
    e (.aim check_51b8f05c8d4d_1.purpose) = .yes ∧ e (.localFacts check_51b8f05c8d4d_1.locality) = .yes ∧
    (∀ s ∈ check_51b8f05c8d4d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_51b8f05c8d4d_1.general, e (.general s) = .yes) :=
  consistent_iff check_51b8f05c8d4d_1 e
example : tests check_51b8f05c8d4d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省接受台湾同胞捐赠管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fc210290b25
原文节选
第一条（节选）　为加强对接受台湾同胞捐赠的管理，规范捐赠、受赠行为，保护捐赠人的爱国爱乡热情和合法权利，促进本省经济发展和社会进步，根据国家有关法律、法规，结合本省实际，制定本办法。
制定目的与概括依据核对
-/
def check_7cdcbcab7822_1 : Rule :=
  ⟨"加强对接受台湾同胞捐赠的管理，规范捐赠、受赠行为，保护捐赠人的爱国爱乡热情和合法权利，促进本省经济发展和社会进步", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_7cdcbcab7822_1 (e : Point → Fact) :
    review check_7cdcbcab7822_1 e = .consistent ↔
    e (.aim check_7cdcbcab7822_1.purpose) = .yes ∧ e (.localFacts check_7cdcbcab7822_1.locality) = .yes ∧
    (∀ s ∈ check_7cdcbcab7822_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7cdcbcab7822_1.general, e (.general s) = .yes) :=
  consistent_iff check_7cdcbcab7822_1 e
example : tests check_7cdcbcab7822_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第一条（节选）　为了加强对文物的保护与管理，继承优秀的历史文化遗产，促进科学研究工作，进行爱国主义和革命传统教育，推动海峡两岸文化交流，根据《中华人民共和国文物保护法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a0463a945a8f_1 : Rule :=
  ⟨"加强对文物的保护与管理，继承优秀的历史文化遗产，促进科学研究工作，进行爱国主义和革命传统教育，推动海峡两岸文化交流", ["中华人民共和国文物保护法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_a0463a945a8f_1 (e : Point → Fact) :
    review check_a0463a945a8f_1 e = .consistent ↔
    e (.aim check_a0463a945a8f_1.purpose) = .yes ∧ e (.localFacts check_a0463a945a8f_1.locality) = .yes ∧
    (∀ s ∈ check_a0463a945a8f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a0463a945a8f_1.general, e (.general s) = .yes) :=
  consistent_iff check_a0463a945a8f_1 e
example : tests check_a0463a945a8f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第一条（节选）　为了加强无线电管理，维护空中电波秩序，有效地利用无线电频谱资源，保证无线电业务的正常进行，促进无线电事业健康有序发展，依据《中华人民共和国无线电管理条例》，结合本省实际，制定本条例。
制定目的与具名依据核对
-/
def check_e46d7b36361b_1 : Rule :=
  ⟨"加强无线电管理，维护空中电波秩序，有效地利用无线电频谱资源，保证无线电业务的正常进行，促进无线电事业健康有序发展", ["中华人民共和国无线电管理条例"], none, "结合本省实际"⟩
theorem rule_e46d7b36361b_1 (e : Point → Fact) :
    review check_e46d7b36361b_1 e = .consistent ↔
    e (.aim check_e46d7b36361b_1.purpose) = .yes ∧ e (.localFacts check_e46d7b36361b_1.locality) = .yes ∧
    (∀ s ∈ check_e46d7b36361b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e46d7b36361b_1.general, e (.general s) = .yes) :=
  consistent_iff check_e46d7b36361b_1 e
example : tests check_e46d7b36361b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，引导未成年人树立和践行社会主义核心价值观，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_db4030f7699c_1 : Rule :=
  ⟨"保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，引导未成年人树立和践行社会主义核心价值观，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_db4030f7699c_1 (e : Point → Fact) :
    review check_db4030f7699c_1 e = .consistent ↔
    e (.aim check_db4030f7699c_1.purpose) = .yes ∧ e (.localFacts check_db4030f7699c_1.locality) = .yes ∧
    (∀ s ∈ check_db4030f7699c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_db4030f7699c_1.general, e (.general s) = .yes) :=
  consistent_iff check_db4030f7699c_1 e
example : tests check_db4030f7699c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第一条（节选）　为了公正、及时处理林木林地权属争议，保障林木林地所有者和使用者的合法权益，维护林区稳定，促进林业发展，根据《中华人民共和国森林法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4d05489d519a_1 : Rule :=
  ⟨"公正、及时处理林木林地权属争议，保障林木林地所有者和使用者的合法权益，维护林区稳定，促进林业发展", ["中华人民共和国森林法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_4d05489d519a_1 (e : Point → Fact) :
    review check_4d05489d519a_1 e = .consistent ↔
    e (.aim check_4d05489d519a_1.purpose) = .yes ∧ e (.localFacts check_4d05489d519a_1.locality) = .yes ∧
    (∀ s ∈ check_4d05489d519a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4d05489d519a_1.general, e (.general s) = .yes) :=
  consistent_iff check_4d05489d519a_1 e
example : tests check_4d05489d519a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第一条（节选）　为了规范林权登记行为，加强林权管理，保护林权权利人的合法权益，根据《中华人民共和国森林法》、《中华人民共和国物权法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b1c0ba6a5e92_1 : Rule :=
  ⟨"规范林权登记行为，加强林权管理，保护林权权利人的合法权益", ["中华人民共和国森林法", "中华人民共和国物权法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_b1c0ba6a5e92_1 (e : Point → Fact) :
    review check_b1c0ba6a5e92_1 e = .consistent ↔
    e (.aim check_b1c0ba6a5e92_1.purpose) = .yes ∧ e (.localFacts check_b1c0ba6a5e92_1.locality) = .yes ∧
    (∀ s ∈ check_b1c0ba6a5e92_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b1c0ba6a5e92_1.general, e (.general s) = .yes) :=
  consistent_iff check_b1c0ba6a5e92_1 e
example : tests check_b1c0ba6a5e92_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第一条（节选）　为了加强对档案的管理和收集、整理工作，有效地保护和利用档案，为经济建设和社会发展服务，根据《中华人民共和国档案法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_e1e500a7f7be_1 : Rule :=
  ⟨"加强对档案的管理和收集、整理工作，有效地保护和利用档案，为经济建设和社会发展服务", ["中华人民共和国档案法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_e1e500a7f7be_1 (e : Point → Fact) :
    review check_e1e500a7f7be_1 e = .consistent ↔
    e (.aim check_e1e500a7f7be_1.purpose) = .yes ∧ e (.localFacts check_e1e500a7f7be_1.locality) = .yes ∧
    (∀ s ∈ check_e1e500a7f7be_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e1e500a7f7be_1.general, e (.general s) = .yes) :=
  consistent_iff check_e1e500a7f7be_1 e
example : tests check_e1e500a7f7be_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第一条（节选）　为了加强对武夷山世界文化和自然遗产的保护，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_0bc4ca759e9e_1 : Rule :=
  ⟨"加强对武夷山世界文化和自然遗产的保护", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_0bc4ca759e9e_1 (e : Point → Fact) :
    review check_0bc4ca759e9e_1 e = .consistent ↔
    e (.aim check_0bc4ca759e9e_1.purpose) = .yes ∧ e (.localFacts check_0bc4ca759e9e_1.locality) = .yes ∧
    (∀ s ∈ check_0bc4ca759e9e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0bc4ca759e9e_1.general, e (.general s) = .yes) :=
  consistent_iff check_0bc4ca759e9e_1 e
example : tests check_0bc4ca759e9e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第一条（节选）　为了加强农作物和林木种质资源保护和利用，规范品种选育、种子生产经营和管理行为，发展现代种业，提高种子质量，保障供种安全、粮食安全和生态安全，维护品种选育者、种子生产经营者和使用者的合法权益，促进农业、林业发展和乡村振兴，根据《中华人民共和国种子法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8bdf4ba8a836_1 : Rule :=
  ⟨"加强农作物和林木种质资源保护和利用，规范品种选育、种子生产经营和管理行为，发展现代种业，提高种子质量，保障供种安全、粮食安全和生态安全，维护品种选育者、种子生产经营者和使用者的合法权益，促进农业、林业发展和乡村振兴", ["中华人民共和国种子法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_8bdf4ba8a836_1 (e : Point → Fact) :
    review check_8bdf4ba8a836_1 e = .consistent ↔
    e (.aim check_8bdf4ba8a836_1.purpose) = .yes ∧ e (.localFacts check_8bdf4ba8a836_1.locality) = .yes ∧
    (∀ s ∈ check_8bdf4ba8a836_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8bdf4ba8a836_1.general, e (.general s) = .yes) :=
  consistent_iff check_8bdf4ba8a836_1 e
example : tests check_8bdf4ba8a836_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第一条（节选）　为了科学、有效地组织统计工作，防范和惩治统计造假、弄虚作假，保障统计资料的真实性、准确性、完整性和及时性，充分发挥统计在指导国民经济和服务经济社会发展中的重要作用，根据《中华人民共和国统计法》《中华人民共和国统计法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_94ec5413429e_1 : Rule :=
  ⟨"科学、有效地组织统计工作，防范和惩治统计造假、弄虚作假，保障统计资料的真实性、准确性、完整性和及时性，充分发挥统计在指导国民经济和服务经济社会发展中的重要作用", ["中华人民共和国统计法", "中华人民共和国统计法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_94ec5413429e_1 (e : Point → Fact) :
    review check_94ec5413429e_1 e = .consistent ↔
    e (.aim check_94ec5413429e_1.purpose) = .yes ∧ e (.localFacts check_94ec5413429e_1.locality) = .yes ∧
    (∀ s ∈ check_94ec5413429e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_94ec5413429e_1.general, e (.general s) = .yes) :=
  consistent_iff check_94ec5413429e_1 e
example : tests check_94ec5413429e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第一条（节选）　为加强行政事业性收费管理，规范收费行为，保护公民、法人和其他组织的合法权益，促进廉政建设，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_f3d71c1a3787_1 : Rule :=
  ⟨"加强行政事业性收费管理，规范收费行为，保护公民、法人和其他组织的合法权益，促进廉政建设", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_f3d71c1a3787_1 (e : Point → Fact) :
    review check_f3d71c1a3787_1 e = .consistent ↔
    e (.aim check_f3d71c1a3787_1.purpose) = .yes ∧ e (.localFacts check_f3d71c1a3787_1.locality) = .yes ∧
    (∀ s ∈ check_f3d71c1a3787_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f3d71c1a3787_1.general, e (.general s) = .yes) :=
  consistent_iff check_f3d71c1a3787_1 e
example : tests check_f3d71c1a3787_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第一条（节选）　为了规范行政执法行为，保护公民、法人和其他组织的合法权益，推进依法行政，建设法治政府，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_10af3cef6da8_1 : Rule :=
  ⟨"规范行政执法行为，保护公民、法人和其他组织的合法权益，推进依法行政，建设法治政府", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_10af3cef6da8_1 (e : Point → Fact) :
    review check_10af3cef6da8_1 e = .consistent ↔
    e (.aim check_10af3cef6da8_1.purpose) = .yes ∧ e (.localFacts check_10af3cef6da8_1.locality) = .yes ∧
    (∀ s ∈ check_10af3cef6da8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10af3cef6da8_1.general, e (.general s) = .yes) :=
  consistent_iff check_10af3cef6da8_1 e
example : tests check_10af3cef6da8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《福建省街道人大工作委员会工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef503c2f24
原文节选
第一条（节选）　为了保障街道人大工作委员会依法履行职责，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本省实际，制定本规定。
制定目的与具名依据核对
-/
def check_aa408d0115d7_1 : Rule :=
  ⟨"保障街道人大工作委员会依法履行职责", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合本省实际"⟩
theorem rule_aa408d0115d7_1 (e : Point → Fact) :
    review check_aa408d0115d7_1 e = .consistent ↔
    e (.aim check_aa408d0115d7_1.purpose) = .yes ∧ e (.localFacts check_aa408d0115d7_1.locality) = .yes ∧
    (∀ s ∈ check_aa408d0115d7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa408d0115d7_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa408d0115d7_1 e
example : tests check_aa408d0115d7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第一条（节选）　为了加强对闽台关系档案的保护，守护两岸共同历史记忆，发挥闽台关系档案在反映两岸同胞同根同源、同文同种中的作用，深化两岸融合发展，促进两岸同胞心灵契合，铸牢中华民族共同体意识，根据《中华人民共和国档案法》《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ed8422b99659_1 : Rule :=
  ⟨"加强对闽台关系档案的保护，守护两岸共同历史记忆，发挥闽台关系档案在反映两岸同胞同根同源、同文同种中的作用，深化两岸融合发展，促进两岸同胞心灵契合，铸牢中华民族共同体意识", ["中华人民共和国档案法", "中华人民共和国档案法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ed8422b99659_1 (e : Point → Fact) :
    review check_ed8422b99659_1 e = .consistent ↔
    e (.aim check_ed8422b99659_1.purpose) = .yes ∧ e (.localFacts check_ed8422b99659_1.locality) = .yes ∧
    (∀ s ∈ check_ed8422b99659_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ed8422b99659_1.general, e (.general s) = .yes) :=
  consistent_iff check_ed8422b99659_1 e
example : tests check_ed8422b99659_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第一条（节选）　为了践行习近平生态文明思想，落实绿水青山就是金山银山理念，加强闽江、九龙江流域生态环境保护和修复，提高资源合理利用效益，保障生态安全，推动国家生态文明试验区（福建）建设，促进经济社会可持续发展，实现人与自然和谐共生，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c69bb6a47609_1 : Rule :=
  ⟨"践行习近平生态文明思想，落实绿水青山就是金山银山理念，加强闽江、九龙江流域生态环境保护和修复，提高资源合理利用效益，保障生态安全，推动国家生态文明试验区（福建）建设，促进经济社会可持续发展，实现人与自然和谐共生", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_c69bb6a47609_1 (e : Point → Fact) :
    review check_c69bb6a47609_1 e = .consistent ↔
    e (.aim check_c69bb6a47609_1.purpose) = .yes ∧ e (.localFacts check_c69bb6a47609_1.locality) = .yes ∧
    (∀ s ∈ check_c69bb6a47609_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c69bb6a47609_1.general, e (.general s) = .yes) :=
  consistent_iff check_c69bb6a47609_1 e
example : tests check_c69bb6a47609_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
