import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第三十三条（节选）　自治州、县（市）人民政府应当完善重大网络舆情应急处置协调制度，建立健全依法办理、舆论引导、社会面管控同步工作机制，及时防范化解网络重大舆情。
同一主体整组行为的履行义务
-/
def check_f6c8d4063a37_33 : Rule :=
  ⟨"本条适用范围与共同条件", "自治州、县（市）人民政府", "", "完善重大网络舆情应急处置协调制度，建立健全依法办理、舆论引导、社会面管控同步工作机制，及时防范化解网络重大舆情", .duty⟩
theorem rule_f6c8d4063a37_33 (e : Evidence) :
    review check_f6c8d4063a37_33 e = outcome check_f6c8d4063a37_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6c8d4063a37_33.context = .yes ∧ e.party check_f6c8d4063a37_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6c8d4063a37_33.action = .yes ∧ qualification check_f6c8d4063a37_33 e = .yes :=
  review_iff check_f6c8d4063a37_33 e
example : tests check_f6c8d4063a37_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332ef1a850f72
原文节选
第十一条（节选）　草原承包经营者或者草原使用者、村集体经济组织应当履行草原鼠虫害和毒害草防控义务，根据草原鼠虫害和毒害草情况开展防控活动。
同一主体整组行为的履行义务
-/
def check_d4116681597b_11 : Rule :=
  ⟨"本条适用范围与共同条件", "草原承包经营者或者草原使用者、村集体经济组织", "", "履行草原鼠虫害和毒害草防控义务，根据草原鼠虫害和毒害草情况开展防控活动", .duty⟩
theorem rule_d4116681597b_11 (e : Evidence) :
    review check_d4116681597b_11 e = outcome check_d4116681597b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4116681597b_11.context = .yes ∧ e.party check_d4116681597b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4116681597b_11.action = .yes ∧ qualification check_d4116681597b_11 e = .yes :=
  review_iff check_d4116681597b_11 e
example : tests check_d4116681597b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
