import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第四十三条（节选）　县（市、区）人民政府应当以社区卫生服务机构为平台，整合各类医疗卫生和社会资源，为老年人提供基本医疗和护理服务，有条件的可以设置安宁疗护床位。
分句前提与独立义务核查
-/
def check_b2f8fe3a0bd9_43 : Rule :=
  ⟨"本条适用范围与共同条件", "县（市、区）人民政府", "", "以社区卫生服务机构为平台", .duty⟩
theorem rule_b2f8fe3a0bd9_43 (e : Evidence) :
    review check_b2f8fe3a0bd9_43 e = outcome check_b2f8fe3a0bd9_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_b2f8fe3a0bd9_43.context = .yes ∧ e.party check_b2f8fe3a0bd9_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b2f8fe3a0bd9_43.action = .yes ∧ qualification check_b2f8fe3a0bd9_43 e = .yes :=
  review_iff check_b2f8fe3a0bd9_43 e
example : tests check_b2f8fe3a0bd9_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第五十四条（节选）　其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
分句前提与独立义务核查
-/
def check_3cc0e546483a_54 : Rule :=
  ⟨"其中，未获得市人民代表大会通过的地方性法规案，", "本分句依上下文确定的适用主体", "", "提请市人民代表大会审议决定", .duty⟩
theorem rule_3cc0e546483a_54 (e : Evidence) :
    review check_3cc0e546483a_54 e = outcome check_3cc0e546483a_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cc0e546483a_54.context = .yes ∧ e.party check_3cc0e546483a_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cc0e546483a_54.action = .yes ∧ qualification check_3cc0e546483a_54 e = .yes :=
  review_iff check_3cc0e546483a_54 e
example : tests check_3cc0e546483a_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
