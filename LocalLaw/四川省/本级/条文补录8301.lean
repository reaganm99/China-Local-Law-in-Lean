import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第一条（节选）　为了加强农业技术推广服务，促进农业科研成果转化和实用技术推广应用，推动农业结构调整，转变农业发展方式，推进农业现代化，根据《中华人民共和国农业技术推广法》等法律法规的规定，结合四川省实际，制定本实施办法。
制定目的与混合依据核对
-/
def check_ad07597c7608_1 : Rule :=
  ⟨"加强农业技术推广服务，促进农业科研成果转化和实用技术推广应用，推动农业结构调整，转变农业发展方式，推进农业现代化", ["中华人民共和国农业技术推广法"], some "等法律法规的规定", "结合四川省实际"⟩
theorem rule_ad07597c7608_1 (e : Point → Fact) :
    review check_ad07597c7608_1 e = .consistent ↔
    e (.aim check_ad07597c7608_1.purpose) = .yes ∧ e (.localFacts check_ad07597c7608_1.locality) = .yes ∧
    (∀ s ∈ check_ad07597c7608_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ad07597c7608_1.general, e (.general s) = .yes) :=
  consistent_iff check_ad07597c7608_1 e
example : tests check_ad07597c7608_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第一条（节选）　为了规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社的发展，保护农民专业合作社及其成员的合法权益，推进农业农村现代化，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，结合四川省实际，制定本办法。
制定目的与混合依据核对
-/
def check_9c84d3cee64d_1 : Rule :=
  ⟨"规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社的发展，保护农民专业合作社及其成员的合法权益，推进农业农村现代化", ["中华人民共和国农民专业合作社法"], some "等有关法律、行政法规", "结合四川省实际"⟩
theorem rule_9c84d3cee64d_1 (e : Point → Fact) :
    review check_9c84d3cee64d_1 e = .consistent ↔
    e (.aim check_9c84d3cee64d_1.purpose) = .yes ∧ e (.localFacts check_9c84d3cee64d_1.locality) = .yes ∧
    (∀ s ∈ check_9c84d3cee64d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9c84d3cee64d_1.general, e (.general s) = .yes) :=
  consistent_iff check_9c84d3cee64d_1 e
example : tests check_9c84d3cee64d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》，结合四川省实际，制定本实施办法。
制定目的与具名依据核对
-/
def check_140b3322df49_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合四川省实际"⟩
theorem rule_140b3322df49_1 (e : Point → Fact) :
    review check_140b3322df49_1 e = .consistent ↔
    e (.aim check_140b3322df49_1.purpose) = .yes ∧ e (.localFacts check_140b3322df49_1.locality) = .yes ∧
    (∀ s ∈ check_140b3322df49_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_140b3322df49_1.general, e (.general s) = .yes) :=
  consistent_iff check_140b3322df49_1 e
example : tests check_140b3322df49_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第一条（节选）　为维护残疾人合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等法律、法规，结合四川省实际，制定本实施办法。
制定目的与混合依据核对
-/
def check_37f5db8a9828_1 : Rule :=
  ⟨"维护残疾人合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等法律、法规", "结合四川省实际"⟩
theorem rule_37f5db8a9828_1 (e : Point → Fact) :
    review check_37f5db8a9828_1 e = .consistent ↔
    e (.aim check_37f5db8a9828_1.purpose) = .yes ∧ e (.localFacts check_37f5db8a9828_1.locality) = .yes ∧
    (∀ s ∈ check_37f5db8a9828_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_37f5db8a9828_1.general, e (.general s) = .yes) :=
  consistent_iff check_37f5db8a9828_1 e
example : tests check_37f5db8a9828_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第一条（节选）　为了规范四川省人民代表大会常务委员会任免国家机关工作人员的工作，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律的有关规定，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_18882679a19f_1 : Rule :=
  ⟨"规范四川省人民代表大会常务委员会任免国家机关工作人员的工作", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "等法律的有关规定", "结合四川省实际"⟩
theorem rule_18882679a19f_1 (e : Point → Fact) :
    review check_18882679a19f_1 e = .consistent ↔
    e (.aim check_18882679a19f_1.purpose) = .yes ∧ e (.localFacts check_18882679a19f_1.locality) = .yes ∧
    (∀ s ∈ check_18882679a19f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_18882679a19f_1.general, e (.general s) = .yes) :=
  consistent_iff check_18882679a19f_1 e
example : tests check_18882679a19f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d470743ac
原文节选
第一条（节选）　为了规范四川省人民代表大会常务委员会讨论、决定重大事项的行为，根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的规定，结合四川省实际，制定本规定。
制定目的与具名依据核对
-/
def check_efa39aeb7dc5_1 : Rule :=
  ⟨"规范四川省人民代表大会常务委员会讨论、决定重大事项的行为", ["中华人民共和国宪法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合四川省实际"⟩
theorem rule_efa39aeb7dc5_1 (e : Point → Fact) :
    review check_efa39aeb7dc5_1 e = .consistent ↔
    e (.aim check_efa39aeb7dc5_1.purpose) = .yes ∧ e (.localFacts check_efa39aeb7dc5_1.locality) = .yes ∧
    (∀ s ∈ check_efa39aeb7dc5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_efa39aeb7dc5_1.general, e (.general s) = .yes) :=
  consistent_iff check_efa39aeb7dc5_1 e
example : tests check_efa39aeb7dc5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第一条（节选）　为了规范人民调解活动，及时调解社会矛盾纠纷，维护社会稳定，促进社会和谐，根据有关法律、法规的规定，结合四川省实际，制定本条例。
制定目的与概括依据核对
-/
def check_93e482a949c5_1 : Rule :=
  ⟨"规范人民调解活动，及时调解社会矛盾纠纷，维护社会稳定，促进社会和谐", [], some "有关法律、法规的规定", "结合四川省实际"⟩
theorem rule_93e482a949c5_1 (e : Point → Fact) :
    review check_93e482a949c5_1 e = .consistent ↔
    e (.aim check_93e482a949c5_1.purpose) = .yes ∧ e (.localFacts check_93e482a949c5_1.locality) = .yes ∧
    (∀ s ∈ check_93e482a949c5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_93e482a949c5_1.general, e (.general s) = .yes) :=
  consistent_iff check_93e482a949c5_1 e
example : tests check_93e482a949c5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第一条（节选）　为了规范供销合作社的组织和行为，维护供销合作社及其社员的合法权益，推动供销合作事业发展，服务乡村振兴和农业农村现代化，根据《中华人民共和国民法典》、《中华人民共和国乡村振兴促进法》等相关法律、行政法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cb02cc99a150_1 : Rule :=
  ⟨"规范供销合作社的组织和行为，维护供销合作社及其社员的合法权益，推动供销合作事业发展，服务乡村振兴和农业农村现代化", ["中华人民共和国民法典", "中华人民共和国乡村振兴促进法"], some "等相关法律、行政法规", "结合四川省实际"⟩
theorem rule_cb02cc99a150_1 (e : Point → Fact) :
    review check_cb02cc99a150_1 e = .consistent ↔
    e (.aim check_cb02cc99a150_1.purpose) = .yes ∧ e (.localFacts check_cb02cc99a150_1.locality) = .yes ∧
    (∀ s ∈ check_cb02cc99a150_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cb02cc99a150_1.general, e (.general s) = .yes) :=
  consistent_iff check_cb02cc99a150_1 e
example : tests check_cb02cc99a150_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第一条（节选）　为了丰富完善现代公共法律服务体系，加强和规范公共法律服务，提高公共法律服务水平和能力，满足人民群众日益增长的公共法律服务需求，以高质量法律服务助推高质量发展，推进治理体系和治理能力现代化，根据有关法律、行政法规，结合四川省实际，制定本条例。
制定目的与概括依据核对
-/
def check_711c07427cd1_1 : Rule :=
  ⟨"丰富完善现代公共法律服务体系，加强和规范公共法律服务，提高公共法律服务水平和能力，满足人民群众日益增长的公共法律服务需求，以高质量法律服务助推高质量发展，推进治理体系和治理能力现代化", [], some "有关法律、行政法规", "结合四川省实际"⟩
theorem rule_711c07427cd1_1 (e : Point → Fact) :
    review check_711c07427cd1_1 e = .consistent ↔
    e (.aim check_711c07427cd1_1.purpose) = .yes ∧ e (.localFacts check_711c07427cd1_1.locality) = .yes ∧
    (∀ s ∈ check_711c07427cd1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_711c07427cd1_1.general, e (.general s) = .yes) :=
  consistent_iff check_711c07427cd1_1 e
example : tests check_711c07427cd1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第一条（节选）　为了鼓励和规范华侨捐赠行为，保护当事人的合法权益，促进公益事业的发展，根据《中华人民共和国公益事业捐赠法》等法律、法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_98f9dab39c31_1 : Rule :=
  ⟨"鼓励和规范华侨捐赠行为，保护当事人的合法权益，促进公益事业的发展", ["中华人民共和国公益事业捐赠法"], some "等法律、法规", "结合四川省实际"⟩
theorem rule_98f9dab39c31_1 (e : Point → Fact) :
    review check_98f9dab39c31_1 e = .consistent ↔
    e (.aim check_98f9dab39c31_1.purpose) = .yes ∧ e (.localFacts check_98f9dab39c31_1.locality) = .yes ∧
    (∀ s ∈ check_98f9dab39c31_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_98f9dab39c31_1.general, e (.general s) = .yes) :=
  consistent_iff check_98f9dab39c31_1 e
example : tests check_98f9dab39c31_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第一条（节选）　为了促进社会主义市场经济健康发展，鼓励和保护公平竞争，弘扬社会主义核心价值观，制止不正当竞争行为，保护经营者和消费者的合法权益，优化营商环境，根据《中华人民共和国反不正当竞争法》和有关法律、行政法规的规定，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4b3d5bda42de_1 : Rule :=
  ⟨"促进社会主义市场经济健康发展，鼓励和保护公平竞争，弘扬社会主义核心价值观，制止不正当竞争行为，保护经营者和消费者的合法权益，优化营商环境", ["中华人民共和国反不正当竞争法"], some "和有关法律、行政法规的规定", "结合四川省实际"⟩
theorem rule_4b3d5bda42de_1 (e : Point → Fact) :
    review check_4b3d5bda42de_1 e = .consistent ↔
    e (.aim check_4b3d5bda42de_1.purpose) = .yes ∧ e (.localFacts check_4b3d5bda42de_1.locality) = .yes ∧
    (∀ s ∈ check_4b3d5bda42de_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4b3d5bda42de_1.general, e (.general s) = .yes) :=
  consistent_iff check_4b3d5bda42de_1 e
example : tests check_4b3d5bda42de_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第一条（节选）　为了加强嘉陵江流域生态环境保护和修复，促进资源合理高效利用，主动融入和服务长江经济带发展战略，促进绿色发展，保障生态安全，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》等法律、行政法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2776517efd7d_1 : Rule :=
  ⟨"加强嘉陵江流域生态环境保护和修复，促进资源合理高效利用，主动融入和服务长江经济带发展战略，促进绿色发展，保障生态安全，实现人与自然和谐共生", ["中华人民共和国生态环境法典", "中华人民共和国长江保护法"], some "等法律、行政法规", "结合四川省实际"⟩
theorem rule_2776517efd7d_1 (e : Point → Fact) :
    review check_2776517efd7d_1 e = .consistent ↔
    e (.aim check_2776517efd7d_1.purpose) = .yes ∧ e (.localFacts check_2776517efd7d_1.locality) = .yes ∧
    (∀ s ∈ check_2776517efd7d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2776517efd7d_1.general, e (.general s) = .yes) :=
  consistent_iff check_2776517efd7d_1 e
example : tests check_2776517efd7d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第一条（节选）　为了加强地方金融监管，防控金融风险，维护金融秩序，促进金融发展，服务实体经济，根据有关法律、行政法规，结合四川省实际，制定本条例。
制定目的与概括依据核对
-/
def check_11fdf6b33132_1 : Rule :=
  ⟨"加强地方金融监管，防控金融风险，维护金融秩序，促进金融发展，服务实体经济", [], some "有关法律、行政法规", "结合四川省实际"⟩
theorem rule_11fdf6b33132_1 (e : Point → Fact) :
    review check_11fdf6b33132_1 e = .consistent ↔
    e (.aim check_11fdf6b33132_1.purpose) = .yes ∧ e (.localFacts check_11fdf6b33132_1.locality) = .yes ∧
    (∀ s ∈ check_11fdf6b33132_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_11fdf6b33132_1.general, e (.general s) = .yes) :=
  consistent_iff check_11fdf6b33132_1 e
example : tests check_11fdf6b33132_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第一条（节选）　为了规范城镇排水行为，保障排水设施安全正常运行，防治水污染和城镇内涝灾害，治理和保护水环境，根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_54a1352e089c_1 : Rule :=
  ⟨"规范城镇排水行为，保障排水设施安全正常运行，防治水污染和城镇内涝灾害，治理和保护水环境", ["中华人民共和国生态环境法典", "城镇排水与污水处理条例"], some "等法律法规", "结合四川省实际"⟩
theorem rule_54a1352e089c_1 (e : Point → Fact) :
    review check_54a1352e089c_1 e = .consistent ↔
    e (.aim check_54a1352e089c_1.purpose) = .yes ∧ e (.localFacts check_54a1352e089c_1.locality) = .yes ∧
    (∀ s ∈ check_54a1352e089c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_54a1352e089c_1.general, e (.general s) = .yes) :=
  consistent_iff check_54a1352e089c_1 e
example : tests check_54a1352e089c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第一条（节选）　为持续有效保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会发展与环境保护相协调，根据《中华人民共和国生态环境法典》等法律、法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f8489137bad8_1 : Rule :=
  ⟨"持续有效保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会发展与环境保护相协调", ["中华人民共和国生态环境法典"], some "等法律、法规", "结合四川省实际"⟩
theorem rule_f8489137bad8_1 (e : Point → Fact) :
    review check_f8489137bad8_1 e = .consistent ↔
    e (.aim check_f8489137bad8_1.purpose) = .yes ∧ e (.localFacts check_f8489137bad8_1.locality) = .yes ∧
    (∀ s ∈ check_f8489137bad8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f8489137bad8_1.general, e (.general s) = .yes) :=
  consistent_iff check_f8489137bad8_1 e
example : tests check_f8489137bad8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人，根据《中华人民共和国家庭教育促进法》等法律、行政法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d190300b76ac_1 : Rule :=
  ⟨"发扬中华民族重视家庭教育的优良传统，引导全社会注重家庭、家教、家风，增进家庭幸福与社会和谐，培养德智体美劳全面发展的社会主义建设者和接班人", ["中华人民共和国家庭教育促进法"], some "等法律、行政法规", "结合四川省实际"⟩
theorem rule_d190300b76ac_1 (e : Point → Fact) :
    review check_d190300b76ac_1 e = .consistent ↔
    e (.aim check_d190300b76ac_1.purpose) = .yes ∧ e (.localFacts check_d190300b76ac_1.locality) = .yes ∧
    (∀ s ∈ check_d190300b76ac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d190300b76ac_1.general, e (.general s) = .yes) :=
  consistent_iff check_d190300b76ac_1 e
example : tests check_d190300b76ac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第一条（节选）　为规范技术交易行为，繁荣技术市场，保障技术交易人的合法权益，促进科技成果转化，促进技术进步和经济发展，根据国家有关法律、法规，结合四川省实际，制定本条例。
制定目的与概括依据核对
-/
def check_fa9f1e9728de_1 : Rule :=
  ⟨"规范技术交易行为，繁荣技术市场，保障技术交易人的合法权益，促进科技成果转化，促进技术进步和经济发展", [], some "国家有关法律、法规", "结合四川省实际"⟩
theorem rule_fa9f1e9728de_1 (e : Point → Fact) :
    review check_fa9f1e9728de_1 e = .consistent ↔
    e (.aim check_fa9f1e9728de_1.purpose) = .yes ∧ e (.localFacts check_fa9f1e9728de_1.locality) = .yes ∧
    (∀ s ∈ check_fa9f1e9728de_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fa9f1e9728de_1.general, e (.general s) = .yes) :=
  consistent_iff check_fa9f1e9728de_1 e
example : tests check_fa9f1e9728de_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第一条（节选）　为加强和规范政府投资建设项目审计监督，根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》等法律、法规的规定，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cf9894ad5548_1 : Rule :=
  ⟨"加强和规范政府投资建设项目审计监督", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], some "等法律、法规的规定", "结合四川省实际"⟩
theorem rule_cf9894ad5548_1 (e : Point → Fact) :
    review check_cf9894ad5548_1 e = .consistent ↔
    e (.aim check_cf9894ad5548_1.purpose) = .yes ∧ e (.localFacts check_cf9894ad5548_1.locality) = .yes ∧
    (∀ s ∈ check_cf9894ad5548_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cf9894ad5548_1.general, e (.general s) = .yes) :=
  consistent_iff check_cf9894ad5548_1 e
example : tests check_cf9894ad5548_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第一条（节选）　为了保证教育法律、法规、规章和国家教育方针、政策的贯彻执行，提高教育质量，促进教育公平，立德树人，推动教育事业科学发展，根据《中华人民共和国教育法》《教育督导条例》等法律、法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_caffaa55116a_1 : Rule :=
  ⟨"保证教育法律、法规、规章和国家教育方针、政策的贯彻执行，提高教育质量，促进教育公平，立德树人，推动教育事业科学发展", ["中华人民共和国教育法", "教育督导条例"], some "等法律、法规", "结合四川省实际"⟩
theorem rule_caffaa55116a_1 (e : Point → Fact) :
    review check_caffaa55116a_1 e = .consistent ↔
    e (.aim check_caffaa55116a_1.purpose) = .yes ∧ e (.localFacts check_caffaa55116a_1.locality) = .yes ∧
    (∀ s ∈ check_caffaa55116a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_caffaa55116a_1.general, e (.general s) = .yes) :=
  consistent_iff check_caffaa55116a_1 e
example : tests check_caffaa55116a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第一条（节选）　为践行绿水青山就是金山银山理念，加快长江黄河上游生态屏障建设，促进森林旅游产业和地方经济的发展，规范全省森林公园的保护、管理和利用，根据《中华人民共和国森林法》、《中华人民共和国森林法实施条例》等法律、法规，结合我省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ff6dbec764d2_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，加快长江黄河上游生态屏障建设，促进森林旅游产业和地方经济的发展，规范全省森林公园的保护、管理和利用", ["中华人民共和国森林法", "中华人民共和国森林法实施条例"], some "等法律、法规", "结合我省实际"⟩
theorem rule_ff6dbec764d2_1 (e : Point → Fact) :
    review check_ff6dbec764d2_1 e = .consistent ↔
    e (.aim check_ff6dbec764d2_1.purpose) = .yes ∧ e (.localFacts check_ff6dbec764d2_1.locality) = .yes ∧
    (∀ s ∈ check_ff6dbec764d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ff6dbec764d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_ff6dbec764d2_1 e
example : tests check_ff6dbec764d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第一条（节选）　为了保障河湖长制实施，加强河湖管理保护，落实绿色发展理念，推进生态文明建设，筑牢长江、黄河上游生态屏障，根据《中华人民共和国生态环境法典》、《中华人民共和国长江保护法》、《中华人民共和国黄河保护法》等法律法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f73a5d331b4b_1 : Rule :=
  ⟨"保障河湖长制实施，加强河湖管理保护，落实绿色发展理念，推进生态文明建设，筑牢长江、黄河上游生态屏障", ["中华人民共和国生态环境法典", "中华人民共和国长江保护法", "中华人民共和国黄河保护法"], some "等法律法规", "结合四川省实际"⟩
theorem rule_f73a5d331b4b_1 (e : Point → Fact) :
    review check_f73a5d331b4b_1 e = .consistent ↔
    e (.aim check_f73a5d331b4b_1.purpose) = .yes ∧ e (.localFacts check_f73a5d331b4b_1.locality) = .yes ∧
    (∀ s ∈ check_f73a5d331b4b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f73a5d331b4b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f73a5d331b4b_1 e
example : tests check_f73a5d331b4b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，推进科技创新和科技成果转化，培育发展新质生产力，加快建设具有全国影响力的科技创新中心和西部地区创新高地，以科技创新支撑和引领经济社会高质量发展，根据《中华人民共和国科学技术进步法》等法律、行政法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f741a7a60715_1 : Rule :=
  ⟨"全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，推进科技创新和科技成果转化，培育发展新质生产力，加快建设具有全国影响力的科技创新中心和西部地区创新高地，以科技创新支撑和引领经济社会高质量发展", ["中华人民共和国科学技术进步法"], some "等法律、行政法规", "结合四川省实际"⟩
theorem rule_f741a7a60715_1 (e : Point → Fact) :
    review check_f741a7a60715_1 e = .consistent ↔
    e (.aim check_f741a7a60715_1.purpose) = .yes ∧ e (.localFacts check_f741a7a60715_1.locality) = .yes ∧
    (∀ s ∈ check_f741a7a60715_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f741a7a60715_1.general, e (.general s) = .yes) :=
  consistent_iff check_f741a7a60715_1 e
example : tests check_f741a7a60715_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第一条（节选）　为了建立稳定协调的劳动关系，规范平等协商和签定集体合同行为，维护职工和企业的合法权益，促进企业发展，根据有关法律法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_88b13df21348_1 : Rule :=
  ⟨"建立稳定协调的劳动关系，规范平等协商和签定集体合同行为，维护职工和企业的合法权益，促进企业发展", [], some "有关法律法规的规定", "结合本省实际"⟩
theorem rule_88b13df21348_1 (e : Point → Fact) :
    review check_88b13df21348_1 e = .consistent ↔
    e (.aim check_88b13df21348_1.purpose) = .yes ∧ e (.localFacts check_88b13df21348_1.locality) = .yes ∧
    (∀ s ∈ check_88b13df21348_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88b13df21348_1.general, e (.general s) = .yes) :=
  consistent_iff check_88b13df21348_1 e
example : tests check_88b13df21348_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第一条（节选）　为了加强对预算的审查监督，规范政府收支行为，强化预算约束，促进和保障经济社会健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律、法规，结合四川省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d224da2c6165_1 : Rule :=
  ⟨"加强对预算的审查监督，规范政府收支行为，强化预算约束，促进和保障经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律、法规", "结合四川省实际"⟩
theorem rule_d224da2c6165_1 (e : Point → Fact) :
    review check_d224da2c6165_1 e = .consistent ↔
    e (.aim check_d224da2c6165_1.purpose) = .yes ∧ e (.localFacts check_d224da2c6165_1.locality) = .yes ∧
    (∀ s ∈ check_d224da2c6165_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d224da2c6165_1.general, e (.general s) = .yes) :=
  consistent_iff check_d224da2c6165_1 e
example : tests check_d224da2c6165_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
