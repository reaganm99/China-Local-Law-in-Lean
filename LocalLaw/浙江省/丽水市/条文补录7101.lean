import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第一条（节选）　为了实施人才科技强市战略，促进人才科技融合发展，加快区域人才集聚和科技创新体系建设，推动经济社会高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c473d4a755b9_1 : Rule :=
  ⟨"实施人才科技强市战略", "促进人才科技融合发展", ["加快区域人才集聚和科技创新体系建设", "推动经济社会高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c473d4a755b9_1 (e : Evidence) :
    review check_c473d4a755b9_1 e = .allSupported ↔ aligned check_c473d4a755b9_1 e :=
  allSupported_iff check_c473d4a755b9_1 e
example : tests check_c473d4a755b9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，全面推进法治丽水建设，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e412f7978218_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用", "全面推进法治丽水建设"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_e412f7978218_1 (e : Evidence) :
    review check_e412f7978218_1 e = .allSupported ↔ aligned check_e412f7978218_1 e :=
  allSupported_iff check_e412f7978218_1 e
example : tests check_e412f7978218_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，建设整洁、优美、文明的城市环境，提升城市品位和生活品质，根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a584eab4605a_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "建设整洁、优美、文明的城市环境", ["提升城市品位和生活品质"], (some "根据国务院《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a584eab4605a_1 (e : Evidence) :
    review check_a584eab4605a_1 e = .allSupported ↔ aligned check_a584eab4605a_1 e :=
  allSupported_iff check_a584eab4605a_1 e
example : tests check_a584eab4605a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第一条（节选）　为加强大窑龙泉窑遗址保护，传承优秀历史文化遗产，促进合理利用，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《浙江省文物保护管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_81adc6cd3826_1 : Rule :=
  ⟨"加强大窑龙泉窑遗址保护", "传承优秀历史文化遗产", ["促进合理利用"], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《浙江省文物保护管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_81adc6cd3826_1 (e : Evidence) :
    review check_81adc6cd3826_1 e = .allSupported ↔ aligned check_81adc6cd3826_1 e :=
  allSupported_iff check_81adc6cd3826_1 e
example : tests check_81adc6cd3826_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第一条（节选）　为了弘扬中华民族尊老、爱老、孝老、助老的传统美德，规范居家养老服务工作，促进居家养老服务行业健康发展，满足居家老年人的养老服务需求，根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_30d928cca349_1 : Rule :=
  ⟨"弘扬中华民族尊老、爱老、孝老、助老的传统美德", "规范居家养老服务工作", ["促进居家养老服务行业健康发展", "满足居家老年人的养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》《浙江省社会养老服务促进条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_30d928cca349_1 (e : Evidence) :
    review check_30d928cca349_1 e = .allSupported ↔ aligned check_30d928cca349_1 e :=
  allSupported_iff check_30d928cca349_1 e
example : tests check_30d928cca349_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215bc218056a0
原文节选
第一条（节选）　为了防治扬尘污染，改善大气环境质量，保障公众健康和生态环境权益，推进生态文明建设，根据《中华人民共和国生态环境法典》《浙江省大气污染防治条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_dcc52cd1a220_1 : Rule :=
  ⟨"防治扬尘污染", "改善大气环境质量", ["保障公众健康和生态环境权益", "推进生态文明建设"], (some "根据《中华人民共和国生态环境法典》《浙江省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_dcc52cd1a220_1 (e : Evidence) :
    review check_dcc52cd1a220_1 e = .allSupported ↔ aligned check_dcc52cd1a220_1 e :=
  allSupported_iff check_dcc52cd1a220_1 e
example : tests check_dcc52cd1a220_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，保障物业的安全和合理使用，营造良好的人居环境，根据《中华人民共和国民法典》、国务院《物业管理条例》和《浙江省物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_515ba591fc22_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["保障物业的安全和合理使用", "营造良好的人居环境"], (some "根据《中华人民共和国民法典》、国务院《物业管理条例》和《浙江省物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_515ba591fc22_1 (e : Evidence) :
    review check_515ba591fc22_1 e = .allSupported ↔ aligned check_515ba591fc22_1 e :=
  allSupported_iff check_515ba591fc22_1 e
example : tests check_515ba591fc22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第一条（节选）　为了加强电梯安全管理，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《浙江省特种设备安全管理条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_3a127ea42977_1 : Rule :=
  ⟨"加强电梯安全管理", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》《浙江省特种设备安全管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_3a127ea42977_1 (e : Evidence) :
    review check_3a127ea42977_1 e = .allSupported ↔ aligned check_3a127ea42977_1 e :=
  allSupported_iff check_3a127ea42977_1 e
example : tests check_3a127ea42977_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全和公众健康，根据《中华人民共和国生态环境法典》《中华人民共和国水法》《浙江省饮用水水源保护条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e73df4ca2105_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全和公众健康", [], (some "根据《中华人民共和国生态环境法典》《中华人民共和国水法》《浙江省饮用水水源保护条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_e73df4ca2105_1 (e : Evidence) :
    review check_e73df4ca2105_1 e = .allSupported ↔ aligned check_e73df4ca2105_1 e :=
  allSupported_iff check_e73df4ca2105_1 e
example : tests check_e73df4ca2105_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
