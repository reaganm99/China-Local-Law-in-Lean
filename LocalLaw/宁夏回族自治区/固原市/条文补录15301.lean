import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十四条（节选）　承担工程的勘察、设计、施工、监理单位应当具有国家规定的相应文物保护工程资质。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f3af937d1a9_14 : Rule :=
  ⟨"承担工程的勘察、设计、施工、监理单位", "承担工程的勘察、设计、施工、监理单位", "", "具有国家规定的相应文物保护工程资质", .duty⟩
theorem rule_0f3af937d1a9_14 (e : Evidence) :
    review check_0f3af937d1a9_14 e = outcome check_0f3af937d1a9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f3af937d1a9_14.context = .yes ∧ e.party check_0f3af937d1a9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f3af937d1a9_14.action = .yes ∧ qualification check_0f3af937d1a9_14 e = .yes :=
  review_iff check_0f3af937d1a9_14 e
example : tests check_0f3af937d1a9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《固原市北朝隋唐墓地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167975f005e1ddb
原文节选
第四条（节选）　固原北朝隋唐墓地保护工作，应当贯彻保护为主、抢救第一、合理利用、加强管理的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0562b9d3673a_4 : Rule :=
  ⟨"固原北朝隋唐墓地保护工作，", "本分句依上下文确定的适用主体", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针", .duty⟩
theorem rule_0562b9d3673a_4 (e : Evidence) :
    review check_0562b9d3673a_4 e = outcome check_0562b9d3673a_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_0562b9d3673a_4.context = .yes ∧ e.party check_0562b9d3673a_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0562b9d3673a_4.action = .yes ∧ qualification check_0562b9d3673a_4 e = .yes :=
  review_iff check_0562b9d3673a_4 e
example : tests check_0562b9d3673a_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《固原市须弥山石窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c972e6fb6
原文节选
第三条（节选）　须弥山石窟的保护和管理，应当坚持保护为主、抢救第一、合理利用、加强管理的方针，保护须弥山石窟历史风貌和自然环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_03a2da79ab3e_3 : Rule :=
  ⟨"须弥山石窟的保护和管理，", "本分句依上下文确定的适用主体", "", "坚持保护为主、抢救第一、合理利用、加强管理的方针，保护须弥山石窟历史风貌和自然环境", .duty⟩
theorem rule_03a2da79ab3e_3 (e : Evidence) :
    review check_03a2da79ab3e_3 e = outcome check_03a2da79ab3e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_03a2da79ab3e_3.context = .yes ∧ e.party check_03a2da79ab3e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03a2da79ab3e_3.action = .yes ∧ qualification check_03a2da79ab3e_3 e = .yes :=
  review_iff check_03a2da79ab3e_3 e
example : tests check_03a2da79ab3e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
