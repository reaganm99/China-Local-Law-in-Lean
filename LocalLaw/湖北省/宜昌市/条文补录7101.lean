import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第一条（节选）　为了规范市人民代表大会及其常务委员会立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据地方组织法、立法法和我省立法条例的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_661ebb005e7d_1 : Rule :=
  ⟨"规范市人民代表大会及其常务委员会立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据地方组织法、立法法和我省立法条例的有关规定"), (some "结合本市实际")⟩
theorem rule_661ebb005e7d_1 (e : Evidence) :
    review check_661ebb005e7d_1 e = .allSupported ↔ aligned check_661ebb005e7d_1 e :=
  allSupported_iff check_661ebb005e7d_1 e
example : tests check_661ebb005e7d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第一条（节选）　为了维护业主、物业服务人和其他当事人的合法权益，规范住宅小区物业管理活动，营造良好的居住环境，根据《中华人民共和国民法典》《物业管理条例》《湖北省物业服务和管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2d60c21cc54_1 : Rule :=
  ⟨"维护业主、物业服务人和其他当事人的合法权益", "规范住宅小区物业管理活动", ["营造良好的居住环境"], (some "根据《中华人民共和国民法典》《物业管理条例》《湖北省物业服务和管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e2d60c21cc54_1 (e : Evidence) :
    review check_e2d60c21cc54_1 e = .allSupported ↔ aligned check_e2d60c21cc54_1 e :=
  allSupported_iff check_e2d60c21cc54_1 e
example : tests check_e2d60c21cc54_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文节选
第一条（节选）　为了加强宜昌市城区建筑物外立面管理，创造整洁、优美的城市环境，根据《中华人民共和国城乡规划法》、《城市市容和环境卫生管理条例》、《湖北省城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7972b8d2b3c5_1 : Rule :=
  ⟨"加强宜昌市城区建筑物外立面管理", "创造整洁、优美的城市环境", [], (some "根据《中华人民共和国城乡规划法》、《城市市容和环境卫生管理条例》、《湖北省城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_7972b8d2b3c5_1 (e : Evidence) :
    review check_7972b8d2b3c5_1 e = .allSupported ↔ aligned check_7972b8d2b3c5_1 e :=
  allSupported_iff check_7972b8d2b3c5_1 e
example : tests check_7972b8d2b3c5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第一条（节选）　为了保护城区重点绿地，改善城市生态环境，根据有关法律、法规，结合本市城区实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0a44e93ee50_1 : Rule :=
  ⟨"保护城区重点绿地", "改善城市生态环境", [], (some "根据有关法律、法规"), (some "结合本市城区实际")⟩
theorem rule_b0a44e93ee50_1 (e : Evidence) :
    review check_b0a44e93ee50_1 e = .allSupported ↔ aligned check_b0a44e93ee50_1 e :=
  allSupported_iff check_b0a44e93ee50_1 e
example : tests check_b0a44e93ee50_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第一条（节选）　为了有效防治扬尘污染，改善大气环境质量，保障公众健康，推进生态文明建设，根据《中华人民共和国生态环境法典》《湖北省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31de57e66cc9_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善大气环境质量", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《湖北省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_31de57e66cc9_1 (e : Evidence) :
    review check_31de57e66cc9_1 e = .allSupported ↔ aligned check_31de57e66cc9_1 e :=
  allSupported_iff check_31de57e66cc9_1 e
example : tests check_31de57e66cc9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第一条（节选）　为了保护和改善沮漳河流域生态环境，推进流域综合治理和统筹发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5322ac292f95_1 : Rule :=
  ⟨"保护和改善沮漳河流域生态环境", "推进流域综合治理和统筹发展", ["实现人与自然和谐共生"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_5322ac292f95_1 (e : Evidence) :
    review check_5322ac292f95_1 e = .allSupported ↔ aligned check_5322ac292f95_1 e :=
  allSupported_iff check_5322ac292f95_1 e
example : tests check_5322ac292f95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善城市生态环境，推进长江大保护典范城市建设，促进人与自然和谐共生，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c53010df2f2_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护和改善城市生态环境", ["推进长江大保护典范城市建设", "促进人与自然和谐共生"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_1c53010df2f2_1 (e : Evidence) :
    review check_1c53010df2f2_1 e = .allSupported ↔ aligned check_1c53010df2f2_1 e :=
  allSupported_iff check_1c53010df2f2_1 e
example : tests check_1c53010df2f2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第一条（节选）　为加强非物质文化遗产保护，弘扬社会主义核心价值观，传承与发展中华优秀传统文化，根据《中华人民共和国非物质文化遗产法》《湖北省非物质文化遗产条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_66c0ca4d7260_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "弘扬社会主义核心价值观", ["传承与发展中华优秀传统文化"], (some "根据《中华人民共和国非物质文化遗产法》《湖北省非物质文化遗产条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_66c0ca4d7260_1 (e : Evidence) :
    review check_66c0ca4d7260_1 e = .allSupported ↔ aligned check_66c0ca4d7260_1 e :=
  allSupported_iff check_66c0ca4d7260_1 e
example : tests check_66c0ca4d7260_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文节选
第一条（节选）　为了保护和改善黄柏河流域环境，保护水资源，防治水污染，保障饮用水安全，推进生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97c124674c42_1 : Rule :=
  ⟨"保护和改善黄柏河流域环境", "保护水资源", ["防治水污染", "保障饮用水安全", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国长江保护法》等法律法规"), (some "结合本市实际")⟩
theorem rule_97c124674c42_1 (e : Evidence) :
    review check_97c124674c42_1 e = .allSupported ↔ aligned check_97c124674c42_1 e :=
  allSupported_iff check_97c124674c42_1 e
example : tests check_97c124674c42_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
