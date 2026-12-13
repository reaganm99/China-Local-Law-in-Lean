import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第一条（节选）　为了促进全民阅读，提高公民的思想道德素质和科学文化素质，传承中华优秀传统文化，促进文化强市建设，根据《中华人民共和国公共文化服务保障法》、《全民阅读促进条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2026add92f2_1 : Rule :=
  ⟨"促进全民阅读", "提高公民的思想道德素质和科学文化素质", ["传承中华优秀传统文化", "促进文化强市建设"], (some "根据《中华人民共和国公共文化服务保障法》、《全民阅读促进条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_e2026add92f2_1 (e : Evidence) :
    review check_e2026add92f2_1 e = .allSupported ↔ aligned check_e2026add92f2_1 e :=
  allSupported_iff check_e2026add92f2_1 e
example : tests check_e2026add92f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第一条（节选）　为了规范地方立法活动，提高地方立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2a8025cadf57_1 : Rule :=
  ⟨"规范地方立法活动", "提高地方立法质量", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_2a8025cadf57_1 (e : Evidence) :
    review check_2a8025cadf57_1 e = .allSupported ↔ aligned check_2a8025cadf57_1 e :=
  allSupported_iff check_2a8025cadf57_1 e
example : tests check_2a8025cadf57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美、文明、宜居的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00aef399f7f7_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美、文明、宜居的城市环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_00aef399f7f7_1 (e : Evidence) :
    review check_00aef399f7f7_1 e = .allSupported ↔ aligned check_00aef399f7f7_1 e :=
  allSupported_iff check_00aef399f7f7_1 e
example : tests check_00aef399f7f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第一条（节选）　为了加强工业园区建设，促进工业园区高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_116f64bd05ae_1 : Rule :=
  ⟨"加强工业园区建设", "促进工业园区高质量发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_116f64bd05ae_1 (e : Evidence) :
    review check_116f64bd05ae_1 e = .allSupported ↔ aligned check_116f64bd05ae_1 e :=
  allSupported_iff check_116f64bd05ae_1 e
example : tests check_116f64bd05ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第一条（节选）　为了加强对城乡排水与污水处理的管理，保障排水与污水处理设施安全运行，防治水污染和内涝灾害，保障公民生命、财产安全和公共安全，推进生态文明建设，根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a17d194bf51c_1 : Rule :=
  ⟨"加强对城乡排水与污水处理的管理", "保障排水与污水处理设施安全运行", ["防治水污染和内涝灾害", "保障公民生命、财产安全和公共安全", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_a17d194bf51c_1 (e : Evidence) :
    review check_a17d194bf51c_1 e = .allSupported ↔ aligned check_a17d194bf51c_1 e :=
  allSupported_iff check_a17d194bf51c_1 e
example : tests check_a17d194bf51c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，加强公民道德建设，促进社会文明，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d797307f3cdf_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "加强公民道德建设", ["促进社会文明"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d797307f3cdf_1 (e : Evidence) :
    review check_d797307f3cdf_1 e = .allSupported ↔ aligned check_d797307f3cdf_1 e :=
  allSupported_iff check_d797307f3cdf_1 e
example : tests check_d797307f3cdf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第一条（节选）　为了加强本市村庄规划建设管理，建设生态宜居的美丽乡村，促进乡村振兴，根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_598401ebae92_1 : Rule :=
  ⟨"加强本市村庄规划建设管理", "建设生态宜居的美丽乡村", ["促进乡村振兴"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等法律法规"), (some "结合本市实际")⟩
theorem rule_598401ebae92_1 (e : Evidence) :
    review check_598401ebae92_1 e = .allSupported ↔ aligned check_598401ebae92_1 e :=
  allSupported_iff check_598401ebae92_1 e
example : tests check_598401ebae92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第一条（节选）　为了规范生活垃圾分类管理，保护环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_00da94801d25_1 : Rule :=
  ⟨"规范生活垃圾分类管理", "保护环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_00da94801d25_1 (e : Evidence) :
    review check_00da94801d25_1 e = .allSupported ↔ aligned check_00da94801d25_1 e :=
  allSupported_iff check_00da94801d25_1 e
example : tests check_00da94801d25_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物的综合利用和无害化处理，保护和改善生态环境，促进我市畜牧业持续健康发展，根据《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_212ff0d5ddb7_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物的综合利用和无害化处理", ["保护和改善生态环境", "促进我市畜牧业持续健康发展"], (some "根据《中华人民共和国生态环境法典》、《畜禽规模养殖污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_212ff0d5ddb7_1 (e : Evidence) :
    review check_212ff0d5ddb7_1 e = .allSupported ↔ aligned check_212ff0d5ddb7_1 e :=
  allSupported_iff check_212ff0d5ddb7_1 e
example : tests check_212ff0d5ddb7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第一条（节选）　为了防治石材生产加工污染，保护和改善生态环境，促进本市石材产业持续健康发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f588c050059_1 : Rule :=
  ⟨"防治石材生产加工污染", "保护和改善生态环境", ["促进本市石材产业持续健康发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_4f588c050059_1 (e : Evidence) :
    review check_4f588c050059_1 e = .allSupported ↔ aligned check_4f588c050059_1 e :=
  allSupported_iff check_4f588c050059_1 e
example : tests check_4f588c050059_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第一条（节选）　为了加强对磨刀山遗址的保护，促进磨刀山遗址科学研究工作，传承中华民族优秀历史文化遗产，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ff5339fdfd24_1 : Rule :=
  ⟨"加强对磨刀山遗址的保护", "促进磨刀山遗址科学研究工作", ["传承中华民族优秀历史文化遗产"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ff5339fdfd24_1 (e : Evidence) :
    review check_ff5339fdfd24_1 e = .allSupported ↔ aligned check_ff5339fdfd24_1 e :=
  allSupported_iff check_ff5339fdfd24_1 e
example : tests check_ff5339fdfd24_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第一条（节选）　为了保障和提升郁南无核黄皮产品质量，加强郁南无核黄皮品牌的建设与保护，促进郁南无核黄皮产业高质量发展，推进乡村振兴，根据《中华人民共和国农业法》、《中华人民共和国农产品质量安全法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f38f23d24cc_1 : Rule :=
  ⟨"保障和提升郁南无核黄皮产品质量", "加强郁南无核黄皮品牌的建设与保护", ["促进郁南无核黄皮产业高质量发展", "推进乡村振兴"], (some "根据《中华人民共和国农业法》、《中华人民共和国农产品质量安全法》等法律法规"), (some "结合本市实际")⟩
theorem rule_1f38f23d24cc_1 (e : Evidence) :
    review check_1f38f23d24cc_1 e = .allSupported ↔ aligned check_1f38f23d24cc_1 e :=
  allSupported_iff check_1f38f23d24cc_1 e
example : tests check_1f38f23d24cc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
