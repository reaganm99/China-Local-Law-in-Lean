import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《海口市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e
原文节选
第一条（节选）　为保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利，做好代表建议、批评和意见的办理工作，发挥代表作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d452c2f4128a_1 : Rule :=
  ⟨"保障市人民代表大会代表（以下简称代表）依法行使提出建议、批评和意见的权利", "做好代表建议、批评和意见的办理工作", ["发挥代表作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本市实际")⟩
theorem rule_d452c2f4128a_1 (e : Evidence) :
    review check_d452c2f4128a_1 e = .allSupported ↔ aligned check_d452c2f4128a_1 e :=
  allSupported_iff check_d452c2f4128a_1 e
example : tests check_d452c2f4128a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市人民代表大会常务委员会讨论决定重大事项办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d
原文节选
第一条（节选）　为保障和规范海口市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定本行政区域内重大事项的职权，推进决策的科学化、民主化、法治化，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c70c2068c099_1 : Rule :=
  ⟨"保障和规范海口市人民代表大会常务委员会（以下简称市人大常委会）依法行使讨论、决定本行政区域内重大事项的职权", "推进决策的科学化、民主化、法治化", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定"), (some "结合本市实际")⟩
theorem rule_c70c2068c099_1 (e : Evidence) :
    review check_c70c2068c099_1 e = .allSupported ↔ aligned check_c70c2068c099_1 e :=
  allSupported_iff check_c70c2068c099_1 e
example : tests check_c70c2068c099_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第一条（节选）　为了加强传统村落保护，传承和弘扬优秀传统文化，建设美丽乡村，促进乡村振兴，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_4ad65a9a9418_1 : Rule :=
  ⟨"加强传统村落保护", "传承和弘扬优秀传统文化", ["建设美丽乡村", "促进乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4ad65a9a9418_1 (e : Evidence) :
    review check_4ad65a9a9418_1 e = .allSupported ↔ aligned check_4ad65a9a9418_1 e :=
  allSupported_iff check_4ad65a9a9418_1 e
example : tests check_4ad65a9a9418_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第一条（节选）　为了加强公园的建设和管理，发挥公园的公共服务功能，满足人民群众休闲、娱乐、健身等生活需要，改善人居生态环境，根据国务院《城市绿化条例》、《海南省城镇园林绿化条例》等有关法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_91a3e2e534f7_1 : Rule :=
  ⟨"加强公园的建设和管理", "发挥公园的公共服务功能", ["满足人民群众休闲、娱乐、健身等生活需要", "改善人居生态环境"], (some "根据国务院《城市绿化条例》、《海南省城镇园林绿化条例》等有关法规"), (some "结合本市实际")⟩
theorem rule_91a3e2e534f7_1 (e : Evidence) :
    review check_91a3e2e534f7_1 e = .allSupported ↔ aligned check_91a3e2e534f7_1 e :=
  allSupported_iff check_91a3e2e534f7_1 e
example : tests check_91a3e2e534f7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第一条（节选）　为了改善农村人居环境，建设宜居宜业和美乡村，推进乡村振兴战略实施，根据《中华人民共和国乡村振兴促进法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_11d69a996a9d_1 : Rule :=
  ⟨"改善农村人居环境", "建设宜居宜业和美乡村", ["推进乡村振兴战略实施"], (some "根据《中华人民共和国乡村振兴促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_11d69a996a9d_1 (e : Evidence) :
    review check_11d69a996a9d_1 e = .allSupported ↔ aligned check_11d69a996a9d_1 e :=
  allSupported_iff check_11d69a996a9d_1 e
example : tests check_11d69a996a9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba
原文节选
第一条（节选）　为了加强本市出租汽车的客运管理，提高服务质量，规范市场秩序，维护乘客、经营者及从业人员的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eb2336caf7cb_1 : Rule :=
  ⟨"加强本市出租汽车的客运管理", "提高服务质量", ["规范市场秩序", "维护乘客、经营者及从业人员的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_eb2336caf7cb_1 (e : Evidence) :
    review check_eb2336caf7cb_1 e = .allSupported ↔ aligned check_eb2336caf7cb_1 e :=
  allSupported_iff check_eb2336caf7cb_1 e
example : tests check_eb2336caf7cb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第一条（节选）　为了规范本市制定地方性法规活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《海南省制定与批准地方性法规条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8857ef91bd5b_1 : Rule :=
  ⟨"规范本市制定地方性法规活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》和《海南省制定与批准地方性法规条例》"), (some "结合本市实际")⟩
theorem rule_8857ef91bd5b_1 (e : Evidence) :
    review check_8857ef91bd5b_1 e = .allSupported ↔ aligned check_8857ef91bd5b_1 e :=
  allSupported_iff check_8857ef91bd5b_1 e
example : tests check_8857ef91bd5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第一条（节选）　为加强海口市历史文化名城的保护，继承和弘扬优秀历史文化，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际情况，制定本条例。
并列立法目的与制定依据
-/
def check_606fdc3be4c2_1 : Rule :=
  ⟨"加强海口市历史文化名城的保护", "继承和弘扬优秀历史文化", [], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》和国务院《历史文化名城名镇名村保护条例》等法律、法规"), (some "结合本市实际情况")⟩
theorem rule_606fdc3be4c2_1 (e : Evidence) :
    review check_606fdc3be4c2_1 e = .allSupported ↔ aligned check_606fdc3be4c2_1 e :=
  allSupported_iff check_606fdc3be4c2_1 e
example : tests check_606fdc3be4c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第一条（节选）　为加强古树名木的保护管理，促进经济、社会和环境的协调发展，根据《中华人民共和国森林法》、《城市绿化条例》等法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_d1ddec3364b8_1 : Rule :=
  ⟨"加强古树名木的保护管理", "促进经济、社会和环境的协调发展", [], (some "根据《中华人民共和国森林法》、《城市绿化条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_d1ddec3364b8_1 (e : Evidence) :
    review check_d1ddec3364b8_1 e = .allSupported ↔ aligned check_d1ddec3364b8_1 e :=
  allSupported_iff check_d1ddec3364b8_1 e
example : tests check_d1ddec3364b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第一条（节选）　为了防治噪声污染，保障公众健康，保护和改善生活环境，维护社会和谐，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国噪声污染防治法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c6b1965e2153_1 : Rule :=
  ⟨"防治噪声污染", "保障公众健康", ["保护和改善生活环境", "维护社会和谐", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国噪声污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c6b1965e2153_1 (e : Evidence) :
    review check_c6b1965e2153_1 e = .allSupported ↔ aligned check_c6b1965e2153_1 e :=
  allSupported_iff check_c6b1965e2153_1 e
example : tests check_c6b1965e2153_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第一条（节选）　为了加强城乡规划管理，保障城乡规划的实施，协调城乡空间布局，改善人居环境，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》、《海南省城乡规划条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bfbbf9ab7d58_1 : Rule :=
  ⟨"加强城乡规划管理", "保障城乡规划的实施", ["协调城乡空间布局", "改善人居环境", "促进城乡经济社会全面协调可持续发展"], (some "根据《中华人民共和国城乡规划法》、《海南省城乡规划条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bfbbf9ab7d58_1 (e : Evidence) :
    review check_bfbbf9ab7d58_1 e = .allSupported ↔ aligned check_bfbbf9ab7d58_1 e :=
  allSupported_iff check_bfbbf9ab7d58_1 e
example : tests check_bfbbf9ab7d58_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第一条（节选）　为加强本市供水、排水和节约用水管理，合理开发、利用、保护水资源，促进经济和社会的可持续发展，根据国家有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7d249ff2f7c_1 : Rule :=
  ⟨"加强本市供水、排水和节约用水管理", "合理开发、利用、保护水资源", ["促进经济和社会的可持续发展"], (some "根据国家有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e7d249ff2f7c_1 (e : Evidence) :
    review check_e7d249ff2f7c_1 e = .allSupported ↔ aligned check_e7d249ff2f7c_1 e :=
  allSupported_iff check_e7d249ff2f7c_1 e
example : tests check_e7d249ff2f7c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第一条（节选）　为了加强本市城市公共交通客运管理，规范公交客运市场秩序，维护乘客、经营者及从业人员的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11d0d8697cc2_1 : Rule :=
  ⟨"加强本市城市公共交通客运管理", "规范公交客运市场秩序", ["维护乘客、经营者及从业人员的合法权益"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_11d0d8697cc2_1 (e : Evidence) :
    review check_11d0d8697cc2_1 e = .allSupported ↔ aligned check_11d0d8697cc2_1 e :=
  allSupported_iff check_11d0d8697cc2_1 e
example : tests check_11d0d8697cc2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第一条（节选）　为了加强城市容貌的建设与管理，创造整洁、美观的城市环境，保障人体健康与生命安全，促进经济社会可持续发展，根据国务院《城市市容和环境卫生管理条例》《海南省城乡容貌和环境卫生管理条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_383742da7f32_1 : Rule :=
  ⟨"加强城市容貌的建设与管理", "创造整洁、美观的城市环境", ["保障人体健康与生命安全", "促进经济社会可持续发展"], (some "根据国务院《城市市容和环境卫生管理条例》《海南省城乡容貌和环境卫生管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_383742da7f32_1 (e : Evidence) :
    review check_383742da7f32_1 e = .allSupported ↔ aligned check_383742da7f32_1 e :=
  allSupported_iff check_383742da7f32_1 e
example : tests check_383742da7f32_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市城市绿线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042
原文节选
第一条（节选）　为了有效保护和管理城市绿地，加强生态环境建设，创造良好的宜居环境，促进经济社会可持续发展，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和《海南省城镇园林绿化条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_478a8727bc8a_1 : Rule :=
  ⟨"有效保护和管理城市绿地", "加强生态环境建设", ["创造良好的宜居环境", "促进经济社会可持续发展"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》和《海南省城镇园林绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_478a8727bc8a_1 (e : Evidence) :
    review check_478a8727bc8a_1 e = .allSupported ↔ aligned check_478a8727bc8a_1 e :=
  allSupported_iff check_478a8727bc8a_1 e
example : tests check_478a8727bc8a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第一条（节选）　为了加强城市基础设施用地管理，保障城市基础设施的正常、高效运转，完善城市功能，促进城市可持续、健康发展，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_4d59b310d134_1 : Rule :=
  ⟨"加强城市基础设施用地管理", "保障城市基础设施的正常、高效运转", ["完善城市功能", "促进城市可持续、健康发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4d59b310d134_1 (e : Evidence) :
    review check_4d59b310d134_1 e = .allSupported ↔ aligned check_4d59b310d134_1 e :=
  allSupported_iff check_4d59b310d134_1 e
example : tests check_4d59b310d134_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第一条（节选）　为促进城镇园林绿化事业的发展，改善城镇生态环境，根据国务院《城市绿化条例》和《海南省城镇园林绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b0caa63b752_1 : Rule :=
  ⟨"促进城镇园林绿化事业的发展", "改善城镇生态环境", [], (some "根据国务院《城市绿化条例》和《海南省城镇园林绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3b0caa63b752_1 (e : Evidence) :
    review check_3b0caa63b752_1 e = .allSupported ↔ aligned check_3b0caa63b752_1 e :=
  allSupported_iff check_3b0caa63b752_1 e
example : tests check_3b0caa63b752_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第一条（节选）　为了建立与海南自由贸易港相适应的居家养老服务体系，促进和规范居家养老服务发展，满足居家老年人养老服务需求，提高老年人生活质量，根据《中华人民共和国老年人权益保障法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53b99561f587_1 : Rule :=
  ⟨"建立与海南自由贸易港相适应的居家养老服务体系", "促进和规范居家养老服务发展", ["满足居家老年人养老服务需求", "提高老年人生活质量"], (some "根据《中华人民共和国老年人权益保障法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_53b99561f587_1 (e : Evidence) :
    review check_53b99561f587_1 e = .allSupported ↔ aligned check_53b99561f587_1 e :=
  allSupported_iff check_53b99561f587_1 e
example : tests check_53b99561f587_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第一条（节选）　为了加强市政设施管理，保障市政设施安全有序高效运行，推进新型市政基础设施建设，服务城市高质量发展、高品质生活，根据国务院《城市道路管理条例》和《海南省城市市政设施管理条例》等规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_49e1a0e23cd7_1 : Rule :=
  ⟨"加强市政设施管理", "保障市政设施安全有序高效运行", ["推进新型市政基础设施建设", "服务城市高质量发展、高品质生活"], (some "根据国务院《城市道路管理条例》和《海南省城市市政设施管理条例》等规定"), (some "结合本市实际")⟩
theorem rule_49e1a0e23cd7_1 (e : Evidence) :
    review check_49e1a0e23cd7_1 e = .allSupported ↔ aligned check_49e1a0e23cd7_1 e :=
  allSupported_iff check_49e1a0e23cd7_1 e
example : tests check_49e1a0e23cd7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织、志愿服务对象的合法权益，鼓励和规范志愿服务，弘扬奉献、友爱、互助、进步的志愿精神，培育和践行社会主义核心价值观，促进社会文明进步，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fd2b0c6a2d57_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织、志愿服务对象的合法权益", "鼓励和规范志愿服务", ["弘扬奉献、友爱、互助、进步的志愿精神", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fd2b0c6a2d57_1 (e : Evidence) :
    review check_fd2b0c6a2d57_1 e = .allSupported ↔ aligned check_fd2b0c6a2d57_1 e :=
  allSupported_iff check_fd2b0c6a2d57_1 e
example : tests check_fd2b0c6a2d57_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第一条（节选）　为了加强房屋安全管理，保障房屋安全使用，维护公共安全和公众利益，根据《中华人民共和国建筑法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_60382a2061a4_1 : Rule :=
  ⟨"加强房屋安全管理", "保障房屋安全使用", ["维护公共安全和公众利益"], (some "根据《中华人民共和国建筑法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_60382a2061a4_1 (e : Evidence) :
    review check_60382a2061a4_1 e = .allSupported ↔ aligned check_60382a2061a4_1 e :=
  allSupported_iff check_60382a2061a4_1 e
example : tests check_60382a2061a4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境质量，保障公众健康，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_11e05a88ce23_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境质量", ["保障公众健康"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_11e05a88ce23_1 (e : Evidence) :
    review check_11e05a88ce23_1 e = .allSupported ↔ aligned check_11e05a88ce23_1 e :=
  allSupported_iff check_11e05a88ce23_1 e
example : tests check_11e05a88ce23_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第一条（节选）　为了促进智慧城市建设，提升城市治理体系和治理能力现代化水平，实现城市可持续发展，推动海南自由贸易港建设，根据《中华人民共和国海南自由贸易港法》《海南省大数据开发应用条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_43fca26123dc_1 : Rule :=
  ⟨"促进智慧城市建设", "提升城市治理体系和治理能力现代化水平", ["实现城市可持续发展", "推动海南自由贸易港建设"], (some "根据《中华人民共和国海南自由贸易港法》《海南省大数据开发应用条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_43fca26123dc_1 (e : Evidence) :
    review check_43fca26123dc_1 e = .allSupported ↔ aligned check_43fca26123dc_1 e :=
  allSupported_iff check_43fca26123dc_1 e
example : tests check_43fca26123dc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第一条（节选）　为了保护和改善海南自由贸易港海口江东新区（以下简称江东新区）生态环境，推进国家生态文明试验区建设，根据《中华人民共和国海南自由贸易港法》《中华人民共和国环境保护法》《海南自由贸易港海口江东新区条例》等法律、法规，结合江东新区实际，制定本条例。
并列立法目的与制定依据
-/
def check_12485d76007f_1 : Rule :=
  ⟨"保护和改善海南自由贸易港海口江东新区（以下简称江东新区）生态环境", "推进国家生态文明试验区建设", [], (some "根据《中华人民共和国海南自由贸易港法》《中华人民共和国环境保护法》《海南自由贸易港海口江东新区条例》等法律、法规"), (some "结合江东新区实际")⟩
theorem rule_12485d76007f_1 (e : Evidence) :
    review check_12485d76007f_1 e = .allSupported ↔ aligned check_12485d76007f_1 e :=
  allSupported_iff check_12485d76007f_1 e
example : tests check_12485d76007f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，维护社会公平正义，根据《中华人民共和国法律援助法》《海南省法律援助规定》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_bae2b395882f_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["维护社会公平正义"], (some "根据《中华人民共和国法律援助法》《海南省法律援助规定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bae2b395882f_1 (e : Evidence) :
    review check_bae2b395882f_1 e = .allSupported ↔ aligned check_bae2b395882f_1 e :=
  allSupported_iff check_bae2b395882f_1 e
example : tests check_bae2b395882f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第一条（节选）　为了预防和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》《海南自由贸易港消防条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bb1b3e249e94_1 : Rule :=
  ⟨"预防和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》《海南自由贸易港消防条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_bb1b3e249e94_1 (e : Evidence) :
    review check_bb1b3e249e94_1 e = .allSupported ↔ aligned check_bb1b3e249e94_1 e :=
  allSupported_iff check_bb1b3e249e94_1 e
example : tests check_bb1b3e249e94_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第一条（节选）　为了保障湾长制实施，加强海湾管理，保护和改善海湾生态环境，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_cf4085c03796_1 : Rule :=
  ⟨"保障湾长制实施", "加强海湾管理", ["保护和改善海湾生态环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_cf4085c03796_1 (e : Evidence) :
    review check_cf4085c03796_1 e = .allSupported ↔ aligned check_cf4085c03796_1 e :=
  allSupported_iff check_cf4085c03796_1 e
example : tests check_cf4085c03796_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第一条（节选）　为了加强爱国卫生工作，提高社会卫生水平，保障公民身体健康，促进经济社会协调发展，根据《海南省爱国卫生管理条例》等有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_6b5b02c7cf71_1 : Rule :=
  ⟨"加强爱国卫生工作", "提高社会卫生水平", ["保障公民身体健康", "促进经济社会协调发展"], (some "根据《海南省爱国卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_6b5b02c7cf71_1 (e : Evidence) :
    review check_6b5b02c7cf71_1 e = .allSupported ↔ aligned check_6b5b02c7cf71_1 e :=
  allSupported_iff check_6b5b02c7cf71_1 e
example : tests check_6b5b02c7cf71_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第一条（节选）　为了加强生活垃圾分类管理，提升生活垃圾减量化、资源化和无害化水平，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_3275fa3ccb9d_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "提升生活垃圾减量化、资源化和无害化水平", ["促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3275fa3ccb9d_1 (e : Evidence) :
    review check_3275fa3ccb9d_1 e = .allSupported ↔ aligned check_3275fa3ccb9d_1 e :=
  allSupported_iff check_3275fa3ccb9d_1 e
example : tests check_3275fa3ccb9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市电动自行车管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe
原文节选
第一条（节选）　为了加强电动自行车管理，保障道路交通安全、畅通、有序，保护道路交通参与者的合法权益，根据《中华人民共和国道路交通安全法》等法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c6156c519629_1 : Rule :=
  ⟨"加强电动自行车管理", "保障道路交通安全、畅通、有序", ["保护道路交通参与者的合法权益"], (some "根据《中华人民共和国道路交通安全法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c6156c519629_1 (e : Evidence) :
    review check_c6156c519629_1 e = .allSupported ↔ aligned check_c6156c519629_1 e :=
  allSupported_iff check_c6156c519629_1 e
example : tests check_c6156c519629_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fd313632330b_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fd313632330b_1 (e : Evidence) :
    review check_fd313632330b_1 e = .allSupported ↔ aligned check_fd313632330b_1 e :=
  allSupported_iff check_fd313632330b_1 e
example : tests check_fd313632330b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市社区居民委员会服务场所建设保障办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2
原文节选
第一条（节选）　为了保障社区居民委员会（以下简称社区居委会）服务场所建设，优化社区居委会工作环境，提高社区居委会公共服务水平，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_55762765ede7_1 : Rule :=
  ⟨"保障社区居民委员会（以下简称社区居委会）服务场所建设", "优化社区居委会工作环境", ["提高社区居委会公共服务水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_55762765ede7_1 (e : Evidence) :
    review check_55762765ede7_1 e = .allSupported ↔ aligned check_55762765ede7_1 e :=
  allSupported_iff check_55762765ede7_1 e
example : tests check_55762765ede7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第一条（节选）　为了促进科技创新，加快发展新质生产力，实施创新驱动发展战略，建设高水平国家创新型城市，根据《中华人民共和国科学技术进步法》《海南自由贸易港科技开放创新若干规定》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_199af14e04bf_1 : Rule :=
  ⟨"促进科技创新", "加快发展新质生产力", ["实施创新驱动发展战略", "建设高水平国家创新型城市"], (some "根据《中华人民共和国科学技术进步法》《海南自由贸易港科技开放创新若干规定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_199af14e04bf_1 (e : Evidence) :
    review check_199af14e04bf_1 e = .allSupported ↔ aligned check_199af14e04bf_1 e :=
  allSupported_iff check_199af14e04bf_1 e
example : tests check_199af14e04bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第一条（节选）　为了加强美舍河的保护管理，改善生态环境和人居环境，推进生态文明建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国环境保护法》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c31ffc7ce71c_1 : Rule :=
  ⟨"加强美舍河的保护管理", "改善生态环境和人居环境", ["推进生态文明建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国环境保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c31ffc7ce71c_1 (e : Evidence) :
    review check_c31ffc7ce71c_1 e = .allSupported ↔ aligned check_c31ffc7ce71c_1 e :=
  allSupported_iff check_c31ffc7ce71c_1 e
example : tests check_c31ffc7ce71c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第一条（节选）　为了规范对违法建筑的防控和处置工作，保障城乡规划有效实施，维护社会公共利益，根据《中华人民共和国城乡规划法》、《海南省城乡规划条例》和《海南省查处违法建筑若干规定》等有关法律、法规的规定，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_8ed4966f512e_1 : Rule :=
  ⟨"规范对违法建筑的防控和处置工作", "保障城乡规划有效实施", ["维护社会公共利益"], (some "根据《中华人民共和国城乡规划法》、《海南省城乡规划条例》和《海南省查处违法建筑若干规定》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_8ed4966f512e_1 (e : Evidence) :
    review check_8ed4966f512e_1 e = .allSupported ↔ aligned check_8ed4966f512e_1 e :=
  allSupported_iff check_8ed4966f512e_1 e
example : tests check_8ed4966f512e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第一条（节选）　为了加强非物质文化遗产保护，传承海口历史文脉，弘扬中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》、《海南省非物质文化遗产规定》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_52658ddc8f99_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "传承海口历史文脉", ["弘扬中华优秀传统文化"], (some "根据《中华人民共和国非物质文化遗产法》、《海南省非物质文化遗产规定》等法律、法规"), (some "结合本市实际")⟩
theorem rule_52658ddc8f99_1 (e : Evidence) :
    review check_52658ddc8f99_1 e = .allSupported ↔ aligned check_52658ddc8f99_1 e :=
  allSupported_iff check_52658ddc8f99_1 e
example : tests check_52658ddc8f99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第一条（节选）　为了加强对革命历史文化的保护传承，传承红色基因，弘扬革命精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b695aa2c037e_1 : Rule :=
  ⟨"加强对革命历史文化的保护传承", "传承红色基因", ["弘扬革命精神", "培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_b695aa2c037e_1 (e : Evidence) :
    review check_b695aa2c037e_1 e = .allSupported ↔ aligned check_b695aa2c037e_1 e :=
  allSupported_iff check_b695aa2c037e_1 e
example : tests check_b695aa2c037e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第一条（节选）　为了加强龙塘饮用水水源的保护，防治水污染，保障公众健康，促进经济社会可持续发展，根据《中华人民共和国水污染防治法》《海南省饮用水水源保护条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c3860c10e9f3_1 : Rule :=
  ⟨"加强龙塘饮用水水源的保护", "防治水污染", ["保障公众健康", "促进经济社会可持续发展"], (some "根据《中华人民共和国水污染防治法》《海南省饮用水水源保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c3860c10e9f3_1 (e : Evidence) :
    review check_c3860c10e9f3_1 e = .allSupported ↔ aligned check_c3860c10e9f3_1 e :=
  allSupported_iff check_c3860c10e9f3_1 e
example : tests check_c3860c10e9f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
