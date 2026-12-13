import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第一条（节选）　为了加强开封古城保护，继承优秀历史文化遗产，促进高质量发展，根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fdace2a45291_1 : Rule :=
  ⟨"加强开封古城保护", "继承优秀历史文化遗产", ["促进高质量发展"], (some "根据《中华人民共和国文物保护法》、《中华人民共和国城乡规划法》和国务院《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_fdace2a45291_1 (e : Evidence) :
    review check_fdace2a45291_1 e = .allSupported ↔ aligned check_fdace2a45291_1 e :=
  allSupported_iff check_fdace2a45291_1 e
example : tests check_fdace2a45291_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第一条（节选）　为了提高停车供给，规范停车秩序，优化停车服务，改善交通环境，促进城市协调发展，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_222aa06450e5_1 : Rule :=
  ⟨"提高停车供给", "规范停车秩序", ["优化停车服务", "改善交通环境", "促进城市协调发展"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_222aa06450e5_1 (e : Evidence) :
    review check_222aa06450e5_1 e = .allSupported ↔ aligned check_222aa06450e5_1 e :=
  allSupported_iff check_222aa06450e5_1 e
example : tests check_222aa06450e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第一条（节选）　为了规范城市供水用水管理，保障城市供水用水安全，维护供水用水双方合法权益，根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d585e90fe0a9_1 : Rule :=
  ⟨"规范城市供水用水管理", "保障城市供水用水安全", ["维护供水用水双方合法权益"], (some "根据《中华人民共和国水法》、国务院《城市供水条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_d585e90fe0a9_1 (e : Evidence) :
    review check_d585e90fe0a9_1 e = .allSupported ↔ aligned check_d585e90fe0a9_1 e :=
  allSupported_iff check_d585e90fe0a9_1 e
example : tests check_d585e90fe0a9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美的城市工作和生活环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_9c5f62fb3172_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美的城市工作和生活环境", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_9c5f62fb3172_1 (e : Evidence) :
    review check_9c5f62fb3172_1 e = .allSupported ↔ aligned check_9c5f62fb3172_1 e :=
  allSupported_iff check_9c5f62fb3172_1 e
example : tests check_9c5f62fb3172_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第一条（节选）　为了促进城市绿化事业的发展，保护和改善城市生态环境，建设整洁、优美、文明的现代化宜居城市，根据国务院《城市绿化条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_025ff1eca78b_1 : Rule :=
  ⟨"促进城市绿化事业的发展", "保护和改善城市生态环境", ["建设整洁、优美、文明的现代化宜居城市"], (some "根据国务院《城市绿化条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_025ff1eca78b_1 (e : Evidence) :
    review check_025ff1eca78b_1 e = .allSupported ↔ aligned check_025ff1eca78b_1 e :=
  allSupported_iff check_025ff1eca78b_1 e
example : tests check_025ff1eca78b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第一条（节选）　为了保护城市饮用水水源，保障城市饮用水安全和公民身体健康，根据《中华人民共和国生态环境法典》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf13622f74fc_1 : Rule :=
  ⟨"保护城市饮用水水源", "保障城市饮用水安全和公民身体健康", [], (some "根据《中华人民共和国生态环境法典》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_bf13622f74fc_1 (e : Evidence) :
    review check_bf13622f74fc_1 e = .allSupported ↔ aligned check_bf13622f74fc_1 e :=
  allSupported_iff check_bf13622f74fc_1 e
example : tests check_bf13622f74fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第一条（节选）　为了积极应对人口老龄化，规范居家社区养老服务活动，完善养老服务体系，满足老年人养老服务需求，根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31f37b2dcf2a_1 : Rule :=
  ⟨"积极应对人口老龄化", "规范居家社区养老服务活动", ["完善养老服务体系", "满足老年人养老服务需求"], (some "根据《中华人民共和国老年人权益保障法》、《河南省养老服务条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_31f37b2dcf2a_1 (e : Evidence) :
    review check_31f37b2dcf2a_1 e = .allSupported ↔ aligned check_31f37b2dcf2a_1 e :=
  allSupported_iff check_31f37b2dcf2a_1 e
example : tests check_31f37b2dcf2a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第一条（节选）　为了防治扬尘污染，保护和改善大气环境，保障公众健康，建设生态文明，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》《河南省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c89daa6b24a1_1 : Rule :=
  ⟨"防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "建设生态文明", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》《河南省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_c89daa6b24a1_1 (e : Evidence) :
    review check_c89daa6b24a1_1 e = .allSupported ↔ aligned check_c89daa6b24a1_1 e :=
  allSupported_iff check_c89daa6b24a1_1 e
example : tests check_c89daa6b24a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第一条（节选）　为了加强河湖保护与管理，保障河湖防洪、排涝和供水功能，改善水生态与水环境，发挥河湖综合效益，推动高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8defeea56dd_1 : Rule :=
  ⟨"加强河湖保护与管理", "保障河湖防洪、排涝和供水功能", ["改善水生态与水环境", "发挥河湖综合效益", "推动高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_f8defeea56dd_1 (e : Evidence) :
    review check_f8defeea56dd_1 e = .allSupported ↔ aligned check_f8defeea56dd_1 e :=
  allSupported_iff check_f8defeea56dd_1 e
example : tests check_f8defeea56dd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第一条（节选）　为了推进海绵城市建设，修复城市水生态、涵养水资源，增强城市防涝能力，保护和改善城市生态环境，促进人与自然和谐发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_572b128e372c_1 : Rule :=
  ⟨"推进海绵城市建设", "修复城市水生态、涵养水资源", ["增强城市防涝能力", "保护和改善城市生态环境", "促进人与自然和谐发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_572b128e372c_1 (e : Evidence) :
    review check_572b128e372c_1 e = .allSupported ↔ aligned check_572b128e372c_1 e :=
  allSupported_iff check_572b128e372c_1 e
example : tests check_572b128e372c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
