import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场活力，加快发展新质生产力，推动经济社会高质量发展，根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》《山东省优化营商环境条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_23826127f011_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力", "加快发展新质生产力", "推动经济社会高质量发展"], (some "根据《中华人民共和国民营经济促进法》、国务院《优化营商环境条例》《山东省优化营商环境条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_23826127f011_1 (e : Evidence) :
    review check_23826127f011_1 e = .allSupported ↔ aligned check_23826127f011_1 e :=
  allSupported_iff check_23826127f011_1 e
example : tests check_23826127f011_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第一条（节选）　为了实施全民健身国家战略，提高公民身体素质和健康水平，构建更高水平的全民健身公共服务体系，根据《中华人民共和国体育法》《全民健身条例》《山东省全民健身条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0bd4a23a317b_1 : Rule :=
  ⟨"实施全民健身国家战略", "提高公民身体素质和健康水平", ["构建更高水平的全民健身公共服务体系"], (some "根据《中华人民共和国体育法》《全民健身条例》《山东省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_0bd4a23a317b_1 (e : Evidence) :
    review check_0bd4a23a317b_1 e = .allSupported ↔ aligned check_0bd4a23a317b_1 e :=
  allSupported_iff check_0bd4a23a317b_1 e
example : tests check_0bd4a23a317b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第一条（节选）　为了规范本市制定地方性法规活动，提高地方性法规质量，发挥地方立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_797c8ad1598d_1 : Rule :=
  ⟨"规范本市制定地方性法规活动", "提高地方性法规质量", ["发挥地方立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《山东省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_797c8ad1598d_1 (e : Evidence) :
    review check_797c8ad1598d_1 e = .allSupported ↔ aligned check_797c8ad1598d_1 e :=
  allSupported_iff check_797c8ad1598d_1 e
example : tests check_797c8ad1598d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《山东省城乡规划条例》等法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a91a1a6dd0d_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《山东省城乡规划条例》等法律、法规"), (some "结合实际")⟩
theorem rule_4a91a1a6dd0d_1 (e : Evidence) :
    review check_4a91a1a6dd0d_1 e = .allSupported ↔ aligned check_4a91a1a6dd0d_1 e :=
  allSupported_iff check_4a91a1a6dd0d_1 e
example : tests check_4a91a1a6dd0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742dd5860a7533
原文节选
第一条（节选）　为了加强城市供水管理，保障城市供水安全，维护用户和供水单位的合法权益，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b2664fadfd5f_1 : Rule :=
  ⟨"加强城市供水管理", "保障城市供水安全", ["维护用户和供水单位的合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b2664fadfd5f_1 (e : Evidence) :
    review check_b2664fadfd5f_1 e = .allSupported ↔ aligned check_b2664fadfd5f_1 e :=
  allSupported_iff check_b2664fadfd5f_1 e
example : tests check_b2664fadfd5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第一条（节选）　为了加强城镇容貌和环境卫生管理，创造整洁、优美的城镇环境，促进生态文明建设和高质量发展，根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d281de1720f_1 : Rule :=
  ⟨"加强城镇容貌和环境卫生管理", "创造整洁、优美的城镇环境", ["促进生态文明建设和高质量发展"], (some "根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3d281de1720f_1 (e : Evidence) :
    review check_3d281de1720f_1 e = .allSupported ↔ aligned check_3d281de1720f_1 e :=
  allSupported_iff check_3d281de1720f_1 e
example : tests check_3d281de1720f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第一条（节选）　为了防治大气污染，保护和改善大气环境，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，推进生态文明建设，根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_68710c08cc61_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_68710c08cc61_1 (e : Evidence) :
    review check_68710c08cc61_1 e = .allSupported ↔ aligned check_68710c08cc61_1 e :=
  allSupported_iff check_68710c08cc61_1 e
example : tests check_68710c08cc61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第一条（节选）　为了加强海上交通安全管理，维护海上交通秩序，保障生命财产安全，服务黄河流域生态保护和高质量发展国家战略，促进经济社会可持续发展，根据《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》《中华人民共和国港口法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2e3bed6c48d0_1 : Rule :=
  ⟨"加强海上交通安全管理", "维护海上交通秩序", ["保障生命财产安全", "服务黄河流域生态保护和高质量发展国家战略", "促进经济社会可持续发展"], (some "根据《中华人民共和国海上交通安全法》《中华人民共和国安全生产法》《中华人民共和国港口法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_2e3bed6c48d0_1 (e : Evidence) :
    review check_2e3bed6c48d0_1 e = .allSupported ↔ aligned check_2e3bed6c48d0_1 e :=
  allSupported_iff check_2e3bed6c48d0_1 e
example : tests check_2e3bed6c48d0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0238f1f7d5d85
原文节选
第一条（节选）　为了加强海岸带综合管理，保护海岸带生态环境，发挥海岸带在经济、社会、文化和生态文明建设中的重要作用，根据《中华人民共和国生态环境法典》《中华人民共和国海域使用管理法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1613ce2759a8_1 : Rule :=
  ⟨"加强海岸带综合管理", "保护海岸带生态环境", ["发挥海岸带在经济、社会、文化和生态文明建设中的重要作用"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国海域使用管理法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_1613ce2759a8_1 (e : Evidence) :
    review check_1613ce2759a8_1 e = .allSupported ↔ aligned check_1613ce2759a8_1 e :=
  allSupported_iff check_1613ce2759a8_1 e
example : tests check_1613ce2759a8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《山东省生活垃圾管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6c99f1471f73_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《中华人民共和国循环经济促进法》《山东省生活垃圾管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_6c99f1471f73_1 (e : Evidence) :
    review check_6c99f1471f73_1 e = .allSupported ↔ aligned check_6c99f1471f73_1 e :=
  allSupported_iff check_6c99f1471f73_1 e
example : tests check_6c99f1471f73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第一条（节选）　为了规范社会治理网格化服务管理工作，构建党组织领导的共建共治共享的社会治理格局，推进市域社会治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cec95c5852a0_1 : Rule :=
  ⟨"规范社会治理网格化服务管理工作", "构建党组织领导的共建共治共享的社会治理格局", ["推进市域社会治理体系和治理能力现代化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cec95c5852a0_1 (e : Evidence) :
    review check_cec95c5852a0_1 e = .allSupported ↔ aligned check_cec95c5852a0_1 e :=
  allSupported_iff check_cec95c5852a0_1 e
example : tests check_cec95c5852a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第一条（节选）　为了加强节水控水管理，促进黄河水等水资源节约集约利用，推动黄河三角洲生态保护和高质量发展，根据《中华人民共和国水法》《中华人民共和国黄河保护法》《山东省水资源条例》《山东省节约用水条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_106482520aac_1 : Rule :=
  ⟨"加强节水控水管理", "促进黄河水等水资源节约集约利用", ["推动黄河三角洲生态保护和高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国黄河保护法》《山东省水资源条例》《山东省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_106482520aac_1 (e : Evidence) :
    review check_106482520aac_1 e = .allSupported ↔ aligned check_106482520aac_1 e :=
  allSupported_iff check_106482520aac_1 e
example : tests check_106482520aac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
