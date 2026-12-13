import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第一条（节选）　为了加强传统村落保护，传承中华优秀传统文化，合理利用传统村落资源，促进乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6bd8705c5241_1 : Rule :=
  ⟨"加强传统村落保护", "传承中华优秀传统文化", ["合理利用传统村落资源", "促进乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6bd8705c5241_1 (e : Evidence) :
    review check_6bd8705c5241_1 e = .allSupported ↔ aligned check_6bd8705c5241_1 e :=
  allSupported_iff check_6bd8705c5241_1 e
example : tests check_6bd8705c5241_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第一条（节选）　为了贯彻实施全民健身国家战略，构建更高水平的全民健身公共服务体系，促进本市公民健身活动的开展，提升全民健康水平，增强全民体质，根据《中华人民共和国体育法》、国务院《全民健身条例》、《陕西省全民健身条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c77e3f17aa62_1 : Rule :=
  ⟨"贯彻实施全民健身国家战略", "构建更高水平的全民健身公共服务体系", ["促进本市公民健身活动的开展", "提升全民健康水平", "增强全民体质"], (some "根据《中华人民共和国体育法》、国务院《全民健身条例》、《陕西省全民健身条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_c77e3f17aa62_1 (e : Evidence) :
    review check_c77e3f17aa62_1 e = .allSupported ↔ aligned check_c77e3f17aa62_1 e :=
  allSupported_iff check_c77e3f17aa62_1 e
example : tests check_c77e3f17aa62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第一条（节选）　为了保护北部山区生态环境，改善北部山区生态功能，促进人与自然和谐共生，推进建设黄河中游生态保护和高质量发展核心示范区，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0373655375c3_1 : Rule :=
  ⟨"保护北部山区生态环境", "改善北部山区生态功能", ["促进人与自然和谐共生", "推进建设黄河中游生态保护和高质量发展核心示范区"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0373655375c3_1 (e : Evidence) :
    review check_0373655375c3_1 e = .allSupported ↔ aligned check_0373655375c3_1 e :=
  allSupported_iff check_0373655375c3_1 e
example : tests check_0373655375c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，保证宪法、法律和法规的实施，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c2820e8b8453_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "保证宪法、法律和法规的实施"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》《陕西省地方立法条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c2820e8b8453_1 (e : Evidence) :
    review check_c2820e8b8453_1 e = .allSupported ↔ aligned check_c2820e8b8453_1 e :=
  allSupported_iff check_c2820e8b8453_1 e
example : tests check_c2820e8b8453_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第一条（节选）　为了改善城市市容和环境卫生，创造整洁、优美、文明、和谐的城市环境，根据国务院《城市市容和环境卫生管理条例》、《陕西省城市市容环境卫生条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8fd2ca845e3_1 : Rule :=
  ⟨"改善城市市容和环境卫生", "创造整洁、优美、文明、和谐的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》、《陕西省城市市容环境卫生条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_b8fd2ca845e3_1 (e : Evidence) :
    review check_b8fd2ca845e3_1 e = .allSupported ↔ aligned check_b8fd2ca845e3_1 e :=
  allSupported_iff check_b8fd2ca845e3_1 e
example : tests check_b8fd2ca845e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第一条（节选）　为了规范海绵城市建设管理，增强城市防涝能力，保护和改善城市生态环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e637a517c4f_1 : Rule :=
  ⟨"规范海绵城市建设管理", "增强城市防涝能力", ["保护和改善城市生态环境"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_8e637a517c4f_1 (e : Evidence) :
    review check_8e637a517c4f_1 e = .allSupported ↔ aligned check_8e637a517c4f_1 e :=
  allSupported_iff check_8e637a517c4f_1 e
example : tests check_8e637a517c4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第一条（节选）　为了规范和加强城镇居民二次供水管理，保障生活用水需求和安全，根据国务院《城市供水条例》《陕西省城乡供水用水条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ce0b0a05f96d_1 : Rule :=
  ⟨"规范和加强城镇居民二次供水管理", "保障生活用水需求和安全", [], (some "根据国务院《城市供水条例》《陕西省城乡供水用水条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_ce0b0a05f96d_1 (e : Evidence) :
    review check_ce0b0a05f96d_1 e = .allSupported ↔ aligned check_ce0b0a05f96d_1 e :=
  allSupported_iff check_ce0b0a05f96d_1 e
example : tests check_ce0b0a05f96d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第一条（节选）　为防治大气污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_baec4ad0fda2_1 : Rule :=
  ⟨"防治大气污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_baec4ad0fda2_1 (e : Evidence) :
    review check_baec4ad0fda2_1 e = .allSupported ↔ aligned check_baec4ad0fda2_1 e :=
  allSupported_iff check_baec4ad0fda2_1 e
example : tests check_baec4ad0fda2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市建筑工地扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd669fefe4bce
原文节选
第一条（节选）　为了防治建筑工地扬尘污染，保护和改善大气环境，保障公众健康，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f964e7431002_1 : Rule :=
  ⟨"防治建筑工地扬尘污染", "保护和改善大气环境", ["保障公众健康"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_f964e7431002_1 (e : Evidence) :
    review check_f964e7431002_1 e = .allSupported ↔ aligned check_f964e7431002_1 e :=
  allSupported_iff check_f964e7431002_1 e
example : tests check_f964e7431002_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第一条（节选）　为了加强韩城古城保护，传承和弘扬优秀传统文化，根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《陕西省历史文化名城名镇名村保护条例》等法律、法规，结合韩城古城实际，制定本条例。
并列立法目的与制定依据
-/
def check_8710586137b1_1 : Rule :=
  ⟨"加强韩城古城保护", "传承和弘扬优秀传统文化", [], (some "根据《中华人民共和国文物保护法》、国务院《历史文化名城名镇名村保护条例》、《陕西省历史文化名城名镇名村保护条例》等法律、法规"), (some "结合韩城古城实际")⟩
theorem rule_8710586137b1_1 (e : Evidence) :
    review check_8710586137b1_1 e = .allSupported ↔ aligned check_8710586137b1_1 e :=
  allSupported_iff check_8710586137b1_1 e
example : tests check_8710586137b1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障城乡居民饮用水安全，维护公众健康，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a51a1a7c7a97_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障城乡居民饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_a51a1a7c7a97_1 (e : Evidence) :
    review check_a51a1a7c7a97_1 e = .allSupported ↔ aligned check_a51a1a7c7a97_1 e :=
  allSupported_iff check_a51a1a7c7a97_1 e
example : tests check_a51a1a7c7a97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
