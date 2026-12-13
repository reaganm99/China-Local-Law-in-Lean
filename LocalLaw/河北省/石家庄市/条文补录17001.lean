import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第四十七条（节选）　市、县（市、区）网信、公安、数据资源管理等部门应当按照保障安全与发展数字经济并重的原则，建立健全网络安全、数据安全保障体系，加强重要领域数据资源、重要网络、信息系统和硬件设备安全保障。
同一主体整组行为的履行义务
-/
def check_fc1a52ed38b8_47 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）网信、公安、数据资源管理等部门", "", "按照保障安全与发展数字经济并重的原则，建立健全网络安全、数据安全保障体系，加强重要领域数据资源、重要网络、信息系统和硬件设备安全保障", .duty⟩
theorem rule_fc1a52ed38b8_47 (e : Evidence) :
    review check_fc1a52ed38b8_47 e = outcome check_fc1a52ed38b8_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1a52ed38b8_47.context = .yes ∧ e.party check_fc1a52ed38b8_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1a52ed38b8_47.action = .yes ∧ qualification check_fc1a52ed38b8_47 e = .yes :=
  review_iff check_fc1a52ed38b8_47 e
example : tests check_fc1a52ed38b8_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第二十八条（节选）　作业单位应当制定和落实安全防护方案，并在作业过程中对作业影响区域进行动态监测，及时发现并消除安全隐患。
同一主体整组行为的履行义务
-/
def check_a4c2352d23d0_28 : Rule :=
  ⟨"本条适用范围与共同条件", "作业单位", "", "制定和落实安全防护方案，并在作业过程中对作业影响区域进行动态监测，及时发现并消除安全隐患", .duty⟩
theorem rule_a4c2352d23d0_28 (e : Evidence) :
    review check_a4c2352d23d0_28 e = outcome check_a4c2352d23d0_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_a4c2352d23d0_28.context = .yes ∧ e.party check_a4c2352d23d0_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a4c2352d23d0_28.action = .yes ∧ qualification check_a4c2352d23d0_28 e = .yes :=
  review_iff check_a4c2352d23d0_28 e
example : tests check_a4c2352d23d0_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
