import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第一条（节选）　为了加强和规范人民调解工作，及时调解民间纠纷，维护社会安定，促进社会和谐，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_d4b4f63cb8ab_1 : Rule :=
  ⟨"加强和规范人民调解工作，及时调解民间纠纷，维护社会安定，促进社会和谐", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_d4b4f63cb8ab_1 (e : Point → Fact) :
    review check_d4b4f63cb8ab_1 e = .consistent ↔
    e (.aim check_d4b4f63cb8ab_1.purpose) = .yes ∧ e (.localFacts check_d4b4f63cb8ab_1.locality) = .yes ∧
    (∀ s ∈ check_d4b4f63cb8ab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d4b4f63cb8ab_1.general, e (.general s) = .yes) :=
  consistent_iff check_d4b4f63cb8ab_1 e
example : tests check_d4b4f63cb8ab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省价格条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afdb9f67646
原文节选
第一条（节选）　为了规范价格行为，保持市场价格总水平基本稳定，保护消费者和经营者的合法权益，促进经济和社会全面协调可持续发展，根据《中华人民共和国价格法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a3d6ad48f021_1 : Rule :=
  ⟨"规范价格行为，保持市场价格总水平基本稳定，保护消费者和经营者的合法权益，促进经济和社会全面协调可持续发展", ["中华人民共和国价格法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_a3d6ad48f021_1 (e : Point → Fact) :
    review check_a3d6ad48f021_1 e = .consistent ↔
    e (.aim check_a3d6ad48f021_1.purpose) = .yes ∧ e (.localFacts check_a3d6ad48f021_1.locality) = .yes ∧
    (∀ s ∈ check_a3d6ad48f021_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a3d6ad48f021_1.general, e (.general s) = .yes) :=
  consistent_iff check_a3d6ad48f021_1 e
example : tests check_a3d6ad48f021_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第一条（节选）　为了促进企业技术改造，优化投资结构，推进传统产业转型升级，推动产业高端化、智能化、绿色化发展，因地制宜发展新质生产力，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_df579f29d354_1 : Rule :=
  ⟨"促进企业技术改造，优化投资结构，推进传统产业转型升级，推动产业高端化、智能化、绿色化发展，因地制宜发展新质生产力", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_df579f29d354_1 (e : Point → Fact) :
    review check_df579f29d354_1 e = .consistent ↔
    e (.aim check_df579f29d354_1.purpose) = .yes ∧ e (.localFacts check_df579f29d354_1.locality) = .yes ∧
    (∀ s ∈ check_df579f29d354_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_df579f29d354_1.general, e (.general s) = .yes) :=
  consistent_iff check_df579f29d354_1 e
example : tests check_df579f29d354_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第一条（节选）　为了促进战略性新兴产业集聚发展，引领传统产业转型升级，建设创新型现代产业体系，推动经济保持中高速增长、产业迈向中高端水平，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_7e7f5cd456b2_1 : Rule :=
  ⟨"促进战略性新兴产业集聚发展，引领传统产业转型升级，建设创新型现代产业体系，推动经济保持中高速增长、产业迈向中高端水平", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_7e7f5cd456b2_1 (e : Point → Fact) :
    review check_7e7f5cd456b2_1 e = .consistent ↔
    e (.aim check_7e7f5cd456b2_1.purpose) = .yes ∧ e (.localFacts check_7e7f5cd456b2_1.locality) = .yes ∧
    (∀ s ∈ check_7e7f5cd456b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7e7f5cd456b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_7e7f5cd456b2_1 e
example : tests check_7e7f5cd456b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第一条（节选）　为了保护和促进台湾同胞在本省投资，根据《中华人民共和国台湾同胞投资保护法》及有关法律、行政法规，结合本省实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_e4eaec802e44_1 : Rule :=
  ⟨"保护和促进台湾同胞在本省投资", ["中华人民共和国台湾同胞投资保护法"], some "及有关法律、行政法规", "结合本省实际情况"⟩
theorem rule_e4eaec802e44_1 (e : Point → Fact) :
    review check_e4eaec802e44_1 e = .consistent ↔
    e (.aim check_e4eaec802e44_1.purpose) = .yes ∧ e (.localFacts check_e4eaec802e44_1.locality) = .yes ∧
    (∀ s ∈ check_e4eaec802e44_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4eaec802e44_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4eaec802e44_1 e
example : tests check_e4eaec802e44_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第一条（节选）　为了规范公证活动，发挥公证的服务、沟通、证明、监督作用，预防和减少纠纷，保障自然人、法人或者其他组织的合法权益，根据《中华人民共和国公证法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_76c26e2caae5_1 : Rule :=
  ⟨"规范公证活动，发挥公证的服务、沟通、证明、监督作用，预防和减少纠纷，保障自然人、法人或者其他组织的合法权益", ["中华人民共和国公证法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_76c26e2caae5_1 (e : Point → Fact) :
    review check_76c26e2caae5_1 e = .consistent ↔
    e (.aim check_76c26e2caae5_1.purpose) = .yes ∧ e (.localFacts check_76c26e2caae5_1.locality) = .yes ∧
    (∀ s ∈ check_76c26e2caae5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_76c26e2caae5_1.general, e (.general s) = .yes) :=
  consistent_iff check_76c26e2caae5_1 e
example : tests check_76c26e2caae5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第一条（节选）　为了规范律师执业行为，保障律师依法执业，根据《中华人民共和国律师法》和有关法律、行政法规，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_24e6fb19d3e7_1 : Rule :=
  ⟨"规范律师执业行为，保障律师依法执业", ["中华人民共和国律师法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_24e6fb19d3e7_1 (e : Point → Fact) :
    review check_24e6fb19d3e7_1 e = .consistent ↔
    e (.aim check_24e6fb19d3e7_1.purpose) = .yes ∧ e (.localFacts check_24e6fb19d3e7_1.locality) = .yes ∧
    (∀ s ∈ check_24e6fb19d3e7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_24e6fb19d3e7_1.general, e (.general s) = .yes) :=
  consistent_iff check_24e6fb19d3e7_1 e
example : tests check_24e6fb19d3e7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第一条（节选）　为了加强内部审计工作，规范内部审计行为，改善经济管理，促进廉政建设，根据《中华人民共和国审计法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_403083af73ea_1 : Rule :=
  ⟨"加强内部审计工作，规范内部审计行为，改善经济管理，促进廉政建设", ["中华人民共和国审计法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_403083af73ea_1 (e : Point → Fact) :
    review check_403083af73ea_1 e = .consistent ↔
    e (.aim check_403083af73ea_1.purpose) = .yes ∧ e (.localFacts check_403083af73ea_1.locality) = .yes ∧
    (∀ s ∈ check_403083af73ea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_403083af73ea_1.general, e (.general s) = .yes) :=
  consistent_iff check_403083af73ea_1 e
example : tests check_403083af73ea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第一条（节选）　为了公正及时处理劳动人事争议，保护当事人合法权益，促进劳动人事关系和谐稳定，根据《中华人民共和国劳动争议调解仲裁法》《中华人民共和国人民调解法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5546a2343297_1 : Rule :=
  ⟨"公正及时处理劳动人事争议，保护当事人合法权益，促进劳动人事关系和谐稳定", ["中华人民共和国劳动争议调解仲裁法", "中华人民共和国人民调解法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_5546a2343297_1 (e : Point → Fact) :
    review check_5546a2343297_1 e = .consistent ↔
    e (.aim check_5546a2343297_1.purpose) = .yes ∧ e (.localFacts check_5546a2343297_1.locality) = .yes ∧
    (∀ s ∈ check_5546a2343297_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5546a2343297_1.general, e (.general s) = .yes) :=
  consistent_iff check_5546a2343297_1 e
example : tests check_5546a2343297_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第一条（节选）　为了鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人、受赠人和受益人的合法权益，促进公益事业的发展，根据《中华人民共和国公益事业捐赠法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0cd88a91fe5b_1 : Rule :=
  ⟨"鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人、受赠人和受益人的合法权益，促进公益事业的发展", ["中华人民共和国公益事业捐赠法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_0cd88a91fe5b_1 (e : Point → Fact) :
    review check_0cd88a91fe5b_1 e = .consistent ↔
    e (.aim check_0cd88a91fe5b_1.purpose) = .yes ∧ e (.localFacts check_0cd88a91fe5b_1.locality) = .yes ∧
    (∀ s ∈ check_0cd88a91fe5b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0cd88a91fe5b_1.general, e (.general s) = .yes) :=
  consistent_iff check_0cd88a91fe5b_1 e
example : tests check_0cd88a91fe5b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第一条（节选）　为保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争，保护经营者和消费者的合法权益，依据《中华人民共和国反不正当竞争法》等有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_9dac0ab1fb2e_1 : Rule :=
  ⟨"保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争，保护经营者和消费者的合法权益", ["中华人民共和国反不正当竞争法"], some "等有关法律、法规的规定", "结合本省实际"⟩
theorem rule_9dac0ab1fb2e_1 (e : Point → Fact) :
    review check_9dac0ab1fb2e_1 e = .consistent ↔
    e (.aim check_9dac0ab1fb2e_1.purpose) = .yes ∧ e (.localFacts check_9dac0ab1fb2e_1.locality) = .yes ∧
    (∀ s ∈ check_9dac0ab1fb2e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9dac0ab1fb2e_1.general, e (.general s) = .yes) :=
  consistent_iff check_9dac0ab1fb2e_1 e
example : tests check_9dac0ab1fb2e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第一条（节选）　为了做好我省各级人民代表大会及其常务委员会选举和任免地方国家机关工作人员等相关工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本省实际，制定本规定。
制定目的与具名依据核对
-/
def check_9f16616b1ed6_1 : Rule :=
  ⟨"做好我省各级人民代表大会及其常务委员会选举和任免地方国家机关工作人员等相关工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], none, "结合本省实际"⟩
theorem rule_9f16616b1ed6_1 (e : Point → Fact) :
    review check_9f16616b1ed6_1 e = .consistent ↔
    e (.aim check_9f16616b1ed6_1.purpose) = .yes ∧ e (.localFacts check_9f16616b1ed6_1.locality) = .yes ∧
    (∀ s ∈ check_9f16616b1ed6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9f16616b1ed6_1.general, e (.general s) = .yes) :=
  consistent_iff check_9f16616b1ed6_1 e
example : tests check_9f16616b1ed6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第一条（节选）　为了加强和改进本省各级人民代表大会常务委员会依法监督司法工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等法律的有关规定，结合本省实际，制定本规定。
制定目的与混合依据核对
-/
def check_2610cae826b7_1 : Rule :=
  ⟨"加强和改进本省各级人民代表大会常务委员会依法监督司法工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等法律的有关规定", "结合本省实际"⟩
theorem rule_2610cae826b7_1 (e : Point → Fact) :
    review check_2610cae826b7_1 e = .consistent ↔
    e (.aim check_2610cae826b7_1.purpose) = .yes ∧ e (.localFacts check_2610cae826b7_1.locality) = .yes ∧
    (∀ s ∈ check_2610cae826b7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2610cae826b7_1.general, e (.general s) = .yes) :=
  consistent_iff check_2610cae826b7_1 e
example : tests check_2610cae826b7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第一条（节选）　为保障土地所有者和使用者的合法权益，正确、合理地处理土地权属争议，依据有关法律、法规规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_a790cf29f769_1 : Rule :=
  ⟨"保障土地所有者和使用者的合法权益，正确、合理地处理土地权属争议", [], some "有关法律、法规规定", "结合本省实际"⟩
theorem rule_a790cf29f769_1 (e : Point → Fact) :
    review check_a790cf29f769_1 e = .consistent ↔
    e (.aim check_a790cf29f769_1.purpose) = .yes ∧ e (.localFacts check_a790cf29f769_1.locality) = .yes ∧
    (∀ s ∈ check_a790cf29f769_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a790cf29f769_1.general, e (.general s) = .yes) :=
  consistent_iff check_a790cf29f769_1 e
example : tests check_a790cf29f769_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第一条（节选）　为了规范土地监督检查行为，落实最严格的耕地保护制度，促进土地节约集约利用，维护土地管理秩序，根据《中华人民共和国土地管理法》《中华人民共和国土地管理法实施条例》和有关法律、行政法规规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6cdff15f2dab_1 : Rule :=
  ⟨"规范土地监督检查行为，落实最严格的耕地保护制度，促进土地节约集约利用，维护土地管理秩序", ["中华人民共和国土地管理法", "中华人民共和国土地管理法实施条例"], some "和有关法律、行政法规规定", "结合本省实际"⟩
theorem rule_6cdff15f2dab_1 (e : Point → Fact) :
    review check_6cdff15f2dab_1 e = .consistent ↔
    e (.aim check_6cdff15f2dab_1.purpose) = .yes ∧ e (.localFacts check_6cdff15f2dab_1.locality) = .yes ∧
    (∀ s ∈ check_6cdff15f2dab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6cdff15f2dab_1.general, e (.general s) = .yes) :=
  consistent_iff check_6cdff15f2dab_1 e
example : tests check_6cdff15f2dab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第一条（节选）　为了促进多元化解纠纷工作，增进社会和谐，构建共建共治共享的社会治理格局，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_45e59abc919f_1 : Rule :=
  ⟨"促进多元化解纠纷工作，增进社会和谐，构建共建共治共享的社会治理格局", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_45e59abc919f_1 (e : Point → Fact) :
    review check_45e59abc919f_1 e = .consistent ↔
    e (.aim check_45e59abc919f_1.purpose) = .yes ∧ e (.localFacts check_45e59abc919f_1.locality) = .yes ∧
    (∀ s ∈ check_45e59abc919f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_45e59abc919f_1.general, e (.general s) = .yes) :=
  consistent_iff check_45e59abc919f_1 e
example : tests check_45e59abc919f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第一条（节选）　为了发挥数据要素的作用，发展数字经济，创新社会治理，保障数据安全，建设数字江淮，加快数字化发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_c9e07fee6bf6_1 : Rule :=
  ⟨"发挥数据要素的作用，发展数字经济，创新社会治理，保障数据安全，建设数字江淮，加快数字化发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_c9e07fee6bf6_1 (e : Point → Fact) :
    review check_c9e07fee6bf6_1 e = .consistent ↔
    e (.aim check_c9e07fee6bf6_1.purpose) = .yes ∧ e (.localFacts check_c9e07fee6bf6_1.locality) = .yes ∧
    (∀ s ∈ check_c9e07fee6bf6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c9e07fee6bf6_1.general, e (.general s) = .yes) :=
  consistent_iff check_c9e07fee6bf6_1 e
example : tests check_c9e07fee6bf6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第一条（节选）　为了加强城市居民委员会的建设，由城市居民群众依法办理自己的事情，促进城市基层社会主义民主和城市社会主义物质文明、精神文明建设的发展，根据《中华人民共和国城市居民委员会组织法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_207c37535c43_1 : Rule :=
  ⟨"加强城市居民委员会的建设，由城市居民群众依法办理自己的事情，促进城市基层社会主义民主和城市社会主义物质文明、精神文明建设的发展", ["中华人民共和国城市居民委员会组织法"], none, "结合本省实际"⟩
theorem rule_207c37535c43_1 (e : Point → Fact) :
    review check_207c37535c43_1 e = .consistent ↔
    e (.aim check_207c37535c43_1.purpose) = .yes ∧ e (.localFacts check_207c37535c43_1.locality) = .yes ∧
    (∀ s ∈ check_207c37535c43_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_207c37535c43_1.general, e (.general s) = .yes) :=
  consistent_iff check_207c37535c43_1 e
example : tests check_207c37535c43_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第一条（节选）　为了促进就业，根据《中华人民共和国就业促进法》和有关法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_f70dffa541a2_1 : Rule :=
  ⟨"促进就业", ["中华人民共和国就业促进法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_f70dffa541a2_1 (e : Point → Fact) :
    review check_f70dffa541a2_1 e = .consistent ↔
    e (.aim check_f70dffa541a2_1.purpose) = .yes ∧ e (.localFacts check_f70dffa541a2_1.locality) = .yes ∧
    (∀ s ∈ check_f70dffa541a2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f70dffa541a2_1.general, e (.general s) = .yes) :=
  consistent_iff check_f70dffa541a2_1 e
example : tests check_f70dffa541a2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_e5efa481b26e_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本省实际"⟩
theorem rule_e5efa481b26e_1 (e : Point → Fact) :
    review check_e5efa481b26e_1 e = .consistent ↔
    e (.aim check_e5efa481b26e_1.purpose) = .yes ∧ e (.localFacts check_e5efa481b26e_1.locality) = .yes ∧
    (∀ s ∈ check_e5efa481b26e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e5efa481b26e_1.general, e (.general s) = .yes) :=
  consistent_iff check_e5efa481b26e_1 e
example : tests check_e5efa481b26e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第一条（节选）　为了规范烟草专卖行为，维护消费者权益，保护烟叶种植、烟草制品生产经营者的合法权益，保证国家和地方财政收入，根据《中华人民共和国烟草专卖法》等法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_88171c16cdfe_1 : Rule :=
  ⟨"规范烟草专卖行为，维护消费者权益，保护烟叶种植、烟草制品生产经营者的合法权益，保证国家和地方财政收入", ["中华人民共和国烟草专卖法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_88171c16cdfe_1 (e : Point → Fact) :
    review check_88171c16cdfe_1 e = .consistent ↔
    e (.aim check_88171c16cdfe_1.purpose) = .yes ∧ e (.localFacts check_88171c16cdfe_1.locality) = .yes ∧
    (∀ s ∈ check_88171c16cdfe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_88171c16cdfe_1.general, e (.general s) = .yes) :=
  consistent_iff check_88171c16cdfe_1 e
example : tests check_88171c16cdfe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第一条（节选）　为了促进家庭教育发展，引导全社会注重家庭、注重家教、注重家风，保障未成年人健康成长，增进家庭幸福、社会和谐，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_129b2d25c469_1 : Rule :=
  ⟨"促进家庭教育发展，引导全社会注重家庭、注重家教、注重家风，保障未成年人健康成长，增进家庭幸福、社会和谐", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_129b2d25c469_1 (e : Point → Fact) :
    review check_129b2d25c469_1 e = .consistent ↔
    e (.aim check_129b2d25c469_1.purpose) = .yes ∧ e (.localFacts check_129b2d25c469_1.locality) = .yes ∧
    (∀ s ∈ check_129b2d25c469_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_129b2d25c469_1.general, e (.general s) = .yes) :=
  consistent_iff check_129b2d25c469_1 e
example : tests check_129b2d25c469_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第一条（节选）　为了规范文化经营和管理行为，保障文化市场的健康有序，发展文化产业，繁荣文化事业，促进社会主义精神文明建设，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_fe34fe33036a_1 : Rule :=
  ⟨"规范文化经营和管理行为，保障文化市场的健康有序，发展文化产业，繁荣文化事业，促进社会主义精神文明建设", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_fe34fe33036a_1 (e : Point → Fact) :
    review check_fe34fe33036a_1 e = .consistent ↔
    e (.aim check_fe34fe33036a_1.purpose) = .yes ∧ e (.localFacts check_fe34fe33036a_1.locality) = .yes ∧
    (∀ s ∈ check_fe34fe33036a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe34fe33036a_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe34fe33036a_1 e
example : tests check_fe34fe33036a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第一条（节选）　为了强化新能源汽车产业链上下协同联动，优化产业空间布局，促进新能源汽车产业集群建设，推动新能源汽车产业高质量发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_935fed87757d_1 : Rule :=
  ⟨"强化新能源汽车产业链上下协同联动，优化产业空间布局，促进新能源汽车产业集群建设，推动新能源汽车产业高质量发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_935fed87757d_1 (e : Point → Fact) :
    review check_935fed87757d_1 e = .consistent ↔
    e (.aim check_935fed87757d_1.purpose) = .yes ∧ e (.localFacts check_935fed87757d_1.locality) = .yes ∧
    (∀ s ∈ check_935fed87757d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_935fed87757d_1.general, e (.general s) = .yes) :=
  consistent_iff check_935fed87757d_1 e
example : tests check_935fed87757d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_c64f875be52e_1 : Rule :=
  ⟨"保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人", ["中华人民共和国未成年人保护法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_c64f875be52e_1 (e : Point → Fact) :
    review check_c64f875be52e_1 e = .consistent ↔
    e (.aim check_c64f875be52e_1.purpose) = .yes ∧ e (.localFacts check_c64f875be52e_1.locality) = .yes ∧
    (∀ s ∈ check_c64f875be52e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c64f875be52e_1.general, e (.general s) = .yes) :=
  consistent_iff check_c64f875be52e_1 e
example : tests check_c64f875be52e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保障和促进林长制实施，加强生态文明建设，根据《中华人民共和国森林法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_9cdf638a6ef6_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保障和促进林长制实施，加强生态文明建设", ["中华人民共和国森林法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_9cdf638a6ef6_1 (e : Point → Fact) :
    review check_9cdf638a6ef6_1 e = .consistent ↔
    e (.aim check_9cdf638a6ef6_1.purpose) = .yes ∧ e (.localFacts check_9cdf638a6ef6_1.locality) = .yes ∧
    (∀ s ∈ check_9cdf638a6ef6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9cdf638a6ef6_1.general, e (.general s) = .yes) :=
  consistent_iff check_9cdf638a6ef6_1 e
example : tests check_9cdf638a6ef6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等充分地参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_37b92f9c4313_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等充分地参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_37b92f9c4313_1 (e : Point → Fact) :
    review check_37b92f9c4313_1 e = .consistent ↔
    e (.aim check_37b92f9c4313_1.purpose) = .yes ∧ e (.localFacts check_37b92f9c4313_1.locality) = .yes ∧
    (∀ s ∈ check_37b92f9c4313_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_37b92f9c4313_1.general, e (.general s) = .yes) :=
  consistent_iff check_37b92f9c4313_1 e
example : tests check_37b92f9c4313_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第一条（节选）　为了加强水文管理，规范水文工作，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会的可持续发展，根据《中华人民共和国水法》《中华人民共和国水文条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bca1ff00ceb9_1 : Rule :=
  ⟨"加强水文管理，规范水文工作，为开发、利用、节约、保护水资源和防灾减灾服务，促进经济社会的可持续发展", ["中华人民共和国水法", "中华人民共和国水文条例"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_bca1ff00ceb9_1 (e : Point → Fact) :
    review check_bca1ff00ceb9_1 e = .consistent ↔
    e (.aim check_bca1ff00ceb9_1.purpose) = .yes ∧ e (.localFacts check_bca1ff00ceb9_1.locality) = .yes ∧
    (∀ s ∈ check_bca1ff00ceb9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bca1ff00ceb9_1.general, e (.general s) = .yes) :=
  consistent_iff check_bca1ff00ceb9_1 e
example : tests check_bca1ff00ceb9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第一条（节选）　为了促进绿色建筑发展，规范绿色建筑活动，节约资源，降低碳排放，促进碳中和，推进生态文明建设，改善人居环境，根据《中华人民共和国建筑法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f0a440e9a47d_1 : Rule :=
  ⟨"促进绿色建筑发展，规范绿色建筑活动，节约资源，降低碳排放，促进碳中和，推进生态文明建设，改善人居环境", ["中华人民共和国建筑法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_f0a440e9a47d_1 (e : Point → Fact) :
    review check_f0a440e9a47d_1 e = .consistent ↔
    e (.aim check_f0a440e9a47d_1.purpose) = .yes ∧ e (.localFacts check_f0a440e9a47d_1.locality) = .yes ∧
    (∀ s ∈ check_f0a440e9a47d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f0a440e9a47d_1.general, e (.general s) = .yes) :=
  consistent_iff check_f0a440e9a47d_1 e
example : tests check_f0a440e9a47d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第一条（节选）　为了建立和完善行政执法监督机制，防止和纠正违法或者不适当的行政执法行为，保障公民、法人和其他组织的合法权益，全面推进依法行政，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8caffbd33df9_1 : Rule :=
  ⟨"建立和完善行政执法监督机制，防止和纠正违法或者不适当的行政执法行为，保障公民、法人和其他组织的合法权益，全面推进依法行政", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_8caffbd33df9_1 (e : Point → Fact) :
    review check_8caffbd33df9_1 e = .consistent ↔
    e (.aim check_8caffbd33df9_1.purpose) = .yes ∧ e (.localFacts check_8caffbd33df9_1.locality) = .yes ∧
    (∀ s ∈ check_8caffbd33df9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8caffbd33df9_1.general, e (.general s) = .yes) :=
  consistent_iff check_8caffbd33df9_1 e
example : tests check_8caffbd33df9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《安徽省非煤矿山管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ce3c069c
原文节选
第一条（节选）　为了规范非煤矿山生产建设行为，加强非煤矿山管理，促进安全生产，推动生态文明建设和经济社会可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_9a6a6185dab3_1 : Rule :=
  ⟨"规范非煤矿山生产建设行为，加强非煤矿山管理，促进安全生产，推动生态文明建设和经济社会可持续发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_9a6a6185dab3_1 (e : Point → Fact) :
    review check_9a6a6185dab3_1 e = .consistent ↔
    e (.aim check_9a6a6185dab3_1.purpose) = .yes ∧ e (.localFacts check_9a6a6185dab3_1.locality) = .yes ∧
    (∀ s ∈ check_9a6a6185dab3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9a6a6185dab3_1.general, e (.general s) = .yes) :=
  consistent_iff check_9a6a6185dab3_1 e
example : tests check_9a6a6185dab3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
