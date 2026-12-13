import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十九条（节选）　限时段道路停车泊位应当在现场公示停放时段、停放车型等内容。
适用语境与履行义务
-/
def check_709e18a77cb9_29 : Rule :=
  ⟨"限时段道路停车泊位", "限时段道路停车泊位", "", "在现场公示停放时段、停放车型等内容", .duty⟩
theorem rule_709e18a77cb9_29 (e : Evidence) :
    review check_709e18a77cb9_29 e = outcome check_709e18a77cb9_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_709e18a77cb9_29.context = .yes ∧ e.party check_709e18a77cb9_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709e18a77cb9_29.action = .yes ∧ qualification check_709e18a77cb9_29 e = .yes :=
  review_iff check_709e18a77cb9_29 e
example : tests check_709e18a77cb9_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十五条（节选）　实行市场调节价管理的停车场，经营者应当按照公平合法、诚实信用的原则，自主确定停车服务收费标准。
适用语境与履行义务
-/
def check_709e18a77cb9_35 : Rule :=
  ⟨"实行市场调节价管理的停车场", "经营者", "", "按照公平合法、诚实信用的原则，自主确定停车服务收费标准", .duty⟩
theorem rule_709e18a77cb9_35 (e : Evidence) :
    review check_709e18a77cb9_35 e = outcome check_709e18a77cb9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_709e18a77cb9_35.context = .yes ∧ e.party check_709e18a77cb9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709e18a77cb9_35.action = .yes ∧ qualification check_709e18a77cb9_35 e = .yes :=
  review_iff check_709e18a77cb9_35 e
example : tests check_709e18a77cb9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第四十一条（节选）　举办大型活动时，承办者应当协调周边的停车场提供停车服务，公告或者在票证上标明活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点。
适用语境与履行义务
-/
def check_709e18a77cb9_41 : Rule :=
  ⟨"举办大型活动时", "承办者", "", "协调周边的停车场提供停车服务，公告或者在票证上标明活动周边的公共交通线路、行车路线和停车场的位置，并提示活动参加者选择公共交通前往活动地点", .duty⟩
theorem rule_709e18a77cb9_41 (e : Evidence) :
    review check_709e18a77cb9_41 e = outcome check_709e18a77cb9_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_709e18a77cb9_41.context = .yes ∧ e.party check_709e18a77cb9_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709e18a77cb9_41.action = .yes ∧ qualification check_709e18a77cb9_41 e = .yes :=
  review_iff check_709e18a77cb9_41 e
example : tests check_709e18a77cb9_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第五十二条（节选）　经营者应当对所提交材料的真实性、合法性负责。
适用语境与履行义务
-/
def check_709e18a77cb9_52 : Rule :=
  ⟨"经营者", "经营者", "", "对所提交材料的真实性、合法性负责", .duty⟩
theorem rule_709e18a77cb9_52 (e : Evidence) :
    review check_709e18a77cb9_52 e = outcome check_709e18a77cb9_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_709e18a77cb9_52.context = .yes ∧ e.party check_709e18a77cb9_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_709e18a77cb9_52.action = .yes ∧ qualification check_709e18a77cb9_52 e = .yes :=
  review_iff check_709e18a77cb9_52 e
example : tests check_709e18a77cb9_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五条（节选）　经依法批准的城乡规划，是城乡建设和规划管理的依据，任何单位和个人都应当遵守。
适用语境与履行义务
-/
def check_01de1bcc0d36_5 : Rule :=
  ⟨"经依法批准的城乡规划，是城乡建设和规划管理的依据", "任何单位和个人都", "", "遵守", .duty⟩
theorem rule_01de1bcc0d36_5 (e : Evidence) :
    review check_01de1bcc0d36_5 e = outcome check_01de1bcc0d36_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_01de1bcc0d36_5.context = .yes ∧ e.party check_01de1bcc0d36_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01de1bcc0d36_5.action = .yes ∧ qualification check_01de1bcc0d36_5 e = .yes :=
  review_iff check_01de1bcc0d36_5 e
example : tests check_01de1bcc0d36_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
