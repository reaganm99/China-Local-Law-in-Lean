import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第一条（节选）　为了优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康、高质量发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用，根据《中华人民共和国中小企业促进法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_65b7053ef4fc_1 : Rule :=
  ⟨"优化中小企业经营环境，保障中小企业公平参与市场竞争，维护中小企业合法权益，支持中小企业创业创新，促进中小企业健康、高质量发展，扩大城乡就业，发挥中小企业在国民经济和社会发展中的重要作用", ["中华人民共和国中小企业促进法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_65b7053ef4fc_1 (e : Point → Fact) :
    review check_65b7053ef4fc_1 e = .consistent ↔
    e (.aim check_65b7053ef4fc_1.purpose) = .yes ∧ e (.localFacts check_65b7053ef4fc_1.locality) = .yes ∧
    (∀ s ∈ check_65b7053ef4fc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_65b7053ef4fc_1.general, e (.general s) = .yes) :=
  consistent_iff check_65b7053ef4fc_1 e
example : tests check_65b7053ef4fc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，巩固拓展脱贫攻坚成果，走出具有贵州特色的乡村振兴之路，根据《中华人民共和国乡村振兴促进法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3d4c7a530326_1 : Rule :=
  ⟨"全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，巩固拓展脱贫攻坚成果，走出具有贵州特色的乡村振兴之路", ["中华人民共和国乡村振兴促进法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_3d4c7a530326_1 (e : Point → Fact) :
    review check_3d4c7a530326_1 e = .consistent ↔
    e (.aim check_3d4c7a530326_1.purpose) = .yes ∧ e (.localFacts check_3d4c7a530326_1.locality) = .yes ∧
    (∀ s ∈ check_3d4c7a530326_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3d4c7a530326_1.general, e (.general s) = .yes) :=
  consistent_iff check_3d4c7a530326_1 e
example : tests check_3d4c7a530326_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第一条（节选）　为加强乡、民族乡、镇人民代表大会工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4e7888ee4e7a_1 : Rule :=
  ⟨"加强乡、民族乡、镇人民代表大会工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_4e7888ee4e7a_1 (e : Point → Fact) :
    review check_4e7888ee4e7a_1 e = .consistent ↔
    e (.aim check_4e7888ee4e7a_1.purpose) = .yes ∧ e (.localFacts check_4e7888ee4e7a_1.locality) = .yes ∧
    (∀ s ∈ check_4e7888ee4e7a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4e7888ee4e7a_1.general, e (.general s) = .yes) :=
  consistent_iff check_4e7888ee4e7a_1 e
example : tests check_4e7888ee4e7a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第一条（节选）　为加强交通建设工程的质量和安全监督，规范从业行为，保障交通建设工程质量和安全，保护人民生命财产安全，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_847767d81c15_1 : Rule :=
  ⟨"加强交通建设工程的质量和安全监督，规范从业行为，保障交通建设工程质量和安全，保护人民生命财产安全", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_847767d81c15_1 (e : Point → Fact) :
    review check_847767d81c15_1 e = .consistent ↔
    e (.aim check_847767d81c15_1.purpose) = .yes ∧ e (.localFacts check_847767d81c15_1.locality) = .yes ∧
    (∀ s ∈ check_847767d81c15_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_847767d81c15_1.general, e (.general s) = .yes) :=
  consistent_iff check_847767d81c15_1 e
example : tests check_847767d81c15_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第一条（节选）　为了发挥价格合理配置资源的作用，规范价格行为，维护市场价格秩序，促进公平竞争，保护消费者和经营者的合法权益，根据《中华人民共和国价格法》及有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8eee5ecba6a4_1 : Rule :=
  ⟨"发挥价格合理配置资源的作用，规范价格行为，维护市场价格秩序，促进公平竞争，保护消费者和经营者的合法权益", ["中华人民共和国价格法"], some "及有关法律、法规的规定", "结合本省实际"⟩
theorem rule_8eee5ecba6a4_1 (e : Point → Fact) :
    review check_8eee5ecba6a4_1 e = .consistent ↔
    e (.aim check_8eee5ecba6a4_1.purpose) = .yes ∧ e (.localFacts check_8eee5ecba6a4_1.locality) = .yes ∧
    (∀ s ∈ check_8eee5ecba6a4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8eee5ecba6a4_1.general, e (.general s) = .yes) :=
  consistent_iff check_8eee5ecba6a4_1 e
example : tests check_8eee5ecba6a4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第一条（节选）　为了加强优秀民族文化传承发展工作，弘扬中华优秀传统文化，培育践行社会主义核心价值观，铸牢中华民族共同体意识，促进经济社会高质量发展和民族团结进步，推动贵州优秀民族文化融入人民群众美好生活，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_e4d9db9a20ae_1 : Rule :=
  ⟨"加强优秀民族文化传承发展工作，弘扬中华优秀传统文化，培育践行社会主义核心价值观，铸牢中华民族共同体意识，促进经济社会高质量发展和民族团结进步，推动贵州优秀民族文化融入人民群众美好生活", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_e4d9db9a20ae_1 (e : Point → Fact) :
    review check_e4d9db9a20ae_1 e = .consistent ↔
    e (.aim check_e4d9db9a20ae_1.purpose) = .yes ∧ e (.localFacts check_e4d9db9a20ae_1.locality) = .yes ∧
    (∀ s ∈ check_e4d9db9a20ae_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4d9db9a20ae_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4d9db9a20ae_1 e
example : tests check_e4d9db9a20ae_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第一条（节选）　为保护和发展传统村落，根据《中华人民共和国城乡规划法》、《中华人民共和国文物保护法》、《中华人民共和国非物质文化遗产法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_bc7c48a1e45f_1 : Rule :=
  ⟨"保护和发展传统村落", ["中华人民共和国城乡规划法", "中华人民共和国文物保护法", "中华人民共和国非物质文化遗产法"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_bc7c48a1e45f_1 (e : Point → Fact) :
    review check_bc7c48a1e45f_1 e = .consistent ↔
    e (.aim check_bc7c48a1e45f_1.purpose) = .yes ∧ e (.localFacts check_bc7c48a1e45f_1.locality) = .yes ∧
    (∀ s ∈ check_bc7c48a1e45f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc7c48a1e45f_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc7c48a1e45f_1 e
example : tests check_bc7c48a1e45f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第一条（节选）　为促进供销合作事业发展，规范供销合作社行为，维护供销合作社合法权益，发挥供销合作社在统筹城乡经济社会发展和服务农业、农村、农民中的作用，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_8cb4a4378733_1 : Rule :=
  ⟨"促进供销合作事业发展，规范供销合作社行为，维护供销合作社合法权益，发挥供销合作社在统筹城乡经济社会发展和服务农业、农村、农民中的作用", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_8cb4a4378733_1 (e : Point → Fact) :
    review check_8cb4a4378733_1 e = .consistent ↔
    e (.aim check_8cb4a4378733_1.purpose) = .yes ∧ e (.localFacts check_8cb4a4378733_1.locality) = .yes ∧
    (∀ s ∈ check_8cb4a4378733_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8cb4a4378733_1.general, e (.general s) = .yes) :=
  consistent_iff check_8cb4a4378733_1 e
example : tests check_8cb4a4378733_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第一条（节选）　为增进民族团结，巩固和发展平等、团结、互助、和谐的社会主义民族关系，促进各民族共同进步、繁荣发展，根据《中华人民共和国民族区域自治法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_35fdb7b54d77_1 : Rule :=
  ⟨"增进民族团结，巩固和发展平等、团结、互助、和谐的社会主义民族关系，促进各民族共同进步、繁荣发展", ["中华人民共和国民族区域自治法"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_35fdb7b54d77_1 (e : Point → Fact) :
    review check_35fdb7b54d77_1 e = .consistent ↔
    e (.aim check_35fdb7b54d77_1.purpose) = .yes ∧ e (.localFacts check_35fdb7b54d77_1.locality) = .yes ∧
    (∀ s ∈ check_35fdb7b54d77_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_35fdb7b54d77_1.general, e (.general s) = .yes) :=
  consistent_iff check_35fdb7b54d77_1 e
example : tests check_35fdb7b54d77_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第一条（节选）　为加强农业机械管理，保护农业机械经营者、使用者和所有者的合法权益，促进农业机械化的发展，更好地为农业生产和农村经济服务，根据《中华人民共和国农业法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ab3ae86e2ad9_1 : Rule :=
  ⟨"加强农业机械管理，保护农业机械经营者、使用者和所有者的合法权益，促进农业机械化的发展，更好地为农业生产和农村经济服务", ["中华人民共和国农业法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_ab3ae86e2ad9_1 (e : Point → Fact) :
    review check_ab3ae86e2ad9_1 e = .consistent ↔
    e (.aim check_ab3ae86e2ad9_1.purpose) = .yes ∧ e (.localFacts check_ab3ae86e2ad9_1.locality) = .yes ∧
    (∀ s ∈ check_ab3ae86e2ad9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ab3ae86e2ad9_1.general, e (.general s) = .yes) :=
  consistent_iff check_ab3ae86e2ad9_1 e
example : tests check_ab3ae86e2ad9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第一条（节选）　为鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人、受赠人和受益人的合法权益，促进公益事业的发展，根据《中华人民共和国公益事业捐赠法》等法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_003ff34e21d9_1 : Rule :=
  ⟨"鼓励华侨捐赠，规范捐赠和受赠行为，保护捐赠人、受赠人和受益人的合法权益，促进公益事业的发展", ["中华人民共和国公益事业捐赠法"], some "等法律、法规的规定", "结合本省实际"⟩
theorem rule_003ff34e21d9_1 (e : Point → Fact) :
    review check_003ff34e21d9_1 e = .consistent ↔
    e (.aim check_003ff34e21d9_1.purpose) = .yes ∧ e (.localFacts check_003ff34e21d9_1.locality) = .yes ∧
    (∀ s ∈ check_003ff34e21d9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_003ff34e21d9_1.general, e (.general s) = .yes) :=
  consistent_iff check_003ff34e21d9_1 e
example : tests check_003ff34e21d9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第一条（节选）　为了促进社会主义市场经济健康发展，鼓励和保护公平竞争，预防和制止不正当竞争行为，保护经营者和消费者的合法权益，优化营商环境，根据《中华人民共和国反不正当竞争法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_023d3308a771_1 : Rule :=
  ⟨"促进社会主义市场经济健康发展，鼓励和保护公平竞争，预防和制止不正当竞争行为，保护经营者和消费者的合法权益，优化营商环境", ["中华人民共和国反不正当竞争法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_023d3308a771_1 (e : Point → Fact) :
    review check_023d3308a771_1 e = .consistent ↔
    e (.aim check_023d3308a771_1.purpose) = .yes ∧ e (.localFacts check_023d3308a771_1.locality) = .yes ∧
    (∀ s ∈ check_023d3308a771_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_023d3308a771_1.general, e (.general s) = .yes) :=
  consistent_iff check_023d3308a771_1 e
example : tests check_023d3308a771_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第一条（节选）　为维护供用电秩序，保障供用电安全，预防和制止窃电行为，保障电力投资者、经营者和使用者的合法权益，根据《中华人民共和国电力法》《电力供应与使用条例》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2774958a63df_1 : Rule :=
  ⟨"维护供用电秩序，保障供用电安全，预防和制止窃电行为，保障电力投资者、经营者和使用者的合法权益", ["中华人民共和国电力法", "电力供应与使用条例"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_2774958a63df_1 (e : Point → Fact) :
    review check_2774958a63df_1 e = .consistent ↔
    e (.aim check_2774958a63df_1.purpose) = .yes ∧ e (.localFacts check_2774958a63df_1.locality) = .yes ∧
    (∀ s ∈ check_2774958a63df_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2774958a63df_1.general, e (.general s) = .yes) :=
  consistent_iff check_2774958a63df_1 e
example : tests check_2774958a63df_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第一条（节选）　为了加强合同监督，规范合同行为，保护国家利益、社会公共利益和合同当事人的合法权益，维护市场经济秩序，根据《中华人民共和国民法典》《中华人民共和国消费者权益保护法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_a9fce0a19e17_1 : Rule :=
  ⟨"加强合同监督，规范合同行为，保护国家利益、社会公共利益和合同当事人的合法权益，维护市场经济秩序", ["中华人民共和国民法典", "中华人民共和国消费者权益保护法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_a9fce0a19e17_1 (e : Point → Fact) :
    review check_a9fce0a19e17_1 e = .consistent ↔
    e (.aim check_a9fce0a19e17_1.purpose) = .yes ∧ e (.localFacts check_a9fce0a19e17_1.locality) = .yes ∧
    (∀ s ∈ check_a9fce0a19e17_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a9fce0a19e17_1.general, e (.general s) = .yes) :=
  consistent_iff check_a9fce0a19e17_1 e
example : tests check_a9fce0a19e17_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第一条（节选）　为了传承弘扬中华优秀传统文化，全面、客观、系统地编纂地方志，科学、合理地开发利用地方志，发挥地方志存史、资政、育人作用，促进经济社会发展，根据《地方志工作条例》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_351b49f9a7e9_1 : Rule :=
  ⟨"传承弘扬中华优秀传统文化，全面、客观、系统地编纂地方志，科学、合理地开发利用地方志，发挥地方志存史、资政、育人作用，促进经济社会发展", ["地方志工作条例"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_351b49f9a7e9_1 (e : Point → Fact) :
    review check_351b49f9a7e9_1 e = .consistent ↔
    e (.aim check_351b49f9a7e9_1.purpose) = .yes ∧ e (.localFacts check_351b49f9a7e9_1.locality) = .yes ∧
    (∀ s ∈ check_351b49f9a7e9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_351b49f9a7e9_1.general, e (.general s) = .yes) :=
  consistent_iff check_351b49f9a7e9_1 e
example : tests check_351b49f9a7e9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，创建和维护整洁、优美的环境，保障人民群众身体健康，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_6e072db017af_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理，创建和维护整洁、优美的环境，保障人民群众身体健康", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_6e072db017af_1 (e : Point → Fact) :
    review check_6e072db017af_1 e = .consistent ↔
    e (.aim check_6e072db017af_1.purpose) = .yes ∧ e (.localFacts check_6e072db017af_1.locality) = .yes ∧
    (∀ s ∈ check_6e072db017af_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6e072db017af_1.general, e (.general s) = .yes) :=
  consistent_iff check_6e072db017af_1 e
example : tests check_6e072db017af_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第一条（节选）　为了加强对城镇房地产开发经营活动的监督管理，规范房地产开发经营行为，促进和保障房地产业健康发展，根据《中华人民共和国城市房地产管理法》《中华人民共和国城乡规划法》《城市房地产开发经营管理条例》等法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ccc6e08697fc_1 : Rule :=
  ⟨"加强对城镇房地产开发经营活动的监督管理，规范房地产开发经营行为，促进和保障房地产业健康发展", ["中华人民共和国城市房地产管理法", "中华人民共和国城乡规划法", "城市房地产开发经营管理条例"], some "等法律、法规", "结合本省实际"⟩
theorem rule_ccc6e08697fc_1 (e : Point → Fact) :
    review check_ccc6e08697fc_1 e = .consistent ↔
    e (.aim check_ccc6e08697fc_1.purpose) = .yes ∧ e (.localFacts check_ccc6e08697fc_1.locality) = .yes ∧
    (∀ s ∈ check_ccc6e08697fc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ccc6e08697fc_1.general, e (.general s) = .yes) :=
  consistent_iff check_ccc6e08697fc_1 e
example : tests check_ccc6e08697fc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第一条（节选）　为了深化大数据发展应用，运用大数据促进经济发展、完善社会治理、提升政府服务管理能力、服务改善民生，培育壮大战略性新兴产业，发展数字生产力，做强做优数字经济，发挥引领支撑作用，推进数字经济发展创新区建设，加快建设数智贵州，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_825fbb2010b8_1 : Rule :=
  ⟨"深化大数据发展应用，运用大数据促进经济发展、完善社会治理、提升政府服务管理能力、服务改善民生，培育壮大战略性新兴产业，发展数字生产力，做强做优数字经济，发挥引领支撑作用，推进数字经济发展创新区建设，加快建设数智贵州", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_825fbb2010b8_1 (e : Point → Fact) :
    review check_825fbb2010b8_1 e = .consistent ↔
    e (.aim check_825fbb2010b8_1.purpose) = .yes ∧ e (.localFacts check_825fbb2010b8_1.locality) = .yes ∧
    (∀ s ∈ check_825fbb2010b8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_825fbb2010b8_1.general, e (.general s) = .yes) :=
  consistent_iff check_825fbb2010b8_1 e
example : tests check_825fbb2010b8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第一条（节选）　为了有效保护和合理利用安顺屯堡文化遗产，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_f0a9db752601_1 : Rule :=
  ⟨"有效保护和合理利用安顺屯堡文化遗产", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_f0a9db752601_1 (e : Point → Fact) :
    review check_f0a9db752601_1 e = .consistent ↔
    e (.aim check_f0a9db752601_1.purpose) = .yes ∧ e (.localFacts check_f0a9db752601_1.locality) = .yes ∧
    (∀ s ∈ check_f0a9db752601_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f0a9db752601_1.general, e (.general s) = .yes) :=
  consistent_iff check_f0a9db752601_1 e
example : tests check_f0a9db752601_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第一条（节选）　为了保证全省各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》和其他有关法律、法规的规定，结合本省实际，制定本办法。
制定目的与混合依据核对
-/
def check_e614d2d8eabb_1 : Rule :=
  ⟨"保证全省各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用", ["中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "和其他有关法律、法规的规定", "结合本省实际"⟩
theorem rule_e614d2d8eabb_1 (e : Point → Fact) :
    review check_e614d2d8eabb_1 e = .consistent ↔
    e (.aim check_e614d2d8eabb_1.purpose) = .yes ∧ e (.localFacts check_e614d2d8eabb_1.locality) = .yes ∧
    (∀ s ∈ check_e614d2d8eabb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e614d2d8eabb_1.general, e (.general s) = .yes) :=
  consistent_iff check_e614d2d8eabb_1 e
example : tests check_e614d2d8eabb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》和《中华人民共和国归侨侨眷权益保护法实施办法》，结合本省实际，制定本办法。
制定目的与具名依据核对
-/
def check_a0ab15c35129_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法", "中华人民共和国归侨侨眷权益保护法实施办法"], none, "结合本省实际"⟩
theorem rule_a0ab15c35129_1 (e : Point → Fact) :
    review check_a0ab15c35129_1 e = .consistent ↔
    e (.aim check_a0ab15c35129_1.purpose) = .yes ∧ e (.localFacts check_a0ab15c35129_1.locality) = .yes ∧
    (∀ s ∈ check_a0ab15c35129_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a0ab15c35129_1.general, e (.general s) = .yes) :=
  consistent_iff check_a0ab15c35129_1 e
example : tests check_a0ab15c35129_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第一条（节选）　为了发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，践行社会主义核心价值观，根据《中华人民共和国慈善法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_d6c709412b76_1 : Rule :=
  ⟨"发展慈善事业，弘扬慈善文化，规范慈善活动，保护慈善组织、捐赠人、志愿者、受益人等慈善活动参与者的合法权益，践行社会主义核心价值观", ["中华人民共和国慈善法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_d6c709412b76_1 (e : Point → Fact) :
    review check_d6c709412b76_1 e = .consistent ↔
    e (.aim check_d6c709412b76_1.purpose) = .yes ∧ e (.localFacts check_d6c709412b76_1.locality) = .yes ∧
    (∀ s ∈ check_d6c709412b76_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d6c709412b76_1.general, e (.general s) = .yes) :=
  consistent_iff check_d6c709412b76_1 e
example : tests check_d6c709412b76_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第一条（节选）　为了促进数据流通交易，规范数据流通交易行为，保障数据安全，充分释放数据价值，培育壮大数据要素市场，发展新质生产力，推进数字经济发展创新区建设，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_10153274ecca_1 : Rule :=
  ⟨"促进数据流通交易，规范数据流通交易行为，保障数据安全，充分释放数据价值，培育壮大数据要素市场，发展新质生产力，推进数字经济发展创新区建设", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_10153274ecca_1 (e : Point → Fact) :
    review check_10153274ecca_1 e = .consistent ↔
    e (.aim check_10153274ecca_1.purpose) = .yes ∧ e (.localFacts check_10153274ecca_1.locality) = .yes ∧
    (∀ s ∈ check_10153274ecca_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10153274ecca_1.general, e (.general s) = .yes) :=
  consistent_iff check_10153274ecca_1 e
example : tests check_10153274ecca_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导促进文明行为，制止不文明行为，提升社会文明程度，推进社会和谐进步，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_0b7bbd2bd614_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导促进文明行为，制止不文明行为，提升社会文明程度，推进社会和谐进步", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_0b7bbd2bd614_1 (e : Point → Fact) :
    review check_0b7bbd2bd614_1 e = .consistent ↔
    e (.aim check_0b7bbd2bd614_1.purpose) = .yes ∧ e (.localFacts check_0b7bbd2bd614_1.locality) = .yes ∧
    (∀ s ∈ check_0b7bbd2bd614_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b7bbd2bd614_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b7bbd2bd614_1 e
example : tests check_0b7bbd2bd614_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第一条（节选）　为了加强对文物的保护，根据《中华人民共和国文物保护法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_75e862d2e613_1 : Rule :=
  ⟨"加强对文物的保护", ["中华人民共和国文物保护法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_75e862d2e613_1 (e : Point → Fact) :
    review check_75e862d2e613_1 e = .consistent ↔
    e (.aim check_75e862d2e613_1.purpose) = .yes ∧ e (.localFacts check_75e862d2e613_1.locality) = .yes ∧
    (∀ s ∈ check_75e862d2e613_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_75e862d2e613_1.general, e (.general s) = .yes) :=
  consistent_iff check_75e862d2e613_1 e
example : tests check_75e862d2e613_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第一条（节选）　为促进未成年人健康成长，推进家庭教育事业发展，增进家庭幸福、社会和谐，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_fa3cc8e38677_1 : Rule :=
  ⟨"促进未成年人健康成长，推进家庭教育事业发展，增进家庭幸福、社会和谐", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_fa3cc8e38677_1 (e : Point → Fact) :
    review check_fa3cc8e38677_1 e = .consistent ↔
    e (.aim check_fa3cc8e38677_1.purpose) = .yes ∧ e (.localFacts check_fa3cc8e38677_1.locality) = .yes ∧
    (∀ s ∈ check_fa3cc8e38677_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fa3cc8e38677_1.general, e (.general s) = .yes) :=
  consistent_iff check_fa3cc8e38677_1 e
example : tests check_fa3cc8e38677_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第一条（节选）　为了规范森林、林木、林地流转行为，保障流转当事人的合法权益，促进林业可持续发展，根据《中华人民共和国森林法》、《中华人民共和国农村土地承包法》、《中华人民共和国农村土地承包经营纠纷调解仲裁法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_99079c04de67_1 : Rule :=
  ⟨"规范森林、林木、林地流转行为，保障流转当事人的合法权益，促进林业可持续发展", ["中华人民共和国森林法", "中华人民共和国农村土地承包法", "中华人民共和国农村土地承包经营纠纷调解仲裁法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_99079c04de67_1 (e : Point → Fact) :
    review check_99079c04de67_1 e = .consistent ↔
    e (.aim check_99079c04de67_1.purpose) = .yes ∧ e (.localFacts check_99079c04de67_1.locality) = .yes ∧
    (∀ s ∈ check_99079c04de67_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_99079c04de67_1.general, e (.general s) = .yes) :=
  consistent_iff check_99079c04de67_1 e
example : tests check_99079c04de67_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第一条（节选）　为维护残疾人的合法权益，发展残疾人事业，保障残疾人平等充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0cb752a9e8f6_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_0cb752a9e8f6_1 (e : Point → Fact) :
    review check_0cb752a9e8f6_1 e = .consistent ↔
    e (.aim check_0cb752a9e8f6_1.purpose) = .yes ∧ e (.localFacts check_0cb752a9e8f6_1.locality) = .yes ∧
    (∀ s ∈ check_0cb752a9e8f6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0cb752a9e8f6_1.general, e (.general s) = .yes) :=
  consistent_iff check_0cb752a9e8f6_1 e
example : tests check_0cb752a9e8f6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第一条（节选）　为保障和促进民族乡经济、政治、文化、社会、生态文明等各项事业发展，增进民族团结，保障少数民族合法权益，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_ed8ac5f24ffd_1 : Rule :=
  ⟨"保障和促进民族乡经济、政治、文化、社会、生态文明等各项事业发展，增进民族团结，保障少数民族合法权益", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_ed8ac5f24ffd_1 (e : Point → Fact) :
    review check_ed8ac5f24ffd_1 e = .consistent ↔
    e (.aim check_ed8ac5f24ffd_1.purpose) = .yes ∧ e (.localFacts check_ed8ac5f24ffd_1.locality) = .yes ∧
    (∀ s ∈ check_ed8ac5f24ffd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ed8ac5f24ffd_1.general, e (.general s) = .yes) :=
  consistent_iff check_ed8ac5f24ffd_1 e
example : tests check_ed8ac5f24ffd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第一条（节选）　为了推进社会信用体系建设，增强诚信意识，提高社会信用水平，维护信用主体合法权益，优化营商环境，创新社会治理机制，完善社会主义市场经济体制，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_12718b360098_1 : Rule :=
  ⟨"推进社会信用体系建设，增强诚信意识，提高社会信用水平，维护信用主体合法权益，优化营商环境，创新社会治理机制，完善社会主义市场经济体制", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_12718b360098_1 (e : Point → Fact) :
    review check_12718b360098_1 e = .consistent ↔
    e (.aim check_12718b360098_1.purpose) = .yes ∧ e (.localFacts check_12718b360098_1.locality) = .yes ∧
    (∀ s ∈ check_12718b360098_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_12718b360098_1.general, e (.general s) = .yes) :=
  consistent_iff check_12718b360098_1 e
example : tests check_12718b360098_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第一条（节选）　为了加强社会科学普及，繁荣发展社会科学，培育和践行社会主义核心价值观，提高公民的社会科学素养，促进人的全面发展和社会文明程度的提高，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_fe6b11dfd193_1 : Rule :=
  ⟨"加强社会科学普及，繁荣发展社会科学，培育和践行社会主义核心价值观，提高公民的社会科学素养，促进人的全面发展和社会文明程度的提高", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_fe6b11dfd193_1 (e : Point → Fact) :
    review check_fe6b11dfd193_1 e = .consistent ↔
    e (.aim check_fe6b11dfd193_1.purpose) = .yes ∧ e (.localFacts check_fe6b11dfd193_1.locality) = .yes ∧
    (∀ s ∈ check_fe6b11dfd193_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe6b11dfd193_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe6b11dfd193_1 e
example : tests check_fe6b11dfd193_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第一条（节选）　为了加强红色资源的保护传承利用，彰显贵州作为中国共产党和中国革命伟大转折地的历史地位，弘扬伟大建党精神，弘扬长征精神、遵义会议精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_de3c6091d0b1_1 : Rule :=
  ⟨"加强红色资源的保护传承利用，彰显贵州作为中国共产党和中国革命伟大转折地的历史地位，弘扬伟大建党精神，弘扬长征精神、遵义会议精神，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观", [], some "有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_de3c6091d0b1_1 (e : Point → Fact) :
    review check_de3c6091d0b1_1 e = .consistent ↔
    e (.aim check_de3c6091d0b1_1.purpose) = .yes ∧ e (.localFacts check_de3c6091d0b1_1.locality) = .yes ∧
    (∀ s ∈ check_de3c6091d0b1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_de3c6091d0b1_1.general, e (.general s) = .yes) :=
  consistent_iff check_de3c6091d0b1_1 e
example : tests check_de3c6091d0b1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第一条（节选）　为了科学、有效地组织统计工作，确保统计资料真实、准确、及时、完整、客观反映本省经济社会发展状况，发挥统计工作在掌握省情省力、服务经济社会发展中的重要作用，根据《中华人民共和国统计法》和有关法律法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_5cb2b48239ab_1 : Rule :=
  ⟨"科学、有效地组织统计工作，确保统计资料真实、准确、及时、完整、客观反映本省经济社会发展状况，发挥统计工作在掌握省情省力、服务经济社会发展中的重要作用", ["中华人民共和国统计法"], some "和有关法律法规的规定", "结合本省实际"⟩
theorem rule_5cb2b48239ab_1 (e : Point → Fact) :
    review check_5cb2b48239ab_1 e = .consistent ↔
    e (.aim check_5cb2b48239ab_1.purpose) = .yes ∧ e (.localFacts check_5cb2b48239ab_1.locality) = .yes ∧
    (∀ s ∈ check_5cb2b48239ab_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5cb2b48239ab_1.general, e (.general s) = .yes) :=
  consistent_iff check_5cb2b48239ab_1 e
example : tests check_5cb2b48239ab_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第一条（节选）　为维护生态平衡，美化生活环境，促进绿化事业和经济、社会的协调发展，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_e9f8a6ff89a5_1 : Rule :=
  ⟨"维护生态平衡，美化生活环境，促进绿化事业和经济、社会的协调发展", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_e9f8a6ff89a5_1 (e : Point → Fact) :
    review check_e9f8a6ff89a5_1 e = .consistent ↔
    e (.aim check_e9f8a6ff89a5_1.purpose) = .yes ∧ e (.localFacts check_e9f8a6ff89a5_1.locality) = .yes ∧
    (∀ s ∈ check_e9f8a6ff89a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e9f8a6ff89a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_e9f8a6ff89a5_1 e
example : tests check_e9f8a6ff89a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第一条（节选）　为弘扬社会正气，鼓励见义勇为，保障见义勇为人员合法权益，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_fd11b7e61055_1 : Rule :=
  ⟨"弘扬社会正气，鼓励见义勇为，保障见义勇为人员合法权益", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_fd11b7e61055_1 (e : Point → Fact) :
    review check_fd11b7e61055_1 e = .consistent ↔
    e (.aim check_fd11b7e61055_1.purpose) = .yes ∧ e (.localFacts check_fd11b7e61055_1.locality) = .yes ∧
    (∀ s ∈ check_fd11b7e61055_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fd11b7e61055_1.general, e (.general s) = .yes) :=
  consistent_iff check_fd11b7e61055_1 e
example : tests check_fd11b7e61055_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第一条（节选）　为了加强计量监督管理，保障国家计量单位制统一和量值准确可靠，有利于生产、贸易和科学技术的发展，维护社会经济秩序，保护用户、生产者和经营者合法权益，根据《中华人民共和国计量法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ecb8dece76b6_1 : Rule :=
  ⟨"加强计量监督管理，保障国家计量单位制统一和量值准确可靠，有利于生产、贸易和科学技术的发展，维护社会经济秩序，保护用户、生产者和经营者合法权益", ["中华人民共和国计量法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_ecb8dece76b6_1 (e : Point → Fact) :
    review check_ecb8dece76b6_1 e = .consistent ↔
    e (.aim check_ecb8dece76b6_1.purpose) = .yes ∧ e (.localFacts check_ecb8dece76b6_1.locality) = .yes ∧
    (∀ s ∈ check_ecb8dece76b6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ecb8dece76b6_1.general, e (.general s) = .yes) :=
  consistent_iff check_ecb8dece76b6_1 e
example : tests check_ecb8dece76b6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第一条（节选）　为了加强对预算的审查监督，强化预算约束，促进和保障经济社会健康发展，根据《中华人民共和国预算法》、《中华人民共和国各级人民代表大会常务委员会监督法》和有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_143ab9313683_1 : Rule :=
  ⟨"加强对预算的审查监督，强化预算约束，促进和保障经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国各级人民代表大会常务委员会监督法"], some "和有关法律、法规的规定", "结合本省实际"⟩
theorem rule_143ab9313683_1 (e : Point → Fact) :
    review check_143ab9313683_1 e = .consistent ↔
    e (.aim check_143ab9313683_1.purpose) = .yes ∧ e (.localFacts check_143ab9313683_1.locality) = .yes ∧
    (∀ s ∈ check_143ab9313683_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_143ab9313683_1.general, e (.general s) = .yes) :=
  consistent_iff check_143ab9313683_1 e
example : tests check_143ab9313683_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《贵州省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc0d8b1ad8
原文节选
第一条（节选）　为促进高新技术产业的发展，规范从事高新技术产业活动的行为，根据有关法律、法规的规定，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_bb0aaecca007_1 : Rule :=
  ⟨"促进高新技术产业的发展，规范从事高新技术产业活动的行为", [], some "有关法律、法规的规定", "结合本省实际"⟩
theorem rule_bb0aaecca007_1 (e : Point → Fact) :
    review check_bb0aaecca007_1 e = .consistent ↔
    e (.aim check_bb0aaecca007_1.purpose) = .yes ∧ e (.localFacts check_bb0aaecca007_1.locality) = .yes ∧
    (∀ s ∈ check_bb0aaecca007_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bb0aaecca007_1.general, e (.general s) = .yes) :=
  consistent_iff check_bb0aaecca007_1 e
example : tests check_bb0aaecca007_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
