import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第一条（节选）　为了加强古树名木保护管理，传承历史文化，促进生态文明建设，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a498fa4a2b5b_1 : Rule :=
  ⟨"加强古树名木保护管理", "传承历史文化", ["促进生态文明建设"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_a498fa4a2b5b_1 (e : Evidence) :
    review check_a498fa4a2b5b_1 e = .allSupported ↔ aligned check_a498fa4a2b5b_1 e :=
  allSupported_iff check_a498fa4a2b5b_1 e
example : tests check_a498fa4a2b5b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥地方立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b295c1678ae_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥地方立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等法律法规"), (some "结合本市实际")⟩
theorem rule_3b295c1678ae_1 (e : Evidence) :
    review check_3b295c1678ae_1 e = .allSupported ↔ aligned check_3b295c1678ae_1 e :=
  allSupported_iff check_3b295c1678ae_1 e
example : tests check_3b295c1678ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第一条（节选）　为有效防治扬尘污染，改善大气环境质量，保障公众身体健康，根据《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73e2ce57868f_1 : Rule :=
  ⟨"有效防治扬尘污染", "改善大气环境质量", ["保障公众身体健康"], (some "根据《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_73e2ce57868f_1 (e : Evidence) :
    review check_73e2ce57868f_1 e = .allSupported ↔ aligned check_73e2ce57868f_1 e :=
  allSupported_iff check_73e2ce57868f_1 e
example : tests check_73e2ce57868f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第一条（节选）　为提升机动车停车服务质量，优化停车供给结构，规范停车秩序，更好满足公众停车需求，提高治理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_32af51031136_1 : Rule :=
  ⟨"提升机动车停车服务质量", "优化停车供给结构", ["规范停车秩序", "更好满足公众停车需求", "提高治理水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_32af51031136_1 (e : Evidence) :
    review check_32af51031136_1 e = .allSupported ↔ aligned check_32af51031136_1 e :=
  allSupported_iff check_32af51031136_1 e
example : tests check_32af51031136_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第一条（节选）　为了规范海绵城市建设管理，保护和改善城市生态环境，修复水生态、涵养水资源，增强城市防涝能力，促进人与自然和谐共生，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_472b7fc01d59_1 : Rule :=
  ⟨"规范海绵城市建设管理", "保护和改善城市生态环境", ["修复水生态、涵养水资源", "增强城市防涝能力", "促进人与自然和谐共生"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_472b7fc01d59_1 (e : Evidence) :
    review check_472b7fc01d59_1 e = .allSupported ↔ aligned check_472b7fc01d59_1 e :=
  allSupported_iff check_472b7fc01d59_1 e
example : tests check_472b7fc01d59_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第一条（节选）　为了规范物业管理活动，提升物业服务水平，维护业主和物业服务人的合法权益，改善人民群众生活和居住环境，促进和谐社区建设，根据《中华人民共和国民法典》和国务院《物业管理条例》等相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a9ee6ca36ba4_1 : Rule :=
  ⟨"规范物业管理活动", "提升物业服务水平", ["维护业主和物业服务人的合法权益", "改善人民群众生活和居住环境", "促进和谐社区建设"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》等相关法律法规"), (some "结合本市实际")⟩
theorem rule_a9ee6ca36ba4_1 (e : Evidence) :
    review check_a9ee6ca36ba4_1 e = .allSupported ↔ aligned check_a9ee6ca36ba4_1 e :=
  allSupported_iff check_a9ee6ca36ba4_1 e
example : tests check_a9ee6ca36ba4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文节选
第一条（节选）　为了加强饮用水水源地保护，保障饮水安全，维护公众健康，根据《中华人民共和国水污染防治法》《中华人民共和国水法》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_a55d12502045_1 : Rule :=
  ⟨"加强饮用水水源地保护", "保障饮水安全", ["维护公众健康"], (some "根据《中华人民共和国水污染防治法》《中华人民共和国水法》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_a55d12502045_1 (e : Evidence) :
    review check_a55d12502045_1 e = .allSupported ↔ aligned check_a55d12502045_1 e :=
  allSupported_iff check_a55d12502045_1 e
example : tests check_a55d12502045_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
