import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第一条（节选）　为了加强中小学校、幼儿园的规划建设，促进教育事业健康发展，根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7629b2acbbe3_1 : Rule :=
  ⟨"加强中小学校、幼儿园的规划建设", "促进教育事业健康发展", [], (some "根据《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国城乡规划法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7629b2acbbe3_1 (e : Evidence) :
    review check_7629b2acbbe3_1 e = .allSupported ↔ aligned check_7629b2acbbe3_1 e :=
  allSupported_iff check_7629b2acbbe3_1 e
example : tests check_7629b2acbbe3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第一条（节选）　为了规范我市地方立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》和《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b974e8d83f89_1 : Rule :=
  ⟨"规范我市地方立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》和《福建省人民代表大会及其常务委员会立法条例》等法律法规的规定"), (some "结合本市实际")⟩
theorem rule_b974e8d83f89_1 (e : Evidence) :
    review check_b974e8d83f89_1 e = .allSupported ↔ aligned check_b974e8d83f89_1 e :=
  allSupported_iff check_b974e8d83f89_1 e
example : tests check_b974e8d83f89_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第一条（节选）　为了改善农村人居环境，建设生态宜居的美丽乡村，推进乡村振兴战略实施，根据《中华人民共和国乡村振兴促进法》《福建省乡村振兴促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3599a8bb4526_1 : Rule :=
  ⟨"改善农村人居环境", "建设生态宜居的美丽乡村", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国乡村振兴促进法》《福建省乡村振兴促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3599a8bb4526_1 (e : Evidence) :
    review check_3599a8bb4526_1 e = .allSupported ↔ aligned check_3599a8bb4526_1 e :=
  allSupported_iff check_3599a8bb4526_1 e
example : tests check_3599a8bb4526_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善生态环境，建设宜居城市和生态园林城市，根据国务院《城市绿化条例》《福建省城市园林绿化管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_27b322dc3cb1_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善生态环境", ["建设宜居城市和生态园林城市"], (some "根据国务院《城市绿化条例》《福建省城市园林绿化管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_27b322dc3cb1_1 (e : Evidence) :
    review check_27b322dc3cb1_1 e = .allSupported ↔ aligned check_27b322dc3cb1_1 e :=
  allSupported_iff check_27b322dc3cb1_1 e
example : tests check_27b322dc3cb1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第一条（节选）　为了保护奇和洞遗址，传承优秀历史文化，根据《中华人民共和国文物保护法》《福建省文物保护管理条例》等有关法律、法规，结合奇和洞遗址保护实际，制定本条例。
并列立法目的与制定依据
-/
def check_dc40a8f26159_1 : Rule :=
  ⟨"保护奇和洞遗址", "传承优秀历史文化", [], (some "根据《中华人民共和国文物保护法》《福建省文物保护管理条例》等有关法律、法规"), (some "结合奇和洞遗址保护实际")⟩
theorem rule_dc40a8f26159_1 (e : Evidence) :
    review check_dc40a8f26159_1 e = .allSupported ↔ aligned check_dc40a8f26159_1 e :=
  allSupported_iff check_dc40a8f26159_1 e
example : tests check_dc40a8f26159_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第一条（节选）　为了推进和保障河长制实施，加强河湖保护管理，落实属地责任，健全长效机制，推进生态文明建设，根据《中华人民共和国水法》、《福建省水资源条例》、《福建省生态文明建设促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7a4ff55686e5_1 : Rule :=
  ⟨"推进和保障河长制实施", "加强河湖保护管理", ["落实属地责任", "健全长效机制", "推进生态文明建设"], (some "根据《中华人民共和国水法》、《福建省水资源条例》、《福建省生态文明建设促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7a4ff55686e5_1 (e : Evidence) :
    review check_7a4ff55686e5_1 e = .allSupported ↔ aligned check_7a4ff55686e5_1 e :=
  allSupported_iff check_7a4ff55686e5_1 e
example : tests check_7a4ff55686e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第一条（节选）　为了传承中华优秀传统文化，弘扬社会主义核心价值观，坚定文化自信，加强客家文化的保护力度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c731c0733e39_1 : Rule :=
  ⟨"传承中华优秀传统文化", "弘扬社会主义核心价值观", ["坚定文化自信", "加强客家文化的保护力度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c731c0733e39_1 (e : Evidence) :
    review check_c731c0733e39_1 e = .allSupported ↔ aligned check_c731c0733e39_1 e :=
  allSupported_iff check_c731c0733e39_1 e
example : tests check_c731c0733e39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第一条（节选）　为了规范户外广告和招牌的管理，优化市容环境，提升城市品质，保障公共安全，根据《中华人民共和国城乡规划法》《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3da722b0da77_1 : Rule :=
  ⟨"规范户外广告和招牌的管理", "优化市容环境", ["提升城市品质", "保障公共安全"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国广告法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3da722b0da77_1 (e : Evidence) :
    review check_3da722b0da77_1 e = .allSupported ↔ aligned check_3da722b0da77_1 e :=
  allSupported_iff check_3da722b0da77_1 e
example : tests check_3da722b0da77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_87d2ab12bcb9_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《福建省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_87d2ab12bcb9_1 (e : Evidence) :
    review check_87d2ab12bcb9_1 e = .allSupported ↔ aligned check_87d2ab12bcb9_1 e :=
  allSupported_iff check_87d2ab12bcb9_1 e
example : tests check_87d2ab12bcb9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进公民养成文明行为习惯，提升社会文明程度，推进社会主义精神文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6e514d429798_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "引导和促进公民养成文明行为习惯", ["提升社会文明程度", "推进社会主义精神文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6e514d429798_1 (e : Evidence) :
    review check_6e514d429798_1 e = .allSupported ↔ aligned check_6e514d429798_1 e :=
  allSupported_iff check_6e514d429798_1 e
example : tests check_6e514d429798_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第一条（节选）　为了加强汀江流域生态环境保护，提高资源合理利用效率，保障生态安全，推进生态文明建设和经济社会高质量发展，实现人与自然和谐共生，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2176cbef33e_1 : Rule :=
  ⟨"加强汀江流域生态环境保护", "提高资源合理利用效率", ["保障生态安全", "推进生态文明建设和经济社会高质量发展", "实现人与自然和谐共生"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e2176cbef33e_1 (e : Evidence) :
    review check_e2176cbef33e_1 e = .allSupported ↔ aligned check_e2176cbef33e_1 e :=
  allSupported_iff check_e2176cbef33e_1 e
example : tests check_e2176cbef33e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第一条（节选）　为了加强电动自行车管理，维护道路交通秩序，引导文明出行，预防、减少交通事故和火灾事故，保障人民群众生命财产安全，根据《中华人民共和国道路交通安全法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0d4b833aeb67_1 : Rule :=
  ⟨"加强电动自行车管理", "维护道路交通秩序", ["引导文明出行", "预防、减少交通事故和火灾事故", "保障人民群众生命财产安全"], (some "根据《中华人民共和国道路交通安全法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0d4b833aeb67_1 (e : Evidence) :
    review check_0d4b833aeb67_1 e = .allSupported ↔ aligned check_0d4b833aeb67_1 e :=
  allSupported_iff check_0d4b833aeb67_1 e
example : tests check_0d4b833aeb67_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第一条（节选）　为了加强长汀历史文化名城的保护，继承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a2e8e301f15_1 : Rule :=
  ⟨"加强长汀历史文化名城的保护", "继承和弘扬优秀历史文化", [], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》和《福建省历史文化名城名镇名村和传统村落保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2a2e8e301f15_1 (e : Evidence) :
    review check_2a2e8e301f15_1 e = .allSupported ↔ aligned check_2a2e8e301f15_1 e :=
  allSupported_iff check_2a2e8e301f15_1 e
example : tests check_2a2e8e301f15_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第一条（节选）　为了促进长汀水土流失区的生态文明建设，推动水土流失精准治理深层治理，保护和合理利用水土资源，改善生态环境，保障人与自然和谐共生，根据《中华人民共和国水土保持法》《福建省水土保持条例》《福建省生态文明建设促进条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_02ca895d971c_1 : Rule :=
  ⟨"促进长汀水土流失区的生态文明建设", "推动水土流失精准治理深层治理", ["保护和合理利用水土资源", "改善生态环境", "保障人与自然和谐共生"], (some "根据《中华人民共和国水土保持法》《福建省水土保持条例》《福建省生态文明建设促进条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_02ca895d971c_1 (e : Evidence) :
    review check_02ca895d971c_1 e = .allSupported ↔ aligned check_02ca895d971c_1 e :=
  allSupported_iff check_02ca895d971c_1 e
example : tests check_02ca895d971c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，维护公众生命安全和身体健康，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《福建省水资源条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2062644816b_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", ["维护公众生命安全和身体健康"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《福建省水资源条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c2062644816b_1 (e : Evidence) :
    review check_c2062644816b_1 e = .allSupported ↔ aligned check_c2062644816b_1 e :=
  allSupported_iff check_c2062644816b_1 e
example : tests check_c2062644816b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
