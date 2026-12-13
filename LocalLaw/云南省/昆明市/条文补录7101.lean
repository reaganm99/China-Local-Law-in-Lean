import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《昆明市中小学幼儿园场地校舍建设保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2de191219
原文节选
第一条（节选）　为了加强对昆明市中小学、幼儿园场地校舍的建设和保护，保障和促进教育事业优先发展，根据《中华人民共和国教育法》、《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2bcc2f292a39_1 : Rule :=
  ⟨"加强对昆明市中小学、幼儿园场地校舍的建设和保护", "保障和促进教育事业优先发展", [], (some "根据《中华人民共和国教育法》、《中华人民共和国义务教育法》、《中华人民共和国城乡规划法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_2bcc2f292a39_1 (e : Evidence) :
    review check_2bcc2f292a39_1 e = .allSupported ↔ aligned check_2bcc2f292a39_1 e :=
  allSupported_iff check_2bcc2f292a39_1 e
example : tests check_2bcc2f292a39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第一条（节选）　为了增强学生体质，促进学生健康成长，根据《中华人民共和国教育法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_72f7661f52a4_1 : Rule :=
  ⟨"增强学生体质", "促进学生健康成长", [], (some "根据《中华人民共和国教育法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_72f7661f52a4_1 (e : Evidence) :
    review check_72f7661f52a4_1 e = .allSupported ↔ aligned check_72f7661f52a4_1 e :=
  allSupported_iff check_72f7661f52a4_1 e
example : tests check_72f7661f52a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ad2f08168a05_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定"), (some "结合本市实际")⟩
theorem rule_ad2f08168a05_1 (e : Evidence) :
    review check_ad2f08168a05_1 e = .allSupported ↔ aligned check_ad2f08168a05_1 e :=
  allSupported_iff check_ad2f08168a05_1 e
example : tests check_ad2f08168a05_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第一条（节选）　为了加强公共汽车客运管理，规范客运市场秩序，保障乘客、经营者及其相关从业人员的合法权益，促进城乡公共汽车客运协调发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d63762267307_1 : Rule :=
  ⟨"加强公共汽车客运管理", "规范客运市场秩序", ["保障乘客、经营者及其相关从业人员的合法权益", "促进城乡公共汽车客运协调发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d63762267307_1 (e : Evidence) :
    review check_d63762267307_1 e = .allSupported ↔ aligned check_d63762267307_1 e :=
  allSupported_iff check_d63762267307_1 e
example : tests check_d63762267307_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第一条（节选）　为了规范养老服务工作，完善养老服务体系，促进养老服务健康发展，弘扬社会主义核心价值观，根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_314241a8136c_1 : Rule :=
  ⟨"规范养老服务工作", "完善养老服务体系", ["促进养老服务健康发展", "弘扬社会主义核心价值观"], (some "根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_314241a8136c_1 (e : Evidence) :
    review check_314241a8136c_1 e = .allSupported ↔ aligned check_314241a8136c_1 e :=
  allSupported_iff check_314241a8136c_1 e
example : tests check_314241a8136c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1e75fd29e0
原文节选
第一条（节选）　为了加强再生资源回收管理，节约资源，保护环境，促进经济和社会可持续发展，根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95439ec4bd5f_1 : Rule :=
  ⟨"加强再生资源回收管理", "节约资源", ["保护环境", "促进经济和社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国循环经济促进法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_95439ec4bd5f_1 (e : Evidence) :
    review check_95439ec4bd5f_1 e = .allSupported ↔ aligned check_95439ec4bd5f_1 e :=
  allSupported_iff check_95439ec4bd5f_1 e
example : tests check_95439ec4bd5f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第一条（节选）　为了加强对历史文化名城的保护和管理，继承优秀的历史文化遗产，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《云南省历史文化名城名镇名村名街保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1fb030bb8a9d_1 : Rule :=
  ⟨"加强对历史文化名城的保护和管理", "继承优秀的历史文化遗产", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》和《云南省历史文化名城名镇名村名街保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_1fb030bb8a9d_1 (e : Evidence) :
    review check_1fb030bb8a9d_1 e = .allSupported ↔ aligned check_1fb030bb8a9d_1 e :=
  allSupported_iff check_1fb030bb8a9d_1 e
example : tests check_1fb030bb8a9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第一条（节选）　为了加强地下水的保护和管理，防治地下水超采和污染，保障地下水质量和可持续利用，推进生态文明建设，根据《中华人民共和国水法》和国务院《地下水管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8648c4fb3c6_1 : Rule :=
  ⟨"加强地下水的保护和管理", "防治地下水超采和污染", ["保障地下水质量和可持续利用", "推进生态文明建设"], (some "根据《中华人民共和国水法》和国务院《地下水管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f8648c4fb3c6_1 (e : Evidence) :
    review check_f8648c4fb3c6_1 e = .allSupported ↔ aligned check_f8648c4fb3c6_1 e :=
  allSupported_iff check_f8648c4fb3c6_1 e
example : tests check_f8648c4fb3c6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》《云南省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_56aa018d56cd_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡空间布局", ["改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》《云南省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_56aa018d56cd_1 (e : Evidence) :
    review check_56aa018d56cd_1 e = .allSupported ↔ aligned check_56aa018d56cd_1 e :=
  allSupported_iff check_56aa018d56cd_1 e
example : tests check_56aa018d56cd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水用水安全，维护供水用水双方合法权益，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc9b53592022_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水用水安全", ["维护供水用水双方合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bc9b53592022_1 (e : Evidence) :
    review check_bc9b53592022_1 e = .allSupported ↔ aligned check_bc9b53592022_1 e :=
  allSupported_iff check_bc9b53592022_1 e
example : tests check_bc9b53592022_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第一条（节选）　为了规范城市地下管线管理，合理利用地下空间资源，保障地下管线安全运行，根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》和《云南省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7ada2b8e38d2_1 : Rule :=
  ⟨"规范城市地下管线管理", "合理利用地下空间资源", ["保障地下管线安全运行"], (some "根据《中华人民共和国城乡规划法》、《中华人民共和国建筑法》和《云南省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7ada2b8e38d2_1 (e : Evidence) :
    review check_7ada2b8e38d2_1 e = .allSupported ↔ aligned check_7ada2b8e38d2_1 e :=
  allSupported_iff check_7ada2b8e38d2_1 e
example : tests check_7ada2b8e38d2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第一条（节选）　为了规范城市管理综合行政执法，维护公共利益和社会秩序，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0b7f11ad147_1 : Rule :=
  ⟨"规范城市管理综合行政执法", "维护公共利益和社会秩序", ["保护公民、法人和其他组织的合法权益"], (some "根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e0b7f11ad147_1 (e : Evidence) :
    review check_e0b7f11ad147_1 e = .allSupported ↔ aligned check_e0b7f11ad147_1 e :=
  allSupported_iff check_e0b7f11ad147_1 e
example : tests check_e0b7f11ad147_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第一条（节选）　为了加强城市节约用水管理，科学合理利用水资源，促进经济社会的可持续发展，建设节约型社会，根据《中华人民共和国水法》、《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_07a174633bef_1 : Rule :=
  ⟨"加强城市节约用水管理", "科学合理利用水资源", ["促进经济社会的可持续发展", "建设节约型社会"], (some "根据《中华人民共和国水法》、《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_07a174633bef_1 (e : Evidence) :
    review check_07a174633bef_1 e = .allSupported ↔ aligned check_07a174633bef_1 e :=
  allSupported_iff check_07a174633bef_1 e
example : tests check_07a174633bef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第一条（节选）　为了促进城市轨道交通建设，加强城市轨道交通管理，保障城市轨道交通安全，维护乘客合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9fe057337e06_1 : Rule :=
  ⟨"促进城市轨道交通建设", "加强城市轨道交通管理", ["保障城市轨道交通安全", "维护乘客合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9fe057337e06_1 (e : Evidence) :
    review check_9fe057337e06_1 e = .allSupported ↔ aligned check_9fe057337e06_1 e :=
  allSupported_iff check_9fe057337e06_1 e
example : tests check_9fe057337e06_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第一条（节选）　为了加强城市道路管理，保障城市道路完好和通畅，充分发挥其功能，促进经济社会发展，根据国务院《城市道路管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_683f3652a228_1 : Rule :=
  ⟨"加强城市道路管理", "保障城市道路完好和通畅", ["充分发挥其功能", "促进经济社会发展"], (some "根据国务院《城市道路管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_683f3652a228_1 (e : Evidence) :
    review check_683f3652a228_1 e = .allSupported ↔ aligned check_683f3652a228_1 e :=
  allSupported_iff check_683f3652a228_1 e
example : tests check_683f3652a228_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第一条（节选）　为了加强对城镇排水与污水处理的管理，保障城镇排水与污水处理设施安全正常运行，防治城镇水污染和内涝灾害，改善水环境，保障公民生命、财产安全和公共安全，根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b731d81dfe0d_1 : Rule :=
  ⟨"加强对城镇排水与污水处理的管理", "保障城镇排水与污水处理设施安全正常运行", ["防治城镇水污染和内涝灾害", "改善水环境", "保障公民生命、财产安全和公共安全"], (some "根据《中华人民共和国生态环境法典》、国务院《城镇排水与污水处理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b731d81dfe0d_1 (e : Evidence) :
    review check_b731d81dfe0d_1 e = .allSupported ↔ aligned check_b731d81dfe0d_1 e :=
  allSupported_iff check_b731d81dfe0d_1 e
example : tests check_b731d81dfe0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d2499962fa7
原文节选
第一条（节选）　为了防治大气污染，确保大气环境质量优良，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2de1d706e95b_1 : Rule :=
  ⟨"防治大气污染", "确保大气环境质量优良", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_2de1d706e95b_1 (e : Evidence) :
    review check_2de1d706e95b_1 e = .allSupported ↔ aligned check_2de1d706e95b_1 e :=
  allSupported_iff check_2de1d706e95b_1 e
example : tests check_2de1d706e95b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2095431d4
原文节选
第一条（节选）　为了加强学校安全管理，预防和处理学校安全事故，保障学生和教职工的安全，维护学校正常的教育教学秩序，根据《中华人民共和国教育法》《云南省学校安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe97ab6ebb28_1 : Rule :=
  ⟨"加强学校安全管理", "预防和处理学校安全事故", ["保障学生和教职工的安全", "维护学校正常的教育教学秩序"], (some "根据《中华人民共和国教育法》《云南省学校安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fe97ab6ebb28_1 (e : Evidence) :
    review check_fe97ab6ebb28_1 e = .allSupported ↔ aligned check_fe97ab6ebb28_1 e :=
  allSupported_iff check_fe97ab6ebb28_1 e
example : tests check_fe97ab6ebb28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会持续健康发展，根据《中华人民共和国安全生产法》《云南省安全生产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_805215e0c397_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会持续健康发展"], (some "根据《中华人民共和国安全生产法》《云南省安全生产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_805215e0c397_1 (e : Evidence) :
    review check_805215e0c397_1 e = .allSupported ↔ aligned check_805215e0c397_1 e :=
  allSupported_iff check_805215e0c397_1 e
example : tests check_805215e0c397_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第一条（节选）　为了规范客运出租汽车的管理，提高服务质量，保障乘客和经营者及其从业人员的合法权益，促进客运出租汽车行业的健康发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b8e5cba23f30_1 : Rule :=
  ⟨"规范客运出租汽车的管理", "提高服务质量", ["保障乘客和经营者及其从业人员的合法权益", "促进客运出租汽车行业的健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_b8e5cba23f30_1 (e : Evidence) :
    review check_b8e5cba23f30_1 e = .allSupported ↔ aligned check_b8e5cba23f30_1 e :=
  allSupported_iff check_b8e5cba23f30_1 e
example : tests check_b8e5cba23f30_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第一条（节选）　为了保障和规范工会对劳动法律、法规执行情况的监督，维护劳动者的合法权益，协调劳动关系，促进经济社会发展，根据《中华人民共和国工会法》、《中华人民共和国劳动法》和《云南省实施〈中华人民共和国工会法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34dc228e38ec_1 : Rule :=
  ⟨"保障和规范工会对劳动法律、法规执行情况的监督", "维护劳动者的合法权益", ["协调劳动关系", "促进经济社会发展"], (some "根据《中华人民共和国工会法》、《中华人民共和国劳动法》和《云南省实施〈中华人民共和国工会法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_34dc228e38ec_1 (e : Evidence) :
    review check_34dc228e38ec_1 e = .allSupported ↔ aligned check_34dc228e38ec_1 e :=
  allSupported_iff check_34dc228e38ec_1 e
example : tests check_34dc228e38ec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第一条（节选）　为了弘扬奉献、友爱、互助、进步的志愿服务精神，规范志愿服务活动，保障志愿者组织和志愿者的合法权益，促进志愿服务事业健康发展，结合本市实际，制定本条例。
并列立法目的及地方背景
-/
def check_1c29325dfb70_1 : Rule :=
  ⟨"弘扬奉献、友爱、互助、进步的志愿服务精神", "规范志愿服务活动", ["保障志愿者组织和志愿者的合法权益", "促进志愿服务事业健康发展"], none, (some "结合本市实际")⟩
theorem rule_1c29325dfb70_1 (e : Evidence) :
    review check_1c29325dfb70_1 e = .allSupported ↔ aligned check_1c29325dfb70_1 e :=
  allSupported_iff check_1c29325dfb70_1 e
example : tests check_1c29325dfb70_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第一条（节选）　为了加强户外广告管理，规范户外广告活动，维护消费者合法权益，改善市容市貌，依据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9ba129a496f0_1 : Rule :=
  ⟨"加强户外广告管理", "规范户外广告活动", ["维护消费者合法权益", "改善市容市貌"], (some "依据《中华人民共和国广告法》、国务院《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9ba129a496f0_1 (e : Evidence) :
    review check_9ba129a496f0_1 e = .allSupported ↔ aligned check_9ba129a496f0_1 e :=
  allSupported_iff check_9ba129a496f0_1 e
example : tests check_9ba129a496f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第一条（节选）　为了加强旅游业管理，规范旅游市场秩序，保障旅游者、旅游经营者和旅游从业人员的合法权益，促进旅游业的持续健康发展，根据《中华人民共和国旅游法》《云南省旅游条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_16951e37d460_1 : Rule :=
  ⟨"加强旅游业管理", "规范旅游市场秩序", ["保障旅游者、旅游经营者和旅游从业人员的合法权益", "促进旅游业的持续健康发展"], (some "根据《中华人民共和国旅游法》《云南省旅游条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_16951e37d460_1 (e : Evidence) :
    review check_16951e37d460_1 e = .allSupported ↔ aligned check_16951e37d460_1 e :=
  allSupported_iff check_16951e37d460_1 e
example : tests check_16951e37d460_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第一条（节选）　为了规范村务公开，健全和完善村民自治制度，保障村民依法行使知情权、参与权、决策权和监督权，促进社会和谐发展，根据《中华人民共和国村民委员会组织法》、《云南省实施〈中华人民共和国村民委员会组织法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b486ba50a4e7_1 : Rule :=
  ⟨"规范村务公开", "健全和完善村民自治制度", ["保障村民依法行使知情权、参与权、决策权和监督权", "促进社会和谐发展"], (some "根据《中华人民共和国村民委员会组织法》、《云南省实施〈中华人民共和国村民委员会组织法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b486ba50a4e7_1 (e : Evidence) :
    review check_b486ba50a4e7_1 e = .allSupported ↔ aligned check_b486ba50a4e7_1 e :=
  allSupported_iff check_b486ba50a4e7_1 e
example : tests check_b486ba50a4e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市松华坝水库保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f110ab30d6
原文节选
第一条（节选）　为了加强松华坝水库的保护，防止水体污染，保障居民饮用水安全和身体健康，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《云南省实施〈中华人民共和国水法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_846d07661d62_1 : Rule :=
  ⟨"加强松华坝水库的保护", "防止水体污染", ["保障居民饮用水安全和身体健康"], (some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《云南省实施〈中华人民共和国水法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_846d07661d62_1 (e : Evidence) :
    review check_846d07661d62_1 e = .allSupported ↔ aligned check_846d07661d62_1 e :=
  allSupported_iff check_846d07661d62_1 e
example : tests check_846d07661d62_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da52e2193a
原文节选
第一条（节选）　为了维护残疾人的合法权益，促进残疾人事业的发展，根据《中华人民共和国残疾人保障法》《云南省残疾人保障条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dce70bc5af7f_1 : Rule :=
  ⟨"维护残疾人的合法权益", "促进残疾人事业的发展", [], (some "根据《中华人民共和国残疾人保障法》《云南省残疾人保障条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_dce70bc5af7f_1 (e : Evidence) :
    review check_dce70bc5af7f_1 e = .allSupported ↔ aligned check_dce70bc5af7f_1 e :=
  allSupported_iff check_dce70bc5af7f_1 e
example : tests check_dce70bc5af7f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a3441793
原文节选
第一条（节选）　为了加强殡葬管理和服务，推进殡葬改革，保护生态环境，促进社会主义精神文明建设，根据国务院《殡葬管理条例》、《云南省殡葬管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_966939bbf22f_1 : Rule :=
  ⟨"加强殡葬管理和服务", "推进殡葬改革", ["保护生态环境", "促进社会主义精神文明建设"], (some "根据国务院《殡葬管理条例》、《云南省殡葬管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_966939bbf22f_1 (e : Evidence) :
    review check_966939bbf22f_1 e = .allSupported ↔ aligned check_966939bbf22f_1 e :=
  allSupported_iff check_966939bbf22f_1 e
example : tests check_966939bbf22f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第一条（节选）　为了优化民营经济发展环境，保障民营经济组织公平有序参与市场竞争，维护民营经济组织合法权益，促进民营经济高质量发展，根据《中华人民共和国中小企业促进法》《促进个体工商户发展条例》《优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f4e1f81339bd_1 : Rule :=
  ⟨"优化民营经济发展环境", "保障民营经济组织公平有序参与市场竞争", ["维护民营经济组织合法权益", "促进民营经济高质量发展"], (some "根据《中华人民共和国中小企业促进法》《促进个体工商户发展条例》《优化营商环境条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f4e1f81339bd_1 (e : Evidence) :
    review check_f4e1f81339bd_1 e = .allSupported ↔ aligned check_f4e1f81339bd_1 e :=
  allSupported_iff check_f4e1f81339bd_1 e
example : tests check_f4e1f81339bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643abd8aaf6017
原文节选
第一条（节选）　为了规范对流动人口的服务管理，保障流动人口的合法权益，促进经济社会协调发展，根据《居住证暂行条例》《云南省流动人口服务管理条例》等有关法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ea0235e0099_1 : Rule :=
  ⟨"规范对流动人口的服务管理", "保障流动人口的合法权益", ["促进经济社会协调发展"], (some "根据《居住证暂行条例》《云南省流动人口服务管理条例》等有关法规"), (some "结合本市实际")⟩
theorem rule_3ea0235e0099_1 (e : Evidence) :
    review check_3ea0235e0099_1 e = .allSupported ↔ aligned check_3ea0235e0099_1 e :=
  allSupported_iff check_3ea0235e0099_1 e
example : tests check_3ea0235e0099_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《云南省消防条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30b2145e9465_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《云南省消防条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_30b2145e9465_1 (e : Evidence) :
    review check_30b2145e9465_1 e = .allSupported ↔ aligned check_30b2145e9465_1 e :=
  allSupported_iff check_30b2145e9465_1 e
example : tests check_30b2145e9465_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第一条（节选）　为了加强清水海水资源的保护，保障饮用水安全，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_09c65fb6cccb_1 : Rule :=
  ⟨"加强清水海水资源的保护", "保障饮用水安全", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_09c65fb6cccb_1 (e : Evidence) :
    review check_09c65fb6cccb_1 e = .allSupported ↔ aligned check_09c65fb6cccb_1 e :=
  allSupported_iff check_09c65fb6cccb_1 e
example : tests check_09c65fb6cccb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第一条（节选）　为了规范清真食品生产经营，加强清真食品管理，促进清真食品行业健康发展，维护民族团结，根据《中华人民共和国食品安全法》、国务院《城市民族工作条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9134a8b2eaa8_1 : Rule :=
  ⟨"规范清真食品生产经营", "加强清真食品管理", ["促进清真食品行业健康发展", "维护民族团结"], (some "根据《中华人民共和国食品安全法》、国务院《城市民族工作条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9134a8b2eaa8_1 (e : Evidence) :
    review check_9134a8b2eaa8_1 e = .allSupported ↔ aligned check_9134a8b2eaa8_1 e :=
  allSupported_iff check_9134a8b2eaa8_1 e
example : tests check_9134a8b2eaa8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第一条（节选）　为了加强燃气管理，维护燃气用户和经营者的合法权益，促进燃气事业发展，保障社会公共安全，根据国务院《城镇燃气管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1db376a4822_1 : Rule :=
  ⟨"加强燃气管理", "维护燃气用户和经营者的合法权益", ["促进燃气事业发展", "保障社会公共安全"], (some "根据国务院《城镇燃气管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e1db376a4822_1 (e : Evidence) :
    review check_e1db376a4822_1 e = .allSupported ↔ aligned check_e1db376a4822_1 e :=
  allSupported_iff check_e1db376a4822_1 e
example : tests check_e1db376a4822_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，保障物业的合理使用，促进社区建设，根据《中华人民共和国民法典》《物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d9b6de488bcc_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["保障物业的合理使用", "促进社区建设"], (some "根据《中华人民共和国民法典》《物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_d9b6de488bcc_1 (e : Evidence) :
    review check_d9b6de488bcc_1 e = .allSupported ↔ aligned check_d9b6de488bcc_1 e :=
  allSupported_iff check_d9b6de488bcc_1 e
example : tests check_d9b6de488bcc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第一条（节选）　为了加强生活垃圾管理，改善城乡人居环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8e05d4791ce3_1 : Rule :=
  ⟨"加强生活垃圾管理", "改善城乡人居环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》、《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8e05d4791ce3_1 (e : Evidence) :
    review check_8e05d4791ce3_1 e = .allSupported ↔ aligned check_8e05d4791ce3_1 e :=
  allSupported_iff check_8e05d4791ce3_1 e
example : tests check_8e05d4791ce3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第一条（节选）　为了增强自主创新能力，提高区域核心竞争力，推动经济社会全面协调可持续发展，根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《云南省专利促进与保护条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6932ab7639aa_1 : Rule :=
  ⟨"增强自主创新能力", "提高区域核心竞争力", ["推动经济社会全面协调可持续发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国商标法》、《中华人民共和国著作权法》、《云南省专利促进与保护条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6932ab7639aa_1 (e : Evidence) :
    review check_6932ab7639aa_1 e = .allSupported ↔ aligned check_6932ab7639aa_1 e :=
  allSupported_iff check_6932ab7639aa_1 e
example : tests check_6932ab7639aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第一条（节选）　为了加强石寨山大遗址保护管理，促进石寨山大遗址文化研究与阐释，传承弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f78206499c73_1 : Rule :=
  ⟨"加强石寨山大遗址保护管理", "促进石寨山大遗址文化研究与阐释", ["传承弘扬中华优秀传统文化"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f78206499c73_1 (e : Evidence) :
    review check_f78206499c73_1 e = .allSupported ↔ aligned check_f78206499c73_1 e :=
  allSupported_iff check_f78206499c73_1 e
example : tests check_f78206499c73_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，加强创新型城市建设，推动科技创新支撑和引领高质量发展，根据《中华人民共和国科学技术进步法》、《云南省科学技术进步条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9a320f1e1525_1 : Rule :=
  ⟨"全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", ["促进科技成果向现实生产力转化", "加强创新型城市建设", "推动科技创新支撑和引领高质量发展"], (some "根据《中华人民共和国科学技术进步法》、《云南省科学技术进步条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_9a320f1e1525_1 (e : Evidence) :
    review check_9a320f1e1525_1 e = .allSupported ↔ aligned check_9a320f1e1525_1 e :=
  allSupported_iff check_9a320f1e1525_1 e
example : tests check_9a320f1e1525_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第一条（节选）　为了保障老年人的合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的传统美德和社会文明风尚，根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5e3c948f57b0_1 : Rule :=
  ⟨"保障老年人的合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的传统美德和社会文明风尚"], (some "根据《中华人民共和国老年人权益保障法》《云南省老年人权益保障条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5e3c948f57b0_1 (e : Evidence) :
    review check_5e3c948f57b0_1 e = .allSupported ↔ aligned check_5e3c948f57b0_1 e :=
  allSupported_iff check_5e3c948f57b0_1 e
example : tests check_5e3c948f57b0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第一条（节选）　为了维护道路交通秩序，预防和减少交通事故，保护人身安全，保护公民、法人和其他组织的财产安全及其他合法权益，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《云南省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbea430a187b_1 : Rule :=
  ⟨"维护道路交通秩序", "预防和减少交通事故", ["保护人身安全", "保护公民、法人和其他组织的财产安全及其他合法权益"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《云南省道路交通安全条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fbea430a187b_1 (e : Evidence) :
    review check_fbea430a187b_1 e = .allSupported ↔ aligned check_fbea430a187b_1 e :=
  allSupported_iff check_fbea430a187b_1 e
example : tests check_fbea430a187b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产的保护，根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7574ffbe1e09_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强非物质文化遗产的保护", [], (some "根据《中华人民共和国非物质文化遗产法》《云南省非物质文化遗产保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7574ffbe1e09_1 (e : Evidence) :
    review check_7574ffbe1e09_1 e = .allSupported ↔ aligned check_7574ffbe1e09_1 e :=
  allSupported_iff check_7574ffbe1e09_1 e
example : tests check_7574ffbe1e09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第一条（节选）　为了加强和规范预防职务犯罪工作，减少和遏制职务犯罪，促进国家工作人员依法、公正、廉洁履行职责，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_42ecadf79dfa_1 : Rule :=
  ⟨"加强和规范预防职务犯罪工作", "减少和遏制职务犯罪", ["促进国家工作人员依法、公正、廉洁履行职责"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_42ecadf79dfa_1 (e : Evidence) :
    review check_42ecadf79dfa_1 e = .allSupported ↔ aligned check_42ecadf79dfa_1 e :=
  allSupported_iff check_42ecadf79dfa_1 e
example : tests check_42ecadf79dfa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第一条（节选）　为了保障昆明滇池国家旅游度假区（以下简称度假区）可持续发展，规范度假区的管理，根据有关法律、法规，结合昆明市实际，制定本条例。
并列立法目的与制定依据
-/
def check_673143c14a88_1 : Rule :=
  ⟨"保障昆明滇池国家旅游度假区（以下简称度假区）可持续发展", "规范度假区的管理", [], (some "根据有关法律、法规"), (some "结合昆明市实际")⟩
theorem rule_673143c14a88_1 (e : Evidence) :
    review check_673143c14a88_1 e = .allSupported ↔ aligned check_673143c14a88_1 e :=
  allSupported_iff check_673143c14a88_1 e
example : tests check_673143c14a88_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第一条（节选）　为了保障和促进昆明经济技术开发区（以下简称经开区）的经济社会发展，发挥经开区的示范带动作用，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_757eb7f43d28_1 : Rule :=
  ⟨"保障和促进昆明经济技术开发区（以下简称经开区）的经济社会发展", "发挥经开区的示范带动作用", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_757eb7f43d28_1 (e : Evidence) :
    review check_757eb7f43d28_1 e = .allSupported ↔ aligned check_757eb7f43d28_1 e :=
  allSupported_iff check_757eb7f43d28_1 e
example : tests check_757eb7f43d28_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第一条（节选）　为了促进和保障昆明高新技术产业开发区（以下简称高新区）的经济社会发展，增强自主创新能力，规范高新区的管理，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6603e1f86389_1 : Rule :=
  ⟨"促进和保障昆明高新技术产业开发区（以下简称高新区）的经济社会发展", "增强自主创新能力", ["规范高新区的管理"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6603e1f86389_1 (e : Evidence) :
    review check_6603e1f86389_1 e = .allSupported ↔ aligned check_6603e1f86389_1 e :=
  allSupported_iff check_6603e1f86389_1 e
example : tests check_6603e1f86389_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
