import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第一条（节选）　为了持续优化营商环境，激发市场活力，推动经济高质量发展，根据《优化营商环境条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_29b4573f3cc0_1 : Rule :=
  ⟨"持续优化营商环境", "激发市场活力", ["推动经济高质量发展"], (some "根据《优化营商环境条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_29b4573f3cc0_1 (e : Evidence) :
    review check_29b4573f3cc0_1 e = .allSupported ↔ aligned check_29b4573f3cc0_1 e :=
  allSupported_iff check_29b4573f3cc0_1 e
example : tests check_29b4573f3cc0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第一条（节选）　为了维护用户和供水企业的合法权益，规范供水用水管理，保障供水用水安全，促进节约用水，根据《中华人民共和国水法》《城市供水条例》《物业管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16538e860a12_1 : Rule :=
  ⟨"维护用户和供水企业的合法权益", "规范供水用水管理", ["保障供水用水安全", "促进节约用水"], (some "根据《中华人民共和国水法》《城市供水条例》《物业管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_16538e860a12_1 (e : Evidence) :
    review check_16538e860a12_1 e = .allSupported ↔ aligned check_16538e860a12_1 e :=
  allSupported_iff check_16538e860a12_1 e
example : tests check_16538e860a12_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第一条（节选）　为了加强本市停车场的规划和建设，规范停车场经营和管理，倡导文明停车，促进交通和谐发展，保障停车场经营者、管理者和使用者的合法权益，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f0c272dc9683_1 : Rule :=
  ⟨"加强本市停车场的规划和建设", "规范停车场经营和管理", ["倡导文明停车", "促进交通和谐发展", "保障停车场经营者、管理者和使用者的合法权益"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f0c272dc9683_1 (e : Evidence) :
    review check_f0c272dc9683_1 e = .allSupported ↔ aligned check_f0c272dc9683_1 e :=
  allSupported_iff check_f0c272dc9683_1 e
example : tests check_f0c272dc9683_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b88b5d80b6ad_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》的规定"), (some "结合本市实际")⟩
theorem rule_b88b5d80b6ad_1 (e : Evidence) :
    review check_b88b5d80b6ad_1 e = .allSupported ↔ aligned check_b88b5d80b6ad_1 e :=
  allSupported_iff check_b88b5d80b6ad_1 e
example : tests check_b88b5d80b6ad_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第一条（节选）　为了加强中山市与珠海市、江门市的固体废物污染协同防治，推进区域固体废物综合治理，保障公众健康，维护生态安全，促进经济社会高质量和可持续发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_aaae104b5097_1 : Rule :=
  ⟨"加强中山市与珠海市、江门市的固体废物污染协同防治", "推进区域固体废物综合治理", ["保障公众健康", "维护生态安全", "促进经济社会高质量和可持续发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_aaae104b5097_1 (e : Evidence) :
    review check_aaae104b5097_1 e = .allSupported ↔ aligned check_aaae104b5097_1 e :=
  allSupported_iff check_aaae104b5097_1 e
example : tests check_aaae104b5097_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第一条（节选）　为了防治工业固体废物污染，保障公众健康，维护生态安全，建设生态文明，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1d254aee1dd1_1 : Rule :=
  ⟨"防治工业固体废物污染", "保障公众健康", ["维护生态安全", "建设生态文明"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_1d254aee1dd1_1 (e : Evidence) :
    review check_1d254aee1dd1_1 e = .allSupported ↔ aligned check_1d254aee1dd1_1 e :=
  allSupported_iff check_1d254aee1dd1_1 e
example : tests check_1d254aee1dd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第一条（节选）　为了加强本市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1efbe0267573_1 : Rule :=
  ⟨"加强本市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1efbe0267573_1 (e : Evidence) :
    review check_1efbe0267573_1 e = .allSupported ↔ aligned check_1efbe0267573_1 e :=
  allSupported_iff check_1efbe0267573_1 e
example : tests check_1efbe0267573_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第一条（节选）　为了加强城镇排水管理，保障排水设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，根据《中华人民共和国生态环境法典》《城镇排水与污水处理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_90f6773ccffc_1 : Rule :=
  ⟨"加强城镇排水管理", "保障排水设施安全运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全"], (some "根据《中华人民共和国生态环境法典》《城镇排水与污水处理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_90f6773ccffc_1 (e : Evidence) :
    review check_90f6773ccffc_1 e = .allSupported ↔ aligned check_90f6773ccffc_1 e :=
  allSupported_iff check_90f6773ccffc_1 e
example : tests check_90f6773ccffc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第一条（节选）　为了保护和改善水环境，防治水污染，保障公众健康，推进生态文明建设，促进经济社会与环境协调发展，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a0789d8a85d8_1 : Rule :=
  ⟨"保护和改善水环境", "防治水污染", ["保障公众健康", "推进生态文明建设", "促进经济社会与环境协调发展"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_a0789d8a85d8_1 (e : Evidence) :
    review check_a0789d8a85d8_1 e = .allSupported ↔ aligned check_a0789d8a85d8_1 e :=
  allSupported_iff check_a0789d8a85d8_1 e
example : tests check_a0789d8a85d8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第一条（节选）　为了规范海绵城市建设管理，增强城市排水防涝能力，保护和改善城市生态环境，促进城市可持续性发展，根据《中华人民共和国城乡规划法》《建设工程质量管理条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_946b43d36635_1 : Rule :=
  ⟨"规范海绵城市建设管理", "增强城市排水防涝能力", ["保护和改善城市生态环境", "促进城市可持续性发展"], (some "根据《中华人民共和国城乡规划法》《建设工程质量管理条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_946b43d36635_1 (e : Evidence) :
    review check_946b43d36635_1 e = .allSupported ↔ aligned check_946b43d36635_1 e :=
  allSupported_iff check_946b43d36635_1 e
example : tests check_946b43d36635_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第一条（节选）　为了加强电力设施保护，保障电力生产和供应的安全有序运行，根据《中华人民共和国电力法》《电力设施保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_67ee9cf28507_1 : Rule :=
  ⟨"加强电力设施保护", "保障电力生产和供应的安全有序运行", [], (some "根据《中华人民共和国电力法》《电力设施保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_67ee9cf28507_1 (e : Evidence) :
    review check_67ee9cf28507_1 e = .allSupported ↔ aligned check_67ee9cf28507_1 e :=
  allSupported_iff check_67ee9cf28507_1 e
example : tests check_67ee9cf28507_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
