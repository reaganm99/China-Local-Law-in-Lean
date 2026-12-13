import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《肇庆市供电设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2c2042c0e5c
原文节选
第一条（节选）　为了加强供电设施建设与保护，保障电力供应与使用安全稳定有序，促进经济社会发展，根据《中华人民共和国电力法》《电力设施保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0ce5bdf6fc37_1 : Rule :=
  ⟨"加强供电设施建设与保护", "保障电力供应与使用安全稳定有序", ["促进经济社会发展"], (some "根据《中华人民共和国电力法》《电力设施保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_0ce5bdf6fc37_1 (e : Evidence) :
    review check_0ce5bdf6fc37_1 e = .allSupported ↔ aligned check_0ce5bdf6fc37_1 e :=
  allSupported_iff check_0ce5bdf6fc37_1 e
example : tests check_0ce5bdf6fc37_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第一条（节选）　为了加强农业水污染防治，保护和改善农村水环境，促进乡村振兴，根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》、《中华人民共和国畜牧法》和《畜禽规模养殖污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a6424013e15_1 : Rule :=
  ⟨"加强农业水污染防治", "保护和改善农村水环境", ["促进乡村振兴"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国农业法》、《中华人民共和国畜牧法》和《畜禽规模养殖污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9a6424013e15_1 (e : Evidence) :
    review check_9a6424013e15_1 e = .allSupported ↔ aligned check_9a6424013e15_1 e :=
  allSupported_iff check_9a6424013e15_1 e
example : tests check_9a6424013e15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第一条（节选）　为了改善农村人居环境，建设生态宜居的美丽乡村，推进乡村振兴战略实施，根据《中华人民共和国乡村振兴促进法》、《中华人民共和国城乡规划法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2049b3595901_1 : Rule :=
  ⟨"改善农村人居环境", "建设生态宜居的美丽乡村", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国乡村振兴促进法》、《中华人民共和国城乡规划法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2049b3595901_1 (e : Evidence) :
    review check_2049b3595901_1 e = .allSupported ↔ aligned check_2049b3595901_1 e :=
  allSupported_iff check_2049b3595901_1 e
example : tests check_2049b3595901_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保障和发展社会主义民主，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《广东省地方立法条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2c79f8cedf7_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保障和发展社会主义民主"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《广东省地方立法条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_b2c79f8cedf7_1 (e : Evidence) :
    review check_b2c79f8cedf7_1 e = .allSupported ↔ aligned check_b2c79f8cedf7_1 e :=
  allSupported_iff check_b2c79f8cedf7_1 e
example : tests check_b2c79f8cedf7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第一条（节选）　为了加强本市历史文化名城的保护与管理，传承和弘扬优秀历史文化，促进城乡建设与历史文化保护协调发展，根据《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89a2459f3a48_1 : Rule :=
  ⟨"加强本市历史文化名城的保护与管理", "传承和弘扬优秀历史文化", ["促进城乡建设与历史文化保护协调发展"], (some "根据《中华人民共和国文物保护法》、《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_89a2459f3a48_1 (e : Evidence) :
    review check_89a2459f3a48_1 e = .allSupported ↔ aligned check_89a2459f3a48_1 e :=
  allSupported_iff check_89a2459f3a48_1 e
example : tests check_89a2459f3a48_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第一条（节选）　为了加强本市市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d9a4a2ff15a_1 : Rule :=
  ⟨"加强本市市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6d9a4a2ff15a_1 (e : Evidence) :
    review check_6d9a4a2ff15a_1 e = .allSupported ↔ aligned check_6d9a4a2ff15a_1 e :=
  allSupported_iff check_6d9a4a2ff15a_1 e
example : tests check_6d9a4a2ff15a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第一条（节选）　为了加强城市生活垃圾分类管理，控制污染，改善城市人居环境，促进生态文明建设，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b16d6615c3e_1 : Rule :=
  ⟨"加强城市生活垃圾分类管理", "控制污染", ["改善城市人居环境", "促进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_6b16d6615c3e_1 (e : Evidence) :
    review check_6b16d6615c3e_1 e = .allSupported ↔ aligned check_6b16d6615c3e_1 e :=
  allSupported_iff check_6b16d6615c3e_1 e
example : tests check_6b16d6615c3e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7915c59f7f4d_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_7915c59f7f4d_1 (e : Evidence) :
    review check_7915c59f7f4d_1 e = .allSupported ↔ aligned check_7915c59f7f4d_1 e :=
  allSupported_iff check_7915c59f7f4d_1 e
example : tests check_7915c59f7f4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第一条（节选）　为了加强星湖风景名胜区七星岩景区的保护和管理，合理利用风景名胜资源，根据《风景名胜区条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ee056cda4e03_1 : Rule :=
  ⟨"加强星湖风景名胜区七星岩景区的保护和管理", "合理利用风景名胜资源", [], (some "根据《风景名胜区条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ee056cda4e03_1 (e : Evidence) :
    review check_ee056cda4e03_1 e = .allSupported ↔ aligned check_ee056cda4e03_1 e :=
  allSupported_iff check_ee056cda4e03_1 e
example : tests check_ee056cda4e03_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第一条（节选）　为了加强燃气管理，保障燃气供应，防止和减少燃气安全事故，保障公民生命财产安全和公共安全，维护燃气用户和燃气经营者的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bffdb70d1a41_1 : Rule :=
  ⟨"加强燃气管理", "保障燃气供应", ["防止和减少燃气安全事故", "保障公民生命财产安全和公共安全", "维护燃气用户和燃气经营者的合法权益", "促进燃气事业高质量发展"], (some "根据《中华人民共和国安全生产法》、《城镇燃气管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bffdb70d1a41_1 (e : Evidence) :
    review check_bffdb70d1a41_1 e = .allSupported ↔ aligned check_bffdb70d1a41_1 e :=
  allSupported_iff check_bffdb70d1a41_1 e
example : tests check_bffdb70d1a41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
