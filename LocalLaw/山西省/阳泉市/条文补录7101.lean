import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第一条（节选）　为了加强对住宅专项维修资金的管理，保障住宅共用部位、共用设施设备的维修和正常使用，维护资金所有者的合法权益，根据《中华人民共和国民法典》《物业管理条例》和《山西省物业管理条例》等有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_28d1f0f418bf_1 : Rule :=
  ⟨"加强对住宅专项维修资金的管理", "保障住宅共用部位、共用设施设备的维修和正常使用", ["维护资金所有者的合法权益"], (some "根据《中华人民共和国民法典》《物业管理条例》和《山西省物业管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_28d1f0f418bf_1 (e : Evidence) :
    review check_28d1f0f418bf_1 e = .allSupported ↔ aligned check_28d1f0f418bf_1 e :=
  allSupported_iff check_28d1f0f418bf_1 e
example : tests check_28d1f0f418bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第一条（节选）　为了规范农村自建房屋质量管理，提高农村自建房屋质量，保障人民群众生命财产安全，根据有关法律、法规，结合我市实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_853157b2be41_1 : Rule :=
  ⟨"规范农村自建房屋质量管理", "提高农村自建房屋质量", ["保障人民群众生命财产安全"], (some "根据有关法律、法规"), (some "结合我市实际情况")⟩
theorem rule_853157b2be41_1 (e : Evidence) :
    review check_853157b2be41_1 e = .allSupported ↔ aligned check_853157b2be41_1 e :=
  allSupported_iff check_853157b2be41_1 e
example : tests check_853157b2be41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，保障地方立法质量，发挥地方立法的引领和推动作用，根据立法法、地方组织法、本省地方立法条例等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_88a1a68cbcbc_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["保障地方立法质量", "发挥地方立法的引领和推动作用"], (some "根据立法法、地方组织法、本省地方立法条例等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_88a1a68cbcbc_1 (e : Evidence) :
    review check_88a1a68cbcbc_1 e = .allSupported ↔ aligned check_88a1a68cbcbc_1 e :=
  allSupported_iff check_88a1a68cbcbc_1 e
example : tests check_88a1a68cbcbc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第一条（节选）　为了加强城市供水和节约用水管理，保障城市生活、生产和其他各项用水，促进城市供水事业高质量发展，节约和保护城市水资源，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f00cbfab531b_1 : Rule :=
  ⟨"加强城市供水和节约用水管理", "保障城市生活、生产和其他各项用水", ["促进城市供水事业高质量发展", "节约和保护城市水资源"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_f00cbfab531b_1 (e : Evidence) :
    review check_f00cbfab531b_1 e = .allSupported ↔ aligned check_f00cbfab531b_1 e :=
  allSupported_iff check_f00cbfab531b_1 e
example : tests check_f00cbfab531b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
原文节选
第一条（节选）　为了发展城市绿化事业，保护和改善生态环境，建设生态宜居城市，根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b9dbf899700_1 : Rule :=
  ⟨"发展城市绿化事业", "保护和改善生态环境", ["建设生态宜居城市"], (some "根据《中华人民共和国城乡规划法》、国务院《城市绿化条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6b9dbf899700_1 (e : Evidence) :
    review check_6b9dbf899700_1 e = .allSupported ↔ aligned check_6b9dbf899700_1 e :=
  allSupported_iff check_6b9dbf899700_1 e
example : tests check_6b9dbf899700_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第一条（节选）　为了防治大气污染，改善环境质量，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e7df511470a1_1 : Rule :=
  ⟨"防治大气污染", "改善环境质量", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e7df511470a1_1 (e : Evidence) :
    review check_e7df511470a1_1 e = .allSupported ↔ aligned check_e7df511470a1_1 e :=
  allSupported_iff check_e7df511470a1_1 e
example : tests check_e7df511470a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
原文节选
第一条（节选）　为了推动本市富硒农业发展，充分发挥硒资源优势，促进农民增收和乡村振兴，根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae9c86965c4f_1 : Rule :=
  ⟨"推动本市富硒农业发展", "充分发挥硒资源优势", ["促进农民增收和乡村振兴"], (some "根据《中华人民共和国农业法》、《中华人民共和国乡村振兴促进法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_ae9c86965c4f_1 (e : Evidence) :
    review check_ae9c86965c4f_1 e = .allSupported ↔ aligned check_ae9c86965c4f_1 e :=
  allSupported_iff check_ae9c86965c4f_1 e
example : tests check_ae9c86965c4f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第一条（节选）　为了规范智能网联汽车道路测试、示范应用和示范运营，保护自然人、法人、非法人组织的合法权益，保障道路交通安全，促进智能网联汽车产业高质量发展，根据有关法律、法规，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_682d85304e29_1 : Rule :=
  ⟨"规范智能网联汽车道路测试、示范应用和示范运营", "保护自然人、法人、非法人组织的合法权益", ["保障道路交通安全", "促进智能网联汽车产业高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_682d85304e29_1 (e : Evidence) :
    review check_682d85304e29_1 e = .allSupported ↔ aligned check_682d85304e29_1 e :=
  allSupported_iff check_682d85304e29_1 e
example : tests check_682d85304e29_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排放污染，保护和改善大气环境，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_206f65518703_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排放污染", "保护和改善大气环境", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等法律、法规"), (some "结合本市实际")⟩
theorem rule_206f65518703_1 (e : Evidence) :
    review check_206f65518703_1 e = .allSupported ↔ aligned check_206f65518703_1 e :=
  allSupported_iff check_206f65518703_1 e
example : tests check_206f65518703_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第一条（节选）　为了加强爱国卫生工作，改善城乡卫生环境，提高全民健康水平，促进经济发展和社会进步，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3ae52e018cc5_1 : Rule :=
  ⟨"加强爱国卫生工作", "改善城乡卫生环境", ["提高全民健康水平", "促进经济发展和社会进步"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_3ae52e018cc5_1 (e : Evidence) :
    review check_3ae52e018cc5_1 e = .allSupported ↔ aligned check_3ae52e018cc5_1 e :=
  allSupported_iff check_3ae52e018cc5_1 e
example : tests check_3ae52e018cc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理相关主体的合法权益，营造文明和谐的生活和工作环境，根据《中华人民共和国民法典》、《物业管理条例》和《山西省物业管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_464a96bedbd1_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理相关主体的合法权益", ["营造文明和谐的生活和工作环境"], (some "根据《中华人民共和国民法典》、《物业管理条例》和《山西省物业管理条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_464a96bedbd1_1 (e : Evidence) :
    review check_464a96bedbd1_1 e = .allSupported ↔ aligned check_464a96bedbd1_1 e :=
  allSupported_iff check_464a96bedbd1_1 e
example : tests check_464a96bedbd1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第一条（节选）　为了规范电动自行车管理，维护道路交通秩序，预防和减少道路交通事故、火灾事故，保障人民群众生命、财产安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6d4f4192b9b5_1 : Rule :=
  ⟨"规范电动自行车管理", "维护道路交通秩序", ["预防和减少道路交通事故、火灾事故", "保障人民群众生命、财产安全"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_6d4f4192b9b5_1 (e : Evidence) :
    review check_6d4f4192b9b5_1 e = .allSupported ↔ aligned check_6d4f4192b9b5_1 e :=
  allSupported_iff check_6d4f4192b9b5_1 e
example : tests check_6d4f4192b9b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯故障和安全事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、行政法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b0652b90ba5_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯故障和安全事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等有关法律、行政法规"), (some "结合本市实际")⟩
theorem rule_5b0652b90ba5_1 (e : Evidence) :
    review check_5b0652b90ba5_1 e = .allSupported ↔ aligned check_5b0652b90ba5_1 e :=
  allSupported_iff check_5b0652b90ba5_1 e
example : tests check_5b0652b90ba5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
原文节选
第一条（节选）　为了加强红色文化资源的保护和传承，发扬红色传统，传承红色基因，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c71f2b232db9_1 : Rule :=
  ⟨"加强红色文化资源的保护和传承", "发扬红色传统", ["传承红色基因"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c71f2b232db9_1 (e : Evidence) :
    review check_c71f2b232db9_1 e = .allSupported ↔ aligned check_c71f2b232db9_1 e :=
  allSupported_iff check_c71f2b232db9_1 e
example : tests check_c71f2b232db9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第一条（节选）　为了加强非物质文化遗产保护，传承和弘扬中华优秀传统文化，促进社会主义精神文明建设，根据《中华人民共和国非物质文化遗产法》、《山西省非物质文化遗产条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3fc70492ab2d_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "传承和弘扬中华优秀传统文化", ["促进社会主义精神文明建设"], (some "根据《中华人民共和国非物质文化遗产法》、《山西省非物质文化遗产条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3fc70492ab2d_1 (e : Evidence) :
    review check_3fc70492ab2d_1 e = .allSupported ↔ aligned check_3fc70492ab2d_1 e :=
  allSupported_iff check_3fc70492ab2d_1 e
example : tests check_3fc70492ab2d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
