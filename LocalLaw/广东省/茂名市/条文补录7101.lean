import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第一条（节选）　为规范地方立法活动，完善立法程序，提高立法质量，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ef6133525b40_1 : Rule :=
  ⟨"规范地方立法活动", "完善立法程序", ["提高立法质量"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》"), (some "结合本市实际")⟩
theorem rule_ef6133525b40_1 (e : Evidence) :
    review check_ef6133525b40_1 e = .allSupported ↔ aligned check_ef6133525b40_1 e :=
  allSupported_iff check_ef6133525b40_1 e
example : tests check_ef6133525b40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第一条（节选）　为了加强化橘红道地性保护，推动化橘红产业高质量发展，传承与弘扬化橘红文化，促进乡村振兴，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b07f33457eb2_1 : Rule :=
  ⟨"加强化橘红道地性保护", "推动化橘红产业高质量发展", ["传承与弘扬化橘红文化", "促进乡村振兴"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_b07f33457eb2_1 (e : Evidence) :
    review check_b07f33457eb2_1 e = .allSupported ↔ aligned check_b07f33457eb2_1 e :=
  allSupported_iff check_b07f33457eb2_1 e
example : tests check_b07f33457eb2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市古荔枝树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8
原文节选
第一条（节选）　为了加强古荔枝树的保护管理工作，传承茂名荔枝历史文化，促进生态文明和经济社会协调发展，根据《中华人民共和国森林法》《古树名木保护条例》《城市绿化条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d84363101a41_1 : Rule :=
  ⟨"加强古荔枝树的保护管理工作", "传承茂名荔枝历史文化", ["促进生态文明和经济社会协调发展"], (some "根据《中华人民共和国森林法》《古树名木保护条例》《城市绿化条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_d84363101a41_1 (e : Evidence) :
    review check_d84363101a41_1 e = .allSupported ↔ aligned check_d84363101a41_1 e :=
  allSupported_iff check_d84363101a41_1 e
example : tests check_d84363101a41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明、和谐的城市环境，提高居民生活质量，根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7b314c82ae9d_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明、和谐的城市环境", ["提高居民生活质量"], (some "根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_7b314c82ae9d_1 (e : Evidence) :
    review check_7b314c82ae9d_1 e = .allSupported ↔ aligned check_7b314c82ae9d_1 e :=
  allSupported_iff check_7b314c82ae9d_1 e
example : tests check_7b314c82ae9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市新业态经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
原文节选
第一条（节选）　为了预防和减少新业态经营场所火灾危害，保护人民群众的人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《中华人民共和国安全生产法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_070dc95d1ae0_1 : Rule :=
  ⟨"预防和减少新业态经营场所火灾危害", "保护人民群众的人身、财产安全", ["维护公共安全"], (some "根据《中华人民共和国消防法》、《中华人民共和国安全生产法》等法律法规"), (some "结合本市实际")⟩
theorem rule_070dc95d1ae0_1 (e : Evidence) :
    review check_070dc95d1ae0_1 e = .allSupported ↔ aligned check_070dc95d1ae0_1 e :=
  allSupported_iff check_070dc95d1ae0_1 e
example : tests check_070dc95d1ae0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第一条（节选）　为了加强村庄规划建设管理，改善农村人居环境，建设美丽乡村，促进乡村振兴，根据《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》、《广东省城乡规划条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_666a5303770d_1 : Rule :=
  ⟨"加强村庄规划建设管理", "改善农村人居环境", ["建设美丽乡村", "促进乡村振兴"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国城乡规划法》、《广东省城乡规划条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_666a5303770d_1 (e : Evidence) :
    review check_666a5303770d_1 e = .allSupported ↔ aligned check_666a5303770d_1 e :=
  allSupported_iff check_666a5303770d_1 e
example : tests check_666a5303770d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第一条（节选）　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源，根据《中华人民共和国森林法》《中华人民共和国突发事件应对法》《森林草原防灭火条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b644322a57e_1 : Rule :=
  ⟨"有效预防和扑救森林火灾", "保障人民生命财产安全", ["保护森林资源"], (some "根据《中华人民共和国森林法》《中华人民共和国突发事件应对法》《森林草原防灭火条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_5b644322a57e_1 (e : Evidence) :
    review check_5b644322a57e_1 e = .allSupported ↔ aligned check_5b644322a57e_1 e :=
  allSupported_iff check_5b644322a57e_1 e
example : tests check_5b644322a57e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第一条（节选）　为了加强本市生活垃圾分类管理，保护环境，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c7d9b1925f80_1 : Rule :=
  ⟨"加强本市生活垃圾分类管理", "保护环境", ["促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》《城市市容和环境卫生管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c7d9b1925f80_1 (e : Evidence) :
    review check_c7d9b1925f80_1 e = .allSupported ↔ aligned check_c7d9b1925f80_1 e :=
  allSupported_iff check_c7d9b1925f80_1 e
example : tests check_c7d9b1925f80_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第一条（节选）　为了防治畜禽养殖污染，推进畜禽养殖废弃物的综合利用和无害化处理，保护和改善环境，保障公众身体健康，促进畜禽养殖业转型升级和持续健康发展，根据《中华人民共和国生态环境法典》《畜禽规模养殖污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4f70fd66c3ac_1 : Rule :=
  ⟨"防治畜禽养殖污染", "推进畜禽养殖废弃物的综合利用和无害化处理", ["保护和改善环境", "保障公众身体健康", "促进畜禽养殖业转型升级和持续健康发展"], (some "根据《中华人民共和国生态环境法典》《畜禽规模养殖污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_4f70fd66c3ac_1 (e : Evidence) :
    review check_4f70fd66c3ac_1 e = .allSupported ↔ aligned check_4f70fd66c3ac_1 e :=
  allSupported_iff check_4f70fd66c3ac_1 e
example : tests check_4f70fd66c3ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第一条（节选）　为了保护高州水库水质，防治水污染，保障饮用水安全，根据《中华人民共和国生态环境法典》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a7ad57ee3bcb_1 : Rule :=
  ⟨"保护高州水库水质", "防治水污染", ["保障饮用水安全"], (some "根据《中华人民共和国生态环境法典》等法律法规"), (some "结合本市实际")⟩
theorem rule_a7ad57ee3bcb_1 (e : Evidence) :
    review check_a7ad57ee3bcb_1 e = .allSupported ↔ aligned check_a7ad57ee3bcb_1 e :=
  allSupported_iff check_a7ad57ee3bcb_1 e
example : tests check_a7ad57ee3bcb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
