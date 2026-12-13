import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第一条（节选）　为了规范不动产登记行为，方便不动产登记申请，维护不动产交易安全，保护不动产权利人的合法权益，根据《中华人民共和国民法典》《不动产登记暂行条例》等法律、行政法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_bf55877ae53a_1 : Rule :=
  ⟨"规范不动产登记行为，方便不动产登记申请，维护不动产交易安全，保护不动产权利人的合法权益", ["中华人民共和国民法典", "不动产登记暂行条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_bf55877ae53a_1 (e : Point → Fact) :
    review check_bf55877ae53a_1 e = .consistent ↔
    e (.aim check_bf55877ae53a_1.purpose) = .yes ∧ e (.localFacts check_bf55877ae53a_1.locality) = .yes ∧
    (∀ s ∈ check_bf55877ae53a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bf55877ae53a_1.general, e (.general s) = .yes) :=
  consistent_iff check_bf55877ae53a_1 e
example : tests check_bf55877ae53a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第一条（节选）　为了促进本市中小学校外实践教育高质量发展，完善校内外协同育人体系，增强学生综合素质，培养德智体美劳全面发展的社会主义建设者和接班人，根据有关法律、行政法规的规定，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_528fa7c693c3_1 : Rule :=
  ⟨"促进本市中小学校外实践教育高质量发展，完善校内外协同育人体系，增强学生综合素质，培养德智体美劳全面发展的社会主义建设者和接班人", [], some "有关法律、行政法规的规定", "结合本市实际"⟩
theorem rule_528fa7c693c3_1 (e : Point → Fact) :
    review check_528fa7c693c3_1 e = .consistent ↔
    e (.aim check_528fa7c693c3_1.purpose) = .yes ∧ e (.localFacts check_528fa7c693c3_1.locality) = .yes ∧
    (∀ s ∈ check_528fa7c693c3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_528fa7c693c3_1.general, e (.general s) = .yes) :=
  consistent_iff check_528fa7c693c3_1 e
example : tests check_528fa7c693c3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第一条（节选）　为了适应社会主义市场经济体制的价格管理、监督机制，规范价格行为，维护市场价格秩序，保护国家利益以及经营者和消费者的合法权益，促进本市经济和社会发展，根据国家有关法律、法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_af5ba4684db7_1 : Rule :=
  ⟨"适应社会主义市场经济体制的价格管理、监督机制，规范价格行为，维护市场价格秩序，保护国家利益以及经营者和消费者的合法权益，促进本市经济和社会发展", [], some "国家有关法律、法规", "结合本市实际情况"⟩
theorem rule_af5ba4684db7_1 (e : Point → Fact) :
    review check_af5ba4684db7_1 e = .consistent ↔
    e (.aim check_af5ba4684db7_1.purpose) = .yes ∧ e (.localFacts check_af5ba4684db7_1.locality) = .yes ∧
    (∀ s ∈ check_af5ba4684db7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_af5ba4684db7_1.general, e (.general s) = .yes) :=
  consistent_iff check_af5ba4684db7_1 e
example : tests check_af5ba4684db7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第一条（节选）　为了持续优化营商环境，激发市场活力，维护市场主体合法权益，推动经济高质量发展，推进政府治理体系和治理能力现代化建设，全面提升上海城市软实力，将上海建设成为卓越的全球城市、具有世界影响力的社会主义现代化国际大都市，根据《优化营商环境条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9f983cac7d49_1 : Rule :=
  ⟨"持续优化营商环境，激发市场活力，维护市场主体合法权益，推动经济高质量发展，推进政府治理体系和治理能力现代化建设，全面提升上海城市软实力，将上海建设成为卓越的全球城市、具有世界影响力的社会主义现代化国际大都市", ["优化营商环境条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_9f983cac7d49_1 (e : Point → Fact) :
    review check_9f983cac7d49_1 e = .consistent ↔
    e (.aim check_9f983cac7d49_1.purpose) = .yes ∧ e (.localFacts check_9f983cac7d49_1.locality) = .yes ∧
    (∀ s ∈ check_9f983cac7d49_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9f983cac7d49_1.general, e (.general s) = .yes) :=
  consistent_iff check_9f983cac7d49_1 e
example : tests check_9f983cac7d49_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第一条（节选）　为了加强电力供应与使用管理，安全、经济、合理地供电和用电，保障供电、用电各方的合法权益，根据《中华人民共和国电力法》、《电力供应与使用条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_bcdf40d25b74_1 : Rule :=
  ⟨"加强电力供应与使用管理，安全、经济、合理地供电和用电，保障供电、用电各方的合法权益", ["中华人民共和国电力法", "电力供应与使用条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_bcdf40d25b74_1 (e : Point → Fact) :
    review check_bcdf40d25b74_1 e = .consistent ↔
    e (.aim check_bcdf40d25b74_1.purpose) = .yes ∧ e (.localFacts check_bcdf40d25b74_1.locality) = .yes ∧
    (∀ s ∈ check_bcdf40d25b74_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bcdf40d25b74_1.general, e (.general s) = .yes) :=
  consistent_iff check_bcdf40d25b74_1 e
example : tests check_bcdf40d25b74_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第一条（节选）　为了优化本市中小企业发展环境，保护中小企业公平竞争的权利，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_475433db1909_1 : Rule :=
  ⟨"优化本市中小企业发展环境，保护中小企业公平竞争的权利，促进中小企业健康发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用", ["中华人民共和国中小企业促进法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_475433db1909_1 (e : Point → Fact) :
    review check_475433db1909_1 e = .consistent ↔
    e (.aim check_475433db1909_1.purpose) = .yes ∧ e (.localFacts check_475433db1909_1.locality) = .yes ∧
    (∀ s ∈ check_475433db1909_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_475433db1909_1.general, e (.general s) = .yes) :=
  consistent_iff check_475433db1909_1 e
example : tests check_475433db1909_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第一条（节选）　为了促进和规范多元化解矛盾纠纷工作，维护社会公平正义，增进社会和谐，推进城市治理体系与治理能力现代化，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6fc2556db1f8_1 : Rule :=
  ⟨"促进和规范多元化解矛盾纠纷工作，维护社会公平正义，增进社会和谐，推进城市治理体系与治理能力现代化", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_6fc2556db1f8_1 (e : Point → Fact) :
    review check_6fc2556db1f8_1 e = .consistent ↔
    e (.aim check_6fc2556db1f8_1.purpose) = .yes ∧ e (.localFacts check_6fc2556db1f8_1.locality) = .yes ∧
    (∀ s ∈ check_6fc2556db1f8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6fc2556db1f8_1.general, e (.general s) = .yes) :=
  consistent_iff check_6fc2556db1f8_1 e
example : tests check_6fc2556db1f8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第一条（节选）　为了促进本市电子商务发展，根据有关法律、行政法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_22cbefb63cac_1 : Rule :=
  ⟨"促进本市电子商务发展", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_22cbefb63cac_1 (e : Point → Fact) :
    review check_22cbefb63cac_1 e = .consistent ↔
    e (.aim check_22cbefb63cac_1.purpose) = .yes ∧ e (.localFacts check_22cbefb63cac_1.locality) = .yes ∧
    (∀ s ∈ check_22cbefb63cac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_22cbefb63cac_1.general, e (.general s) = .yes) :=
  consistent_iff check_22cbefb63cac_1 e
example : tests check_22cbefb63cac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市促进邮轮经济发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb1674ef90919
原文节选
第一条（节选）　为了推进本市邮轮经济高质量发展，促进邮轮经济全产业链融合，做优做强海洋主导产业，推动建设具有全球资源配置能力的亚太区域邮轮经济中心，根据有关法律、行政法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_233745c2c5d5_1 : Rule :=
  ⟨"推进本市邮轮经济高质量发展，促进邮轮经济全产业链融合，做优做强海洋主导产业，推动建设具有全球资源配置能力的亚太区域邮轮经济中心", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_233745c2c5d5_1 (e : Point → Fact) :
    review check_233745c2c5d5_1 e = .consistent ↔
    e (.aim check_233745c2c5d5_1.purpose) = .yes ∧ e (.localFacts check_233745c2c5d5_1.locality) = .yes ∧
    (∀ s ∈ check_233745c2c5d5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_233745c2c5d5_1.general, e (.general s) = .yes) :=
  consistent_iff check_233745c2c5d5_1 e
example : tests check_233745c2c5d5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第一条（节选）　为了加强本市公园建设和管理，保护和改善生态环境，美化城市，增进人民身心健康，根据国家有关法律、法规的规定，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_90f9289fdf52_1 : Rule :=
  ⟨"加强本市公园建设和管理，保护和改善生态环境，美化城市，增进人民身心健康", [], some "国家有关法律、法规的规定", "结合本市实际情况"⟩
theorem rule_90f9289fdf52_1 (e : Point → Fact) :
    review check_90f9289fdf52_1 e = .consistent ↔
    e (.aim check_90f9289fdf52_1.purpose) = .yes ∧ e (.localFacts check_90f9289fdf52_1.locality) = .yes ∧
    (∀ s ∈ check_90f9289fdf52_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_90f9289fdf52_1.general, e (.general s) = .yes) :=
  consistent_iff check_90f9289fdf52_1 e
example : tests check_90f9289fdf52_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护养犬人的合法权利，维护市容环境卫生和社会秩序，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bd4abe27c286_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护养犬人的合法权利，维护市容环境卫生和社会秩序", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_bd4abe27c286_1 (e : Point → Fact) :
    review check_bd4abe27c286_1 e = .consistent ↔
    e (.aim check_bd4abe27c286_1.purpose) = .yes ∧ e (.localFacts check_bd4abe27c286_1.locality) = .yes ∧
    (∀ s ∈ check_bd4abe27c286_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bd4abe27c286_1.general, e (.general s) = .yes) :=
  consistent_iff check_bd4abe27c286_1 e
example : tests check_bd4abe27c286_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第一条（节选）　为了调整劳动关系，建立和维护适应社会主义市场经济的劳动合同制度，根据《中华人民共和国劳动法》和有关法律、行政法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_0c5515efa38c_1 : Rule :=
  ⟨"调整劳动关系，建立和维护适应社会主义市场经济的劳动合同制度", ["中华人民共和国劳动法"], some "和有关法律、行政法规", "结合本市实际情况"⟩
theorem rule_0c5515efa38c_1 (e : Point → Fact) :
    review check_0c5515efa38c_1 e = .consistent ↔
    e (.aim check_0c5515efa38c_1.purpose) = .yes ∧ e (.localFacts check_0c5515efa38c_1.locality) = .yes ∧
    (∀ s ∈ check_0c5515efa38c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0c5515efa38c_1.general, e (.general s) = .yes) :=
  consistent_iff check_0c5515efa38c_1 e
example : tests check_0c5515efa38c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第一条（节选）　为保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，维护社会经济秩序，根据《中华人民共和国反不正当竞争法》和有关法律、行政法规的规定，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_e8af45c92c0a_1 : Rule :=
  ⟨"保障社会主义市场经济健康发展，鼓励和保护公平竞争，制止不正当竞争行为，保护经营者和消费者的合法权益，维护社会经济秩序", ["中华人民共和国反不正当竞争法"], some "和有关法律、行政法规的规定", "结合本市实际情况"⟩
theorem rule_e8af45c92c0a_1 (e : Point → Fact) :
    review check_e8af45c92c0a_1 e = .consistent ↔
    e (.aim check_e8af45c92c0a_1.purpose) = .yes ∧ e (.localFacts check_e8af45c92c0a_1.locality) = .yes ∧
    (∀ s ∈ check_e8af45c92c0a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e8af45c92c0a_1.general, e (.general s) = .yes) :=
  consistent_iff check_e8af45c92c0a_1 e
example : tests check_e8af45c92c0a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第一条（节选）　为了落实国家发展战略，推进本市统一规划体系建设，规范发展规划制定，保障发展规划实施，发挥发展规划战略导向作用，全面推动高质量发展，推进治理体系和治理能力现代化，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0cdb7b1f3301_1 : Rule :=
  ⟨"落实国家发展战略，推进本市统一规划体系建设，规范发展规划制定，保障发展规划实施，发挥发展规划战略导向作用，全面推动高质量发展，推进治理体系和治理能力现代化", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_0cdb7b1f3301_1 (e : Point → Fact) :
    review check_0cdb7b1f3301_1 e = .consistent ↔
    e (.aim check_0cdb7b1f3301_1.purpose) = .yes ∧ e (.localFacts check_0cdb7b1f3301_1.locality) = .yes ∧
    (∀ s ∈ check_0cdb7b1f3301_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0cdb7b1f3301_1.general, e (.general s) = .yes) :=
  consistent_iff check_0cdb7b1f3301_1 e
example : tests check_0cdb7b1f3301_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第一条（节选）　为了加强古树、名木和古树后续资源的保护，根据有关法律、法规，结合本市实际情况，制定本条例。
制定目的与概括依据核对
-/
def check_494cf19965a3_1 : Rule :=
  ⟨"加强古树、名木和古树后续资源的保护", [], some "有关法律、法规", "结合本市实际情况"⟩
theorem rule_494cf19965a3_1 (e : Point → Fact) :
    review check_494cf19965a3_1 e = .consistent ↔
    e (.aim check_494cf19965a3_1.purpose) = .yes ∧ e (.localFacts check_494cf19965a3_1.locality) = .yes ∧
    (∀ s ∈ check_494cf19965a3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_494cf19965a3_1.general, e (.general s) = .yes) :=
  consistent_iff check_494cf19965a3_1 e
example : tests check_494cf19965a3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第一条（节选）　为限制商品过度包装，降低消费成本，减少包装废弃物产生，合理利用资源，保护环境，依据《中华人民共和国清洁生产促进法》、《中华人民共和国循环经济促进法》、《中华人民共和国标准化法》等法律法规，结合本市实际情况，制定本规定。
制定目的与混合依据核对
-/
def check_53a8a738416f_1 : Rule :=
  ⟨"限制商品过度包装，降低消费成本，减少包装废弃物产生，合理利用资源，保护环境", ["中华人民共和国清洁生产促进法", "中华人民共和国循环经济促进法", "中华人民共和国标准化法"], some "等法律法规", "结合本市实际情况"⟩
theorem rule_53a8a738416f_1 (e : Point → Fact) :
    review check_53a8a738416f_1 e = .consistent ↔
    e (.aim check_53a8a738416f_1.purpose) = .yes ∧ e (.localFacts check_53a8a738416f_1.locality) = .yes ∧
    (∀ s ∈ check_53a8a738416f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_53a8a738416f_1.general, e (.general s) = .yes) :=
  consistent_iff check_53a8a738416f_1 e
example : tests check_53a8a738416f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第一条（节选）　为了保证本市各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_862463fa6200_1 : Rule :=
  ⟨"保证本市各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], none, "结合本市实际"⟩
theorem rule_862463fa6200_1 (e : Point → Fact) :
    review check_862463fa6200_1 e = .consistent ↔
    e (.aim check_862463fa6200_1.purpose) = .yes ∧ e (.localFacts check_862463fa6200_1.locality) = .yes ∧
    (∀ s ∈ check_862463fa6200_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_862463fa6200_1.general, e (.general s) = .yes) :=
  consistent_iff check_862463fa6200_1 e
example : tests check_862463fa6200_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》、《中华人民共和国归侨侨眷权益保护法实施办法》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_ddbce27c6e02_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本市实际"⟩
theorem rule_ddbce27c6e02_1 (e : Point → Fact) :
    review check_ddbce27c6e02_1 e = .consistent ↔
    e (.aim check_ddbce27c6e02_1.purpose) = .yes ∧ e (.localFacts check_ddbce27c6e02_1.locality) = .yes ∧
    (∀ s ∈ check_ddbce27c6e02_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ddbce27c6e02_1.general, e (.general s) = .yes) :=
  consistent_iff check_ddbce27c6e02_1 e
example : tests check_ddbce27c6e02_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等法律、行政法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_017a46b6a220_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_017a46b6a220_1 (e : Point → Fact) :
    review check_017a46b6a220_1 e = .consistent ↔
    e (.aim check_017a46b6a220_1.purpose) = .yes ∧ e (.localFacts check_017a46b6a220_1.locality) = .yes ∧
    (∀ s ∈ check_017a46b6a220_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_017a46b6a220_1.general, e (.general s) = .yes) :=
  consistent_iff check_017a46b6a220_1 e
example : tests check_017a46b6a220_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01662b011fe80272
原文节选
第一条（节选）　为彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施，根据《全国人民代表大会常务委员会关于实行宪法宣誓制度的决定》，结合本市实际，制定本办法。
制定目的与具名依据核对
-/
def check_4984a0d410fb_1 : Rule :=
  ⟨"彰显宪法权威，激励和教育国家工作人员忠于宪法、遵守宪法、维护宪法，加强宪法实施", ["全国人民代表大会常务委员会关于实行宪法宣誓制度的决定"], none, "结合本市实际"⟩
theorem rule_4984a0d410fb_1 (e : Point → Fact) :
    review check_4984a0d410fb_1 e = .consistent ↔
    e (.aim check_4984a0d410fb_1.purpose) = .yes ∧ e (.localFacts check_4984a0d410fb_1.locality) = .yes ∧
    (∀ s ∈ check_4984a0d410fb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4984a0d410fb_1.general, e (.general s) = .yes) :=
  consistent_iff check_4984a0d410fb_1 e
example : tests check_4984a0d410fb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《上海市审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb86b19a16be
原文节选
第一条（节选）　为了加强审计监督，规范审计行为，维护财政经济秩序和社会公共利益，提高财政资金使用效益，促进廉政建设，保障国民经济和社会健康发展，根据《中华人民共和国审计法》、《中华人民共和国审计法实施条例》等法律、行政法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_6bc15019d46f_1 : Rule :=
  ⟨"加强审计监督，规范审计行为，维护财政经济秩序和社会公共利益，提高财政资金使用效益，促进廉政建设，保障国民经济和社会健康发展", ["中华人民共和国审计法", "中华人民共和国审计法实施条例"], some "等法律、行政法规", "结合本市实际情况"⟩
theorem rule_6bc15019d46f_1 (e : Point → Fact) :
    review check_6bc15019d46f_1 e = .consistent ↔
    e (.aim check_6bc15019d46f_1.purpose) = .yes ∧ e (.localFacts check_6bc15019d46f_1.locality) = .yes ∧
    (∀ s ∈ check_6bc15019d46f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6bc15019d46f_1.general, e (.general s) = .yes) :=
  consistent_iff check_6bc15019d46f_1 e
example : tests check_6bc15019d46f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第一条（节选）　为了保障工会在国家政治、经济和社会生活中的地位，确定工会的权利和义务，发挥工会在社会主义现代化建设事业中的作用，根据《中华人民共和国宪法》、《中华人民共和国工会法》以及其他有关法律、法规，结合本市的实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_104aa92e6ec7_1 : Rule :=
  ⟨"保障工会在国家政治、经济和社会生活中的地位，确定工会的权利和义务，发挥工会在社会主义现代化建设事业中的作用", ["中华人民共和国宪法", "中华人民共和国工会法"], some "以及其他有关法律、法规", "结合本市的实际情况"⟩
theorem rule_104aa92e6ec7_1 (e : Point → Fact) :
    review check_104aa92e6ec7_1 e = .consistent ↔
    e (.aim check_104aa92e6ec7_1.purpose) = .yes ∧ e (.localFacts check_104aa92e6ec7_1.locality) = .yes ∧
    (∀ s ∈ check_104aa92e6ec7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_104aa92e6ec7_1.general, e (.general s) = .yes) :=
  consistent_iff check_104aa92e6ec7_1 e
example : tests check_104aa92e6ec7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第一条（节选）　为了加强对市级预算的审查监督，规范预算行为，发挥预算在促进国民经济和社会发展中的作用，根据《中华人民共和国预算法》和有关法律、行政法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_ac82bcee2ac5_1 : Rule :=
  ⟨"加强对市级预算的审查监督，规范预算行为，发挥预算在促进国民经济和社会发展中的作用", ["中华人民共和国预算法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_ac82bcee2ac5_1 (e : Point → Fact) :
    review check_ac82bcee2ac5_1 e = .consistent ↔
    e (.aim check_ac82bcee2ac5_1.purpose) = .yes ∧ e (.localFacts check_ac82bcee2ac5_1.locality) = .yes ∧
    (∀ s ∈ check_ac82bcee2ac5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac82bcee2ac5_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac82bcee2ac5_1 e
example : tests check_ac82bcee2ac5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，践行社会主义核心价值观，提升城市软实力，根据《中华人民共和国慈善法》等有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c72788648042_1 : Rule :=
  ⟨"发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善活动参与者的合法权益，践行社会主义核心价值观，提升城市软实力", ["中华人民共和国慈善法"], some "等有关法律、行政法规", "结合本市实际"⟩
theorem rule_c72788648042_1 (e : Point → Fact) :
    review check_c72788648042_1 e = .consistent ↔
    e (.aim check_c72788648042_1.purpose) = .yes ∧ e (.localFacts check_c72788648042_1.locality) = .yes ∧
    (∀ s ∈ check_c72788648042_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c72788648042_1.general, e (.general s) = .yes) :=
  consistent_iff check_c72788648042_1 e
example : tests check_c72788648042_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市推进国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954b29a07e771f
原文节选
第一条（节选）　为了加快上海国际航运中心建设，提升航运资源全球配置能力，助力海洋强国、航运强国建设，根据有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_508530a13f21_1 : Rule :=
  ⟨"加快上海国际航运中心建设，提升航运资源全球配置能力，助力海洋强国、航运强国建设", [], some "有关法律、行政法规的规定", "结合本市实际"⟩
theorem rule_508530a13f21_1 (e : Point → Fact) :
    review check_508530a13f21_1 e = .consistent ↔
    e (.aim check_508530a13f21_1.purpose) = .yes ∧ e (.localFacts check_508530a13f21_1.locality) = .yes ∧
    (∀ s ∈ check_508530a13f21_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_508530a13f21_1.general, e (.general s) = .yes) :=
  consistent_iff check_508530a13f21_1 e
example : tests check_508530a13f21_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第一条（节选）　为了践行人民城市重要理念，加快无障碍环境建设，增进民生福祉，提高人民生活品质，促进全体社会成员平等、充分、便捷地参与和融入社会生活，共享经济社会发展成果，不断开创人民城市建设的新局面，根据相关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8ffd735b1987_1 : Rule :=
  ⟨"践行人民城市重要理念，加快无障碍环境建设，增进民生福祉，提高人民生活品质，促进全体社会成员平等、充分、便捷地参与和融入社会生活，共享经济社会发展成果，不断开创人民城市建设的新局面", [], some "相关法律、行政法规", "结合本市实际"⟩
theorem rule_8ffd735b1987_1 (e : Point → Fact) :
    review check_8ffd735b1987_1 e = .consistent ↔
    e (.aim check_8ffd735b1987_1.purpose) = .yes ∧ e (.localFacts check_8ffd735b1987_1.locality) = .yes ∧
    (∀ s ∈ check_8ffd735b1987_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8ffd735b1987_1.general, e (.general s) = .yes) :=
  consistent_iff check_8ffd735b1987_1 e
example : tests check_8ffd735b1987_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市查处车辆非法客运若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edbe172d7e
原文节选
第一条（节选）　为了规范本市客运市场秩序，查处车辆非法客运行为，保障乘客安全，根据有关法律和行政法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_eed2b0ea80db_1 : Rule :=
  ⟨"规范本市客运市场秩序，查处车辆非法客运行为，保障乘客安全", [], some "有关法律和行政法规", "结合本市实际"⟩
theorem rule_eed2b0ea80db_1 (e : Point → Fact) :
    review check_eed2b0ea80db_1 e = .consistent ↔
    e (.aim check_eed2b0ea80db_1.purpose) = .yes ∧ e (.localFacts check_eed2b0ea80db_1.locality) = .yes ∧
    (∀ s ∈ check_eed2b0ea80db_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eed2b0ea80db_1.general, e (.general s) = .yes) :=
  consistent_iff check_eed2b0ea80db_1 e
example : tests check_eed2b0ea80db_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第一条（节选）　为了发展气象事业，规范气象工作，防御气象灾害，合理开发利用和保护气候资源，保障人民生命财产安全和城市运行安全，为本市经济社会发展提供高质量气象服务，根据《中华人民共和国气象法》《气象灾害防御条例》《气象设施和气象探测环境保护条例》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3d1bc764b829_1 : Rule :=
  ⟨"发展气象事业，规范气象工作，防御气象灾害，合理开发利用和保护气候资源，保障人民生命财产安全和城市运行安全，为本市经济社会发展提供高质量气象服务", ["中华人民共和国气象法", "气象灾害防御条例", "气象设施和气象探测环境保护条例"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_3d1bc764b829_1 (e : Point → Fact) :
    review check_3d1bc764b829_1 e = .consistent ↔
    e (.aim check_3d1bc764b829_1.purpose) = .yes ∧ e (.localFacts check_3d1bc764b829_1.locality) = .yes ∧
    (∀ s ∈ check_3d1bc764b829_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3d1bc764b829_1.general, e (.general s) = .yes) :=
  consistent_iff check_3d1bc764b829_1 e
example : tests check_3d1bc764b829_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第一条（节选）　为了加强本市测绘管理，规范测绘行为，保障测绘事业发展，促进测绘事业为经济建设、城市建设和社会发展服务，根据《中华人民共和国测绘法》和有关法律、法规，结合本市实际情况，制定本条例。
制定目的与混合依据核对
-/
def check_8babb139263a_1 : Rule :=
  ⟨"加强本市测绘管理，规范测绘行为，保障测绘事业发展，促进测绘事业为经济建设、城市建设和社会发展服务", ["中华人民共和国测绘法"], some "和有关法律、法规", "结合本市实际情况"⟩
theorem rule_8babb139263a_1 (e : Point → Fact) :
    review check_8babb139263a_1 e = .consistent ↔
    e (.aim check_8babb139263a_1.purpose) = .yes ∧ e (.localFacts check_8babb139263a_1.locality) = .yes ∧
    (∀ s ∈ check_8babb139263a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8babb139263a_1.general, e (.general s) = .yes) :=
  consistent_iff check_8babb139263a_1 e
example : tests check_8babb139263a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bb6e51b05
原文节选
第一条（节选）　为了尊重少数民族的风俗习惯，保障清真食品供应，加强清真食品管理，促进清真食品行业发展，增进民族团结，根据《城市民族工作条例》，结合本市实际情况，制定本条例。
制定目的与具名依据核对
-/
def check_75d74e810280_1 : Rule :=
  ⟨"尊重少数民族的风俗习惯，保障清真食品供应，加强清真食品管理，促进清真食品行业发展，增进民族团结", ["城市民族工作条例"], none, "结合本市实际情况"⟩
theorem rule_75d74e810280_1 (e : Point → Fact) :
    review check_75d74e810280_1 e = .consistent ↔
    e (.aim check_75d74e810280_1.purpose) = .yes ∧ e (.localFacts check_75d74e810280_1.locality) = .yes ∧
    (∀ s ∈ check_75d74e810280_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_75d74e810280_1.general, e (.general s) = .yes) :=
  consistent_iff check_75d74e810280_1 e
example : tests check_75d74e810280_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第一条（节选）　为了完善社会主义市场经济体制，创新社会治理机制，提高社会信用水平，增强诚信意识，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a75a1106ebe2_1 : Rule :=
  ⟨"完善社会主义市场经济体制，创新社会治理机制，提高社会信用水平，增强诚信意识", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_a75a1106ebe2_1 (e : Point → Fact) :
    review check_a75a1106ebe2_1 e = .consistent ↔
    e (.aim check_a75a1106ebe2_1.purpose) = .yes ∧ e (.localFacts check_a75a1106ebe2_1.locality) = .yes ∧
    (∀ s ∈ check_a75a1106ebe2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a75a1106ebe2_1.general, e (.general s) = .yes) :=
  consistent_iff check_a75a1106ebe2_1 e
example : tests check_a75a1106ebe2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第一条（节选）　为了加强社会救助，保障本市居民的基本生活，帮助家庭或者个人克服生活困难，促进社会公平，维护社会和谐稳定，根据《社会救助暂行办法》等法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f63336d1b683_1 : Rule :=
  ⟨"加强社会救助，保障本市居民的基本生活，帮助家庭或者个人克服生活困难，促进社会公平，维护社会和谐稳定", ["社会救助暂行办法"], some "等法律、行政法规", "结合本市实际"⟩
theorem rule_f63336d1b683_1 (e : Point → Fact) :
    review check_f63336d1b683_1 e = .consistent ↔
    e (.aim check_f63336d1b683_1.purpose) = .yes ∧ e (.localFacts check_f63336d1b683_1.locality) = .yes ∧
    (∀ s ∈ check_f63336d1b683_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f63336d1b683_1.general, e (.general s) = .yes) :=
  consistent_iff check_f63336d1b683_1 e
example : tests check_f63336d1b683_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第一条（节选）　为了加强对红色资源的传承弘扬和保护利用，彰显上海作为中国共产党诞生地的历史地位，弘扬红色文化，传承红色基因，不忘初心、牢记使命，培育和践行社会主义核心价值观，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_37432314a98e_1 : Rule :=
  ⟨"加强对红色资源的传承弘扬和保护利用，彰显上海作为中国共产党诞生地的历史地位，弘扬红色文化，传承红色基因，不忘初心、牢记使命，培育和践行社会主义核心价值观", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_37432314a98e_1 (e : Point → Fact) :
    review check_37432314a98e_1 e = .consistent ↔
    e (.aim check_37432314a98e_1.purpose) = .yes ∧ e (.localFacts check_37432314a98e_1.locality) = .yes ∧
    (∀ s ∈ check_37432314a98e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_37432314a98e_1.general, e (.general s) = .yes) :=
  consistent_iff check_37432314a98e_1 e
example : tests check_37432314a98e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第一条（节选）　为了使罢免和补选各级人民代表大会代表的工作规范化、制度化，根据《中华人民共和国宪法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和其他有关法律、法规的规定，结合本市的实际情况，制定本规定。
制定目的与混合依据核对
-/
def check_a0cea540447a_1 : Rule :=
  ⟨"使罢免和补选各级人民代表大会代表的工作规范化、制度化", ["中华人民共和国宪法", "中华人民共和国全国人民代表大会和地方各级人民代表大会选举法", "中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和其他有关法律、法规的规定", "结合本市的实际情况"⟩
theorem rule_a0cea540447a_1 (e : Point → Fact) :
    review check_a0cea540447a_1 e = .consistent ↔
    e (.aim check_a0cea540447a_1.purpose) = .yes ∧ e (.localFacts check_a0cea540447a_1.locality) = .yes ∧
    (∀ s ∈ check_a0cea540447a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a0cea540447a_1.general, e (.general s) = .yes) :=
  consistent_iff check_a0cea540447a_1 e
example : tests check_a0cea540447a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第一条（节选）　为了促进本市行业协会商会的健康发展，规范行业协会商会的组织和行为，维护行业协会商会及其会员的合法权益，充分发挥行业协会商会在经济社会发展中的作用，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_3795c534d58a_1 : Rule :=
  ⟨"促进本市行业协会商会的健康发展，规范行业协会商会的组织和行为，维护行业协会商会及其会员的合法权益，充分发挥行业协会商会在经济社会发展中的作用", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_3795c534d58a_1 (e : Point → Fact) :
    review check_3795c534d58a_1 e = .consistent ↔
    e (.aim check_3795c534d58a_1.purpose) = .yes ∧ e (.localFacts check_3795c534d58a_1.locality) = .yes ∧
    (∀ s ∈ check_3795c534d58a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3795c534d58a_1.general, e (.general s) = .yes) :=
  consistent_iff check_3795c534d58a_1 e
example : tests check_3795c534d58a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第一条（节选）　为了加强街道办事处建设，规范和保障街道办事处依法履职，提高公共服务和管理水平，密切政府与群众联系，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、行政法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_bc3d8a37042e_1 : Rule :=
  ⟨"加强街道办事处建设，规范和保障街道办事处依法履职，提高公共服务和管理水平，密切政府与群众联系", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和有关法律、行政法规的规定", "结合本市实际"⟩
theorem rule_bc3d8a37042e_1 (e : Point → Fact) :
    review check_bc3d8a37042e_1 e = .consistent ↔
    e (.aim check_bc3d8a37042e_1.purpose) = .yes ∧ e (.localFacts check_bc3d8a37042e_1.locality) = .yes ∧
    (∀ s ∈ check_bc3d8a37042e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc3d8a37042e_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc3d8a37042e_1 e
example : tests check_bc3d8a37042e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第一条（节选）　为了规范集体协商和签订、履行集体合同的行为，保护劳动者的合法权益，构建和发展和谐稳定的劳动关系，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和《中华人民共和国工会法》等法律、行政法规的有关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1a6e6038a7bd_1 : Rule :=
  ⟨"规范集体协商和签订、履行集体合同的行为，保护劳动者的合法权益，构建和发展和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、行政法规的有关规定", "结合本市实际"⟩
theorem rule_1a6e6038a7bd_1 (e : Point → Fact) :
    review check_1a6e6038a7bd_1 e = .consistent ↔
    e (.aim check_1a6e6038a7bd_1.purpose) = .yes ∧ e (.localFacts check_1a6e6038a7bd_1.locality) = .yes ∧
    (∀ s ∈ check_1a6e6038a7bd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1a6e6038a7bd_1.general, e (.general s) = .yes) :=
  consistent_iff check_1a6e6038a7bd_1 e
example : tests check_1a6e6038a7bd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第一条（节选）　为了加强预算的审查监督，规范政府收支行为，强化预算约束，发挥预算在促进国民经济和社会发展中的作用，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9b22b1f1488f_1 : Rule :=
  ⟨"加强预算的审查监督，规范政府收支行为，强化预算约束，发挥预算在促进国民经济和社会发展中的作用", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "等有关法律、行政法规", "结合本市实际"⟩
theorem rule_9b22b1f1488f_1 (e : Point → Fact) :
    review check_9b22b1f1488f_1 e = .consistent ↔
    e (.aim check_9b22b1f1488f_1.purpose) = .yes ∧ e (.localFacts check_9b22b1f1488f_1.locality) = .yes ∧
    (∀ s ∈ check_9b22b1f1488f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9b22b1f1488f_1.general, e (.general s) = .yes) :=
  consistent_iff check_9b22b1f1488f_1 e
example : tests check_9b22b1f1488f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
