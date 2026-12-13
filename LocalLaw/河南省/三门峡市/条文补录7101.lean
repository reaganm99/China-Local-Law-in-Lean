import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第一条（节选）　为了加强对仰韶文化遗址的保护，弘扬中华优秀传统文化，根据《中华人民共和国文物保护法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_249386732b22_1 : Rule :=
  ⟨"加强对仰韶文化遗址的保护", "弘扬中华优秀传统文化", [], (some "根据《中华人民共和国文物保护法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_249386732b22_1 (e : Evidence) :
    review check_249386732b22_1 e = .allSupported ↔ aligned check_249386732b22_1 e :=
  allSupported_iff check_249386732b22_1 e
example : tests check_249386732b22_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第一条（节选）　为了加强传统村落保护，维护传统村落风貌，传承优秀传统文化，促进乡村振兴，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f9f1e2a64f0d_1 : Rule :=
  ⟨"加强传统村落保护", "维护传统村落风貌", ["传承优秀传统文化", "促进乡村振兴"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f9f1e2a64f0d_1 (e : Evidence) :
    review check_f9f1e2a64f0d_1 e = .allSupported ↔ aligned check_f9f1e2a64f0d_1 e :=
  allSupported_iff check_f9f1e2a64f0d_1 e
example : tests check_f9f1e2a64f0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第一条（节选）　为了加强对古树名木的保护，推进生态文明建设，传承中华优秀传统文化，根据《中华人民共和国森林法》、国务院《古树名木保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14725648f1b8_1 : Rule :=
  ⟨"加强对古树名木的保护", "推进生态文明建设", ["传承中华优秀传统文化"], (some "根据《中华人民共和国森林法》、国务院《古树名木保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_14725648f1b8_1 (e : Evidence) :
    review check_14725648f1b8_1 e = .allSupported ↔ aligned check_14725648f1b8_1 e :=
  allSupported_iff check_14725648f1b8_1 e
example : tests check_14725648f1b8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第一条（节选）　为了加强城市环境卫生管理，创造清洁、优美的城市环境，根据国务院《城市市容和环境卫生管理条例》及有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_82213b7c4ea9_1 : Rule :=
  ⟨"加强城市环境卫生管理", "创造清洁、优美的城市环境", [], (some "根据国务院《城市市容和环境卫生管理条例》及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_82213b7c4ea9_1 (e : Evidence) :
    review check_82213b7c4ea9_1 e = .allSupported ↔ aligned check_82213b7c4ea9_1 e :=
  allSupported_iff check_82213b7c4ea9_1 e
example : tests check_82213b7c4ea9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，全面推进美丽三门峡建设，加快推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等相关法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6706978b09b5_1 : Rule :=
  ⟨"保护和改善大气环境", "防治大气污染", ["保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "全面推进美丽三门峡建设", "加快推进人与自然和谐共生的现代化"], (some "根据《中华人民共和国生态环境法典》、《河南省大气污染防治条例》等相关法律、法规规定"), (some "结合本市实际")⟩
theorem rule_6706978b09b5_1 (e : Evidence) :
    review check_6706978b09b5_1 e = .allSupported ↔ aligned check_6706978b09b5_1 e :=
  allSupported_iff check_6706978b09b5_1 e
example : tests check_6706978b09b5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第一条（节选）　为了满足老年人居家社区养老服务需求，促进和规范居家社区养老服务健康发展，根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5af196fa6a08_1 : Rule :=
  ⟨"满足老年人居家社区养老服务需求", "促进和规范居家社区养老服务健康发展", [], (some "根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5af196fa6a08_1 (e : Evidence) :
    review check_5af196fa6a08_1 e = .allSupported ↔ aligned check_5af196fa6a08_1 e :=
  allSupported_iff check_5af196fa6a08_1 e
example : tests check_5af196fa6a08_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第一条（节选）　为了加强山体的保护，改善生态环境，促进本市黄河流域生态保护和高质量发展，根据有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_1f33dbecf7bf_1 : Rule :=
  ⟨"加强山体的保护", "改善生态环境", ["促进本市黄河流域生态保护和高质量发展"], (some "根据有关法律、法规"), (some "结合实际")⟩
theorem rule_1f33dbecf7bf_1 (e : Evidence) :
    review check_1f33dbecf7bf_1 e = .allSupported ↔ aligned check_1f33dbecf7bf_1 e :=
  allSupported_iff check_1f33dbecf7bf_1 e
example : tests check_1f33dbecf7bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第一条（节选）　为了加强电梯安全管理，预防电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_15acfa3d6f96_1 : Rule :=
  ⟨"加强电梯安全管理", "预防电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_15acfa3d6f96_1 (e : Evidence) :
    review check_15acfa3d6f96_1 e = .allSupported ↔ aligned check_15acfa3d6f96_1 e :=
  allSupported_iff check_15acfa3d6f96_1 e
example : tests check_15acfa3d6f96_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第一条（节选）　为了加强河南小秦岭国家级自然保护区（以下简称小秦岭保护区）的建设和管理，保护其自然资源和自然环境，根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等有关法律、法规，结合小秦岭保护区实际，制定本条例。
并列立法目的与制定依据
-/
def check_c3e40b26f7a9_1 : Rule :=
  ⟨"加强河南小秦岭国家级自然保护区（以下简称小秦岭保护区）的建设和管理", "保护其自然资源和自然环境", [], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国森林法》、《中华人民共和国自然保护区条例》等有关法律、法规"), (some "结合小秦岭保护区实际")⟩
theorem rule_c3e40b26f7a9_1 (e : Evidence) :
    review check_c3e40b26f7a9_1 e = .allSupported ↔ aligned check_c3e40b26f7a9_1 e :=
  allSupported_iff check_c3e40b26f7a9_1 e
example : tests check_c3e40b26f7a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
