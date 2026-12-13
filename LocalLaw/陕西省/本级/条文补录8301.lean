import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第一条（节选）　为了规范价格行为，维护市场价格秩序，保护消费者、经营者的合法权益和社会公共利益，根据《中华人民共和国价格法》及相关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1a4f310e09fc_1 : Rule :=
  ⟨"规范价格行为，维护市场价格秩序，保护消费者、经营者的合法权益和社会公共利益", ["中华人民共和国价格法"], some "及相关法律、行政法规", "结合本省实际"⟩
theorem rule_1a4f310e09fc_1 (e : Point → Fact) :
    review check_1a4f310e09fc_1 e = .consistent ↔
    e (.aim check_1a4f310e09fc_1.purpose) = .yes ∧ e (.localFacts check_1a4f310e09fc_1.locality) = .yes ∧
    (∀ s ∈ check_1a4f310e09fc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1a4f310e09fc_1.general, e (.general s) = .yes) :=
  consistent_iff check_1a4f310e09fc_1 e
example : tests check_1a4f310e09fc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第一条（节选）　为了规范企业与企业职工一方进行集体协商、签订集体合同的行为，维护双方的合法权益，根据《中华人民共和国劳动法》、《中华人民共和国工会法》及有关法律，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2ad3164c83ee_1 : Rule :=
  ⟨"规范企业与企业职工一方进行集体协商、签订集体合同的行为，维护双方的合法权益", ["中华人民共和国劳动法", "中华人民共和国工会法"], some "及有关法律", "结合本省实际"⟩
theorem rule_2ad3164c83ee_1 (e : Point → Fact) :
    review check_2ad3164c83ee_1 e = .consistent ↔
    e (.aim check_2ad3164c83ee_1.purpose) = .yes ∧ e (.localFacts check_2ad3164c83ee_1.locality) = .yes ∧
    (∀ s ∈ check_2ad3164c83ee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2ad3164c83ee_1.general, e (.general s) = .yes) :=
  consistent_iff check_2ad3164c83ee_1 e
example : tests check_2ad3164c83ee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第一条（节选）　为加强公路路政管理，规范公路路政管理行为，保障公路完好、安全、畅通，促进国民经济和社会发展，根据《中华人民共和国公路法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ac112346eb59_1 : Rule :=
  ⟨"加强公路路政管理，规范公路路政管理行为，保障公路完好、安全、畅通，促进国民经济和社会发展", ["中华人民共和国公路法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_ac112346eb59_1 (e : Point → Fact) :
    review check_ac112346eb59_1 e = .consistent ↔
    e (.aim check_ac112346eb59_1.purpose) = .yes ∧ e (.localFacts check_ac112346eb59_1.locality) = .yes ∧
    (∀ s ∈ check_ac112346eb59_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac112346eb59_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac112346eb59_1 e
example : tests check_ac112346eb59_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第一条（节选）　为了加强出租汽车客运管理，规范经营行为，提高服务质量，维护乘客、经营者、驾驶员及其他从业人员的合法权益，促进出租汽车行业健康有序发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_10a1aa0ae19d_1 : Rule :=
  ⟨"加强出租汽车客运管理，规范经营行为，提高服务质量，维护乘客、经营者、驾驶员及其他从业人员的合法权益，促进出租汽车行业健康有序发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_10a1aa0ae19d_1 (e : Point → Fact) :
    review check_10a1aa0ae19d_1 e = .consistent ↔
    e (.aim check_10a1aa0ae19d_1.purpose) = .yes ∧ e (.localFacts check_10a1aa0ae19d_1.locality) = .yes ∧
    (∀ s ∈ check_10a1aa0ae19d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10a1aa0ae19d_1.general, e (.general s) = .yes) :=
  consistent_iff check_10a1aa0ae19d_1 e
example : tests check_10a1aa0ae19d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第一条（节选）　为规范劳动监察行为，维护劳动者的合法权益，促进经济发展和社会稳定，根据《中华人民共和国劳动法》和有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_f5b1dab6d0c9_1 : Rule :=
  ⟨"规范劳动监察行为，维护劳动者的合法权益，促进经济发展和社会稳定", ["中华人民共和国劳动法"], some "和有关法律、法规", "结合本省实际"⟩
theorem rule_f5b1dab6d0c9_1 (e : Point → Fact) :
    review check_f5b1dab6d0c9_1 e = .consistent ↔
    e (.aim check_f5b1dab6d0c9_1.purpose) = .yes ∧ e (.localFacts check_f5b1dab6d0c9_1.locality) = .yes ∧
    (∀ s ∈ check_f5b1dab6d0c9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f5b1dab6d0c9_1.general, e (.general s) = .yes) :=
  consistent_iff check_f5b1dab6d0c9_1 e
example : tests check_f5b1dab6d0c9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第一条（节选）　为了加强国家建设项目的审计监督，规范投资行为，提高投资效益，促进廉政建设，根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_17f1625481ff_1 : Rule :=
  ⟨"加强国家建设项目的审计监督，规范投资行为，提高投资效益，促进廉政建设", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_17f1625481ff_1 (e : Point → Fact) :
    review check_17f1625481ff_1 e = .consistent ↔
    e (.aim check_17f1625481ff_1.purpose) = .yes ∧ e (.localFacts check_17f1625481ff_1.locality) = .yes ∧
    (∀ s ∈ check_17f1625481ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_17f1625481ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_17f1625481ff_1 e
example : tests check_17f1625481ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第一条（节选）　为保障城镇企业职工退休后的基本生活，根据《中华人民共和国劳动法》及有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2445d4f8a228_1 : Rule :=
  ⟨"保障城镇企业职工退休后的基本生活", ["中华人民共和国劳动法"], some "及有关法律、法规", "结合本省实际"⟩
theorem rule_2445d4f8a228_1 (e : Point → Fact) :
    review check_2445d4f8a228_1 e = .consistent ↔
    e (.aim check_2445d4f8a228_1.purpose) = .yes ∧ e (.localFacts check_2445d4f8a228_1.locality) = .yes ∧
    (∀ s ∈ check_2445d4f8a228_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2445d4f8a228_1.general, e (.general s) = .yes) :=
  consistent_iff check_2445d4f8a228_1 e
example : tests check_2445d4f8a228_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第一条（节选）　为了践行社会主义核心价值观，弘扬社会正气，倡导见义勇为精神，奖励和保护见义勇为人员，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_4ca281ff9f8d_1 : Rule :=
  ⟨"践行社会主义核心价值观，弘扬社会正气，倡导见义勇为精神，奖励和保护见义勇为人员", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_4ca281ff9f8d_1 (e : Point → Fact) :
    review check_4ca281ff9f8d_1 e = .consistent ↔
    e (.aim check_4ca281ff9f8d_1.purpose) = .yes ∧ e (.localFacts check_4ca281ff9f8d_1.locality) = .yes ∧
    (∀ s ∈ check_4ca281ff9f8d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4ca281ff9f8d_1.general, e (.general s) = .yes) :=
  consistent_iff check_4ca281ff9f8d_1 e
example : tests check_4ca281ff9f8d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第一条（节选）　为了规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社的高质量发展，保护农民专业合作社及其成员的合法权益，推进乡村振兴，实现农业农村现代化，根据《中华人民共和国农民专业合作社法》等有关法律、行政法规，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_b9076149f48b_1 : Rule :=
  ⟨"规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社的高质量发展，保护农民专业合作社及其成员的合法权益，推进乡村振兴，实现农业农村现代化", ["中华人民共和国农民专业合作社法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_b9076149f48b_1 (e : Point → Fact) :
    review check_b9076149f48b_1 e = .consistent ↔
    e (.aim check_b9076149f48b_1.purpose) = .yes ∧ e (.localFacts check_b9076149f48b_1.locality) = .yes ∧
    (∀ s ∈ check_b9076149f48b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b9076149f48b_1.general, e (.general s) = .yes) :=
  consistent_iff check_b9076149f48b_1 e
example : tests check_b9076149f48b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第一条（节选）　为了保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_30bb1f1dd100_1 : Rule :=
  ⟨"保障农村村民实行自治，由村民依法办理自己的事情，发展农村基层民主，维护村民的合法权益，促进社会主义新农村建设", ["中华人民共和国村民委员会组织法"], none, "结合本省实际"⟩
theorem rule_30bb1f1dd100_1 (e : Point → Fact) :
    review check_30bb1f1dd100_1 e = .consistent ↔
    e (.aim check_30bb1f1dd100_1.purpose) = .yes ∧ e (.localFacts check_30bb1f1dd100_1.locality) = .yes ∧
    (∀ s ∈ check_30bb1f1dd100_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30bb1f1dd100_1.general, e (.general s) = .yes) :=
  consistent_iff check_30bb1f1dd100_1 e
example : tests check_30bb1f1dd100_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第一条（节选）　为维护残疾人的合法权益，尊重和保障残疾人的人格尊严，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_bed25dc007e5_1 : Rule :=
  ⟨"维护残疾人的合法权益，尊重和保障残疾人的人格尊严，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], none, "结合本省实际"⟩
theorem rule_bed25dc007e5_1 (e : Point → Fact) :
    review check_bed25dc007e5_1 e = .consistent ↔
    e (.aim check_bed25dc007e5_1.purpose) = .yes ∧ e (.localFacts check_bed25dc007e5_1.locality) = .yes ∧
    (∀ s ∈ check_bed25dc007e5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bed25dc007e5_1.general, e (.general s) = .yes) :=
  consistent_iff check_bed25dc007e5_1 e
example : tests check_bed25dc007e5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第一条（节选）　为了规范律师执业行为，保障律师依法执业，发挥律师在推进全面依法治国中的作用，根据《中华人民共和国律师法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_90dd1051502b_1 : Rule :=
  ⟨"规范律师执业行为，保障律师依法执业，发挥律师在推进全面依法治国中的作用", ["中华人民共和国律师法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_90dd1051502b_1 (e : Point → Fact) :
    review check_90dd1051502b_1 e = .consistent ↔
    e (.aim check_90dd1051502b_1.purpose) = .yes ∧ e (.localFacts check_90dd1051502b_1.locality) = .yes ∧
    (∀ s ∈ check_90dd1051502b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_90dd1051502b_1.general, e (.general s) = .yes) :=
  consistent_iff check_90dd1051502b_1 e
example : tests check_90dd1051502b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第一条（节选）　为了加强档案管理，有效保护和利用档案，为经济社会发展服务，根据《中华人民共和国档案法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_39788490fa08_1 : Rule :=
  ⟨"加强档案管理，有效保护和利用档案，为经济社会发展服务", ["中华人民共和国档案法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_39788490fa08_1 (e : Point → Fact) :
    review check_39788490fa08_1 e = .consistent ↔
    e (.aim check_39788490fa08_1.purpose) = .yes ∧ e (.localFacts check_39788490fa08_1.locality) = .yes ∧
    (∀ s ∈ check_39788490fa08_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_39788490fa08_1.general, e (.general s) = .yes) :=
  consistent_iff check_39788490fa08_1 e
example : tests check_39788490fa08_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，加快国土绿化，保障森林生态安全，建设生态文明，实现人与自然和谐共生，根据《中华人民共和国森林法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d5a3e04a9e1a_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，保护、培育和合理利用森林资源，加快国土绿化，保障森林生态安全，建设生态文明，实现人与自然和谐共生", ["中华人民共和国森林法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_d5a3e04a9e1a_1 (e : Point → Fact) :
    review check_d5a3e04a9e1a_1 e = .consistent ↔
    e (.aim check_d5a3e04a9e1a_1.purpose) = .yes ∧ e (.localFacts check_d5a3e04a9e1a_1.locality) = .yes ∧
    (∀ s ∈ check_d5a3e04a9e1a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d5a3e04a9e1a_1.general, e (.general s) = .yes) :=
  consistent_iff check_d5a3e04a9e1a_1 e
example : tests check_d5a3e04a9e1a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第一条（节选）　为了尊重食用清真食品的少数民族的饮食习俗，规范清真食品生产经营和管理活动，促进清真食品业发展，增进民族团结、社会和谐，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_20aa1fb37fbd_1 : Rule :=
  ⟨"尊重食用清真食品的少数民族的饮食习俗，规范清真食品生产经营和管理活动，促进清真食品业发展，增进民族团结、社会和谐", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_20aa1fb37fbd_1 (e : Point → Fact) :
    review check_20aa1fb37fbd_1 e = .consistent ↔
    e (.aim check_20aa1fb37fbd_1.purpose) = .yes ∧ e (.localFacts check_20aa1fb37fbd_1.locality) = .yes ∧
    (∀ s ∈ check_20aa1fb37fbd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_20aa1fb37fbd_1.general, e (.general s) = .yes) :=
  consistent_iff check_20aa1fb37fbd_1 e
example : tests check_20aa1fb37fbd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第一条（节选）　为了规范和促进社会信用体系建设，提高社会诚信水平，增强诚信意识，保护信用主体合法权益，践行社会主义核心价值观，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_4f2315f8572f_1 : Rule :=
  ⟨"规范和促进社会信用体系建设，提高社会诚信水平，增强诚信意识，保护信用主体合法权益，践行社会主义核心价值观", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_4f2315f8572f_1 (e : Point → Fact) :
    review check_4f2315f8572f_1 e = .consistent ↔
    e (.aim check_4f2315f8572f_1.purpose) = .yes ∧ e (.localFacts check_4f2315f8572f_1.locality) = .yes ∧
    (∀ s ∈ check_4f2315f8572f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4f2315f8572f_1.general, e (.general s) = .yes) :=
  consistent_iff check_4f2315f8572f_1 e
example : tests check_4f2315f8572f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第一条（节选）　为了规范股份合作企业的组织和行为，保护企业、股东的合法权益，支持和引导企业健康发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_10fc39ce3a38_1 : Rule :=
  ⟨"规范股份合作企业的组织和行为，保护企业、股东的合法权益，支持和引导企业健康发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_10fc39ce3a38_1 (e : Point → Fact) :
    review check_10fc39ce3a38_1 e = .consistent ↔
    e (.aim check_10fc39ce3a38_1.purpose) = .yes ∧ e (.localFacts check_10fc39ce3a38_1.locality) = .yes ∧
    (∀ s ∈ check_10fc39ce3a38_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10fc39ce3a38_1.general, e (.general s) = .yes) :=
  consistent_iff check_10fc39ce3a38_1 e
example : tests check_10fc39ce3a38_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第一条（节选）　为加强行政事业性收费管理，规范收费行为，制止乱收费，维护国家利益，保护公民、法人和其他组织的合法权益，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_3a6329e2eed0_1 : Rule :=
  ⟨"加强行政事业性收费管理，规范收费行为，制止乱收费，维护国家利益，保护公民、法人和其他组织的合法权益", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_3a6329e2eed0_1 (e : Point → Fact) :
    review check_3a6329e2eed0_1 e = .consistent ↔
    e (.aim check_3a6329e2eed0_1.purpose) = .yes ∧ e (.localFacts check_3a6329e2eed0_1.locality) = .yes ∧
    (∀ s ∈ check_3a6329e2eed0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a6329e2eed0_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a6329e2eed0_1 e
example : tests check_3a6329e2eed0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《陕西省财政预算执行情况及其他财政收支情况审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a417db4
原文节选
第一条（节选）　为了规范和实施财政预算执行情况及其他财政收支情况的审计监督工作，根据《中华人民共和国审计法》和《中华人民共和国审计法实施条例》的规定，结合本省实际，制定本条例。
制定目的与具名依据核对
-/
def check_e77297139ef6_1 : Rule :=
  ⟨"规范和实施财政预算执行情况及其他财政收支情况的审计监督工作", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], none, "结合本省实际"⟩
theorem rule_e77297139ef6_1 (e : Point → Fact) :
    review check_e77297139ef6_1 e = .consistent ↔
    e (.aim check_e77297139ef6_1.purpose) = .yes ∧ e (.localFacts check_e77297139ef6_1.locality) = .yes ∧
    (∀ s ∈ check_e77297139ef6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e77297139ef6_1.general, e (.general s) = .yes) :=
  consistent_iff check_e77297139ef6_1 e
example : tests check_e77297139ef6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第一条（节选）　为了加强对预算的审查监督，增强监督实效，强化预算约束，提高财政资金使用绩效，保障和促进经济社会健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6fa6cdae210a_1 : Rule :=
  ⟨"加强对预算的审查监督，增强监督实效，强化预算约束，提高财政资金使用绩效，保障和促进经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等有关法律、法规", "结合本省实际"⟩
theorem rule_6fa6cdae210a_1 (e : Point → Fact) :
    review check_6fa6cdae210a_1 e = .consistent ↔
    e (.aim check_6fa6cdae210a_1.purpose) = .yes ∧ e (.localFacts check_6fa6cdae210a_1.locality) = .yes ∧
    (∀ s ∈ check_6fa6cdae210a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6fa6cdae210a_1.general, e (.general s) = .yes) :=
  consistent_iff check_6fa6cdae210a_1 e
example : tests check_6fa6cdae210a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第一条（节选）　为了加强黄帝陵的保护和管理，彰显黄帝陵作为中华文明精神标识的历史、文化和社会价值，根据《中华人民共和国文物保护法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8a1329c7f4f4_1 : Rule :=
  ⟨"加强黄帝陵的保护和管理，彰显黄帝陵作为中华文明精神标识的历史、文化和社会价值", ["中华人民共和国文物保护法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_8a1329c7f4f4_1 (e : Point → Fact) :
    review check_8a1329c7f4f4_1 e = .consistent ↔
    e (.aim check_8a1329c7f4f4_1.purpose) = .yes ∧ e (.localFacts check_8a1329c7f4f4_1.locality) = .yes ∧
    (∀ s ∈ check_8a1329c7f4f4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8a1329c7f4f4_1.general, e (.general s) = .yes) :=
  consistent_iff check_8a1329c7f4f4_1 e
example : tests check_8a1329c7f4f4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
