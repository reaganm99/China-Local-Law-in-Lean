import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第一条（节选）　为了优化中小企业发展环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，激发中小企业活力和创造力，支持中小企业创新创业，促进中小企业健康发展，扩大城乡就业，根据《中华人民共和国中小企业促进法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_579466a734db_1 : Rule :=
  ⟨"优化中小企业发展环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，激发中小企业活力和创造力，支持中小企业创新创业，促进中小企业健康发展，扩大城乡就业", ["中华人民共和国中小企业促进法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_579466a734db_1 (e : Point → Fact) :
    review check_579466a734db_1 e = .consistent ↔
    e (.aim check_579466a734db_1.purpose) = .yes ∧ e (.localFacts check_579466a734db_1.locality) = .yes ∧
    (∀ s ∈ check_579466a734db_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_579466a734db_1.general, e (.general s) = .yes) :=
  consistent_iff check_579466a734db_1 e
example : tests check_579466a734db_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第一条（节选）　为促进散装水泥发展，提高建设工程质量，节约资源和能源，保护环境，增加经济、社会效益，根据《中华人民共和国循环经济促进法》、《中华人民共和国清洁生产促进法》等法律规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7511d632e827_1 : Rule :=
  ⟨"促进散装水泥发展，提高建设工程质量，节约资源和能源，保护环境，增加经济、社会效益", ["中华人民共和国循环经济促进法", "中华人民共和国清洁生产促进法"], some "等法律规定", "结合本省实际"⟩
theorem rule_7511d632e827_1 (e : Point → Fact) :
    review check_7511d632e827_1 e = .consistent ↔
    e (.aim check_7511d632e827_1.purpose) = .yes ∧ e (.localFacts check_7511d632e827_1.locality) = .yes ∧
    (∀ s ∈ check_7511d632e827_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7511d632e827_1.general, e (.general s) = .yes) :=
  consistent_iff check_7511d632e827_1 e
example : tests check_7511d632e827_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第一条（节选）　为加强内部审计工作，规范内部审计行为，维护经济秩序，促进廉政建设，提高经济效益，根据《中华人民共和国审计法》和有关法律、法规规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b8a8b0246b34_1 : Rule :=
  ⟨"加强内部审计工作，规范内部审计行为，维护经济秩序，促进廉政建设，提高经济效益", ["中华人民共和国审计法"], some "和有关法律、法规规定", "结合本省实际"⟩
theorem rule_b8a8b0246b34_1 (e : Point → Fact) :
    review check_b8a8b0246b34_1 e = .consistent ↔
    e (.aim check_b8a8b0246b34_1.purpose) = .yes ∧ e (.localFacts check_b8a8b0246b34_1.locality) = .yes ∧
    (∀ s ∈ check_b8a8b0246b34_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b8a8b0246b34_1.general, e (.general s) = .yes) :=
  consistent_iff check_b8a8b0246b34_1 e
example : tests check_b8a8b0246b34_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第一条（节选）　为规范农村扶贫开发工作，推动农村贫困人口脱贫致富，加快农村贫困地区经济和社会发展，全面建成小康社会，根据相关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_3fe91283670b_1 : Rule :=
  ⟨"规范农村扶贫开发工作，推动农村贫困人口脱贫致富，加快农村贫困地区经济和社会发展，全面建成小康社会", [], some "相关法律、法规", "结合本省实际"⟩
theorem rule_3fe91283670b_1 (e : Point → Fact) :
    review check_3fe91283670b_1 e = .consistent ↔
    e (.aim check_3fe91283670b_1.purpose) = .yes ∧ e (.localFacts check_3fe91283670b_1.locality) = .yes ∧
    (∀ s ∈ check_3fe91283670b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3fe91283670b_1.general, e (.general s) = .yes) :=
  consistent_iff check_3fe91283670b_1 e
example : tests check_3fe91283670b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第一条（节选）　为维护社会主义市场经济秩序，制止不正当价格行为和牟取暴利，保护消费者和经营者的合法权益，根据《中华人民共和国价格法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5381e953ac77_1 : Rule :=
  ⟨"维护社会主义市场经济秩序，制止不正当价格行为和牟取暴利，保护消费者和经营者的合法权益", ["中华人民共和国价格法"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_5381e953ac77_1 (e : Point → Fact) :
    review check_5381e953ac77_1 e = .consistent ↔
    e (.aim check_5381e953ac77_1.purpose) = .yes ∧ e (.localFacts check_5381e953ac77_1.locality) = .yes ∧
    (∀ s ∈ check_5381e953ac77_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5381e953ac77_1.general, e (.general s) = .yes) :=
  consistent_iff check_5381e953ac77_1 e
example : tests check_5381e953ac77_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第一条（节选）　为保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，根据《中华人民共和国反不正当竞争法》和有关法律、法规规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_edfff2d48ad5_1 : Rule :=
  ⟨"保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益", ["中华人民共和国反不正当竞争法"], some "和有关法律、法规规定", "结合本省实际"⟩
theorem rule_edfff2d48ad5_1 (e : Point → Fact) :
    review check_edfff2d48ad5_1 e = .consistent ↔
    e (.aim check_edfff2d48ad5_1.purpose) = .yes ∧ e (.localFacts check_edfff2d48ad5_1.locality) = .yes ∧
    (∀ s ∈ check_edfff2d48ad5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_edfff2d48ad5_1.general, e (.general s) = .yes) :=
  consistent_iff check_edfff2d48ad5_1 e
example : tests check_edfff2d48ad5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省国家工作人员宪法宣誓办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合我省实际，制定本办法。
制定目的与具名依据核对
-/
def check_eeac87be37d4_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合我省实际"⟩
theorem rule_eeac87be37d4_1 (e : Point → Fact) :
    review check_eeac87be37d4_1 e = .consistent ↔
    e (.aim check_eeac87be37d4_1.purpose) = .yes ∧ e (.localFacts check_eeac87be37d4_1.locality) = .yes ∧
    (∀ s ∈ check_eeac87be37d4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eeac87be37d4_1.general, e (.general s) = .yes) :=
  consistent_iff check_eeac87be37d4_1 e
example : tests check_eeac87be37d4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第一条（节选）　为科学制定城乡规划，保障城乡规划有序实施，协调城乡空间布局，改善人居环境，提升城镇化发展的水平和质量，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2f5df1a2147b_1 : Rule :=
  ⟨"科学制定城乡规划，保障城乡规划有序实施，协调城乡空间布局，改善人居环境，提升城镇化发展的水平和质量，促进城乡经济社会全面协调可持续发展", ["中华人民共和国城乡规划法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_2f5df1a2147b_1 (e : Point → Fact) :
    review check_2f5df1a2147b_1 e = .consistent ↔
    e (.aim check_2f5df1a2147b_1.purpose) = .yes ∧ e (.localFacts check_2f5df1a2147b_1.locality) = .yes ∧
    (∀ s ∈ check_2f5df1a2147b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2f5df1a2147b_1.general, e (.general s) = .yes) :=
  consistent_iff check_2f5df1a2147b_1 e
example : tests check_2f5df1a2147b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第一条（节选）　为加强城市供用热管理，保障安全稳定供热，规范供热采暖行为，改善民生，节约能源，维护热用户、供热单位和热源单位的合法权益，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_4e963ceef32e_1 : Rule :=
  ⟨"加强城市供用热管理，保障安全稳定供热，规范供热采暖行为，改善民生，节约能源，维护热用户、供热单位和热源单位的合法权益", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_4e963ceef32e_1 (e : Point → Fact) :
    review check_4e963ceef32e_1 e = .consistent ↔
    e (.aim check_4e963ceef32e_1.purpose) = .yes ∧ e (.localFacts check_4e963ceef32e_1.locality) = .yes ∧
    (∀ s ∈ check_4e963ceef32e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4e963ceef32e_1.general, e (.general s) = .yes) :=
  consistent_iff check_4e963ceef32e_1 e
example : tests check_4e963ceef32e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第一条（节选）　为加强城市房地产开发管理，规范房地产开发行为，维护房地产开发当事人的合法权益，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》等法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cd1a5c8936f2_1 : Rule :=
  ⟨"加强城市房地产开发管理，规范房地产开发行为，维护房地产开发当事人的合法权益，促进房地产业的健康发展", ["中华人民共和国城市房地产管理法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_cd1a5c8936f2_1 (e : Point → Fact) :
    review check_cd1a5c8936f2_1 e = .consistent ↔
    e (.aim check_cd1a5c8936f2_1.purpose) = .yes ∧ e (.localFacts check_cd1a5c8936f2_1.locality) = .yes ∧
    (∀ s ∈ check_cd1a5c8936f2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cd1a5c8936f2_1.general, e (.general s) = .yes) :=
  consistent_iff check_cd1a5c8936f2_1 e
example : tests check_cd1a5c8936f2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第一条（节选）　为保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本省实际情况，制定本办法。
制定目的与具名依据核对
-/
def check_4a7fc570db0b_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本省实际情况"⟩
theorem rule_4a7fc570db0b_1 (e : Point → Fact) :
    review check_4a7fc570db0b_1 e = .consistent ↔
    e (.aim check_4a7fc570db0b_1.purpose) = .yes ∧ e (.localFacts check_4a7fc570db0b_1.locality) = .yes ∧
    (∀ s ∈ check_4a7fc570db0b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4a7fc570db0b_1.general, e (.general s) = .yes) :=
  consistent_iff check_4a7fc570db0b_1 e
example : tests check_4a7fc570db0b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第一条（节选）　为推动民族自治地方经济和社会发展，根据《中华人民共和国民族区域自治法》和《国务院实施〈中华人民共和国民族区域自治法〉若干规定》等法律、行政法规规定，结合我省实际，制定本办法。
制定目的与混合依据核对
-/
def check_4304734b002e_1 : Rule :=
  ⟨"推动民族自治地方经济和社会发展", ["中华人民共和国民族区域自治法", "国务院实施〈中华人民共和国民族区域自治法〉若干规定"], some "等法律、行政法规规定", "结合我省实际"⟩
theorem rule_4304734b002e_1 (e : Point → Fact) :
    review check_4304734b002e_1 e = .consistent ↔
    e (.aim check_4304734b002e_1.purpose) = .yes ∧ e (.localFacts check_4304734b002e_1.locality) = .yes ∧
    (∀ s ∈ check_4304734b002e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4304734b002e_1.general, e (.general s) = .yes) :=
  consistent_iff check_4304734b002e_1 e
example : tests check_4304734b002e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国种子法》条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145
原文节选
第一条（节选）　为了保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，维护种子生产经营者、使用者的合法权益，推动现代种业发展，促进农业和林业发展，保障粮食安全和生态安全，根据《中华人民共和国种子法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_9c206fe880b5_1 : Rule :=
  ⟨"保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，维护种子生产经营者、使用者的合法权益，推动现代种业发展，促进农业和林业发展，保障粮食安全和生态安全", ["中华人民共和国种子法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_9c206fe880b5_1 (e : Point → Fact) :
    review check_9c206fe880b5_1 e = .consistent ↔
    e (.aim check_9c206fe880b5_1.purpose) = .yes ∧ e (.localFacts check_9c206fe880b5_1.locality) = .yes ∧
    (∀ s ∈ check_9c206fe880b5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9c206fe880b5_1.general, e (.general s) = .yes) :=
  consistent_iff check_9c206fe880b5_1 e
example : tests check_9c206fe880b5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第一条（节选）　为了加强和规范机关事务管理工作，保障机关正常运行，提高资产使用效能，降低机关运行成本，建设节约型机关，推动机关事务工作高质量发展，更好服务党和国家中心工作，更好服务国家治理体系和治理能力现代化，根据相关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_cfbe950072cf_1 : Rule :=
  ⟨"加强和规范机关事务管理工作，保障机关正常运行，提高资产使用效能，降低机关运行成本，建设节约型机关，推动机关事务工作高质量发展，更好服务党和国家中心工作，更好服务国家治理体系和治理能力现代化", [], some "相关法律、行政法规", "结合本省实际"⟩
theorem rule_cfbe950072cf_1 (e : Point → Fact) :
    review check_cfbe950072cf_1 e = .consistent ↔
    e (.aim check_cfbe950072cf_1.purpose) = .yes ∧ e (.localFacts check_cfbe950072cf_1.locality) = .yes ∧
    (∀ s ∈ check_cfbe950072cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cfbe950072cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_cfbe950072cf_1 e
example : tests check_cfbe950072cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第一条（节选）　为了保障和促进林长制实施，保护和发展林草资源，加强生态文明建设，筑牢北方生态安全屏障，推进绿色龙江、美丽龙江建设，根据《中华人民共和国森林法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_08e2b34a6958_1 : Rule :=
  ⟨"保障和促进林长制实施，保护和发展林草资源，加强生态文明建设，筑牢北方生态安全屏障，推进绿色龙江、美丽龙江建设", ["中华人民共和国森林法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_08e2b34a6958_1 (e : Point → Fact) :
    review check_08e2b34a6958_1 e = .consistent ↔
    e (.aim check_08e2b34a6958_1.purpose) = .yes ∧ e (.localFacts check_08e2b34a6958_1.locality) = .yes ∧
    (∀ s ∈ check_08e2b34a6958_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_08e2b34a6958_1.general, e (.general s) = .yes) :=
  consistent_iff check_08e2b34a6958_1 e
example : tests check_08e2b34a6958_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第一条（节选）　为了加强档案工作，促进档案事业现代化建设，为本省高质量发展、可持续振兴服务，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ed81c7c294a7_1 : Rule :=
  ⟨"加强档案工作，促进档案事业现代化建设，为本省高质量发展、可持续振兴服务", ["中华人民共和国档案法", "中华人民共和国档案法实施条例"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_ed81c7c294a7_1 (e : Point → Fact) :
    review check_ed81c7c294a7_1 e = .consistent ↔
    e (.aim check_ed81c7c294a7_1.purpose) = .yes ∧ e (.localFacts check_ed81c7c294a7_1.locality) = .yes ∧
    (∀ s ∈ check_ed81c7c294a7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ed81c7c294a7_1.general, e (.general s) = .yes) :=
  consistent_iff check_ed81c7c294a7_1 e
example : tests check_ed81c7c294a7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第一条（节选）　为了维护和保障残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0c10d98d54c1_1 : Rule :=
  ⟨"维护和保障残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_0c10d98d54c1_1 (e : Point → Fact) :
    review check_0c10d98d54c1_1 e = .consistent ↔
    e (.aim check_0c10d98d54c1_1.purpose) = .yes ∧ e (.localFacts check_0c10d98d54c1_1.locality) = .yes ∧
    (∀ s ∈ check_0c10d98d54c1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0c10d98d54c1_1.general, e (.general s) = .yes) :=
  consistent_iff check_0c10d98d54c1_1 e
example : tests check_0c10d98d54c1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285
原文节选
第一条（节选）　为加强清真食品的生产、经营、管理，增进民族团结，铸牢中华民族共同体意识，根据有关法律法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_08b29f66ad82_1 : Rule :=
  ⟨"加强清真食品的生产、经营、管理，增进民族团结，铸牢中华民族共同体意识", [], some "有关法律法规", "结合本省实际"⟩
theorem rule_08b29f66ad82_1 (e : Point → Fact) :
    review check_08b29f66ad82_1 e = .consistent ↔
    e (.aim check_08b29f66ad82_1.purpose) = .yes ∧ e (.localFacts check_08b29f66ad82_1.locality) = .yes ∧
    (∀ s ∈ check_08b29f66ad82_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_08b29f66ad82_1.general, e (.general s) = .yes) :=
  consistent_iff check_08b29f66ad82_1 e
example : tests check_08b29f66ad82_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第一条（节选）　为了营造公平、公正的纳税环境，保护纳税人合法权益，规范税收行为，促进经济和社会发展，根据《中华人民共和国税收征收管理法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_edb296c1ed6e_1 : Rule :=
  ⟨"营造公平、公正的纳税环境，保护纳税人合法权益，规范税收行为，促进经济和社会发展", ["中华人民共和国税收征收管理法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_edb296c1ed6e_1 (e : Point → Fact) :
    review check_edb296c1ed6e_1 e = .consistent ↔
    e (.aim check_edb296c1ed6e_1.purpose) = .yes ∧ e (.localFacts check_edb296c1ed6e_1.locality) = .yes ∧
    (∀ s ∈ check_edb296c1ed6e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_edb296c1ed6e_1.general, e (.general s) = .yes) :=
  consistent_iff check_edb296c1ed6e_1 e
example : tests check_edb296c1ed6e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第一条（节选）　为保护耕地资源，保持耕地数量，提高耕地质量，改善耕地生态环境，促进农业可持续发展，维护国家粮食安全，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》、《基本农田保护条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cb770fcd9e39_1 : Rule :=
  ⟨"保护耕地资源，保持耕地数量，提高耕地质量，改善耕地生态环境，促进农业可持续发展，维护国家粮食安全", ["中华人民共和国农业法", "中华人民共和国土地管理法", "基本农田保护条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_cb770fcd9e39_1 (e : Point → Fact) :
    review check_cb770fcd9e39_1 e = .consistent ↔
    e (.aim check_cb770fcd9e39_1.purpose) = .yes ∧ e (.localFacts check_cb770fcd9e39_1.locality) = .yes ∧
    (∀ s ∈ check_cb770fcd9e39_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cb770fcd9e39_1.general, e (.general s) = .yes) :=
  consistent_iff check_cb770fcd9e39_1 e
example : tests check_cb770fcd9e39_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第一条（节选）　为规范行政执法和行政执法监督行为，保障法律、法规、规章实施，维护公民、法人和其他组织的合法权益，推进依法行政，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_ab04127999c6_1 : Rule :=
  ⟨"规范行政执法和行政执法监督行为，保障法律、法规、规章实施，维护公民、法人和其他组织的合法权益，推进依法行政", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_ab04127999c6_1 (e : Point → Fact) :
    review check_ab04127999c6_1 e = .consistent ↔
    e (.aim check_ab04127999c6_1.purpose) = .yes ∧ e (.localFacts check_ab04127999c6_1.locality) = .yes ∧
    (∀ s ∈ check_ab04127999c6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab04127999c6_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab04127999c6_1 e
example : tests check_ab04127999c6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第一条（节选）　为了加强和规范调解工作，有效化解社会矛盾纠纷，提升社会治理效能，维护社会和谐稳定，根据《中华人民共和国人民调解法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_018ffe94b876_1 : Rule :=
  ⟨"加强和规范调解工作，有效化解社会矛盾纠纷，提升社会治理效能，维护社会和谐稳定", ["中华人民共和国人民调解法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_018ffe94b876_1 (e : Point → Fact) :
    review check_018ffe94b876_1 e = .consistent ↔
    e (.aim check_018ffe94b876_1.purpose) = .yes ∧ e (.localFacts check_018ffe94b876_1.locality) = .yes ∧
    (∀ s ∈ check_018ffe94b876_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_018ffe94b876_1.general, e (.general s) = .yes) :=
  consistent_iff check_018ffe94b876_1 e
example : tests check_018ffe94b876_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第一条（节选）　为了规范平等协商和签订、履行集体合同的行为，明确集体合同双方当事人的权利和义务，维护劳动者的合法权益，构建和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《中华人民共和国工会法》等法律规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_13379cd1c1cf_1 : Rule :=
  ⟨"规范平等协商和签订、履行集体合同的行为，明确集体合同双方当事人的权利和义务，维护劳动者的合法权益，构建和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律规定", "结合本省实际"⟩
theorem rule_13379cd1c1cf_1 (e : Point → Fact) :
    review check_13379cd1c1cf_1 e = .consistent ↔
    e (.aim check_13379cd1c1cf_1.purpose) = .yes ∧ e (.localFacts check_13379cd1c1cf_1.locality) = .yes ∧
    (∀ s ∈ check_13379cd1c1cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_13379cd1c1cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_13379cd1c1cf_1 e
example : tests check_13379cd1c1cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第一条（节选）　为了促进革命老区振兴发展，弘扬老区精神，让老区人民过上更好生活，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_1c689c164d0a_1 : Rule :=
  ⟨"促进革命老区振兴发展，弘扬老区精神，让老区人民过上更好生活", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_1c689c164d0a_1 (e : Point → Fact) :
    review check_1c689c164d0a_1 e = .consistent ↔
    e (.aim check_1c689c164d0a_1.purpose) = .yes ∧ e (.localFacts check_1c689c164d0a_1.locality) = .yes ∧
    (∀ s ∈ check_1c689c164d0a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1c689c164d0a_1.general, e (.general s) = .yes) :=
  consistent_iff check_1c689c164d0a_1 e
example : tests check_1c689c164d0a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第一条（节选）　为了推动建立全面规范透明、标准科学、约束有力的预算制度，加强对预算的审查监督，规范政府收支行为，提高政府预算管理水平和财政资金使用绩效，促进经济社会高质量发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国预算法实施条例》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8cc466d56f62_1 : Rule :=
  ⟨"推动建立全面规范透明、标准科学、约束有力的预算制度，加强对预算的审查监督，规范政府收支行为，提高政府预算管理水平和财政资金使用绩效，促进经济社会高质量发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法", "中华人民共和国预算法实施条例"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_8cc466d56f62_1 (e : Point → Fact) :
    review check_8cc466d56f62_1 e = .consistent ↔
    e (.aim check_8cc466d56f62_1.purpose) = .yes ∧ e (.localFacts check_8cc466d56f62_1.locality) = .yes ∧
    (∀ s ∈ check_8cc466d56f62_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8cc466d56f62_1.general, e (.general s) = .yes) :=
  consistent_iff check_8cc466d56f62_1 e
example : tests check_8cc466d56f62_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第一条（节选）　为了保护好、利用好黑土地资源，防止黑土地数量减少、质量下降、生态功能退化，稳步恢复提升黑土地基础地力，促进资源可持续利用，维护生态平衡，保障国家粮食安全、生态安全，根据《中华人民共和国黑土地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_66727f392d76_1 : Rule :=
  ⟨"保护好、利用好黑土地资源，防止黑土地数量减少、质量下降、生态功能退化，稳步恢复提升黑土地基础地力，促进资源可持续利用，维护生态平衡，保障国家粮食安全、生态安全", ["中华人民共和国黑土地保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_66727f392d76_1 (e : Point → Fact) :
    review check_66727f392d76_1 e = .consistent ↔
    e (.aim check_66727f392d76_1.purpose) = .yes ∧ e (.localFacts check_66727f392d76_1.locality) = .yes ∧
    (∀ s ∈ check_66727f392d76_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_66727f392d76_1.general, e (.general s) = .yes) :=
  consistent_iff check_66727f392d76_1 e
example : tests check_66727f392d76_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
