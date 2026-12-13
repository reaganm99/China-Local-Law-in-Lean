import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十三条（节选）　建设单位或者个人进行城乡建设活动，应当依照《中华人民共和国城乡规划法》《四川省城乡规划条例》依法向规划许可机关申请办理规划许可手续，
首项明确行为的履行义务
-/
def check_adfa622165bf_23 : Rule :=
  ⟨"建设单位或者个人进行城乡建设活动，", "本分句依上下文确定的适用主体", "", "依照《中华人民共和国城乡规划法》《四川省城乡规划条例》依法向规划许可机关申请办理规划许可手续", .duty⟩
theorem rule_adfa622165bf_23 (e : Evidence) :
    review check_adfa622165bf_23 e = outcome check_adfa622165bf_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_adfa622165bf_23.context = .yes ∧ e.party check_adfa622165bf_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_adfa622165bf_23.action = .yes ∧ qualification check_adfa622165bf_23 e = .yes :=
  review_iff check_adfa622165bf_23 e
example : tests check_adfa622165bf_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五十四条（节选）　市容环境卫生行政主管部门在开展执法活动时，有权进入现场进行检查和勘验，
首项明确行为的行使权利
-/
def check_97d3876da6a5_54 : Rule :=
  ⟨"市容环境卫生行政主管部门在开展执法活动时，", "本分句依上下文确定的适用主体", "", "进入现场进行检查和勘验", .right⟩
theorem rule_97d3876da6a5_54 (e : Evidence) :
    review check_97d3876da6a5_54 e = outcome check_97d3876da6a5_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_97d3876da6a5_54.context = .yes ∧ e.party check_97d3876da6a5_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97d3876da6a5_54.action = .yes ∧ qualification check_97d3876da6a5_54 e = .yes :=
  review_iff check_97d3876da6a5_54 e
example : tests check_97d3876da6a5_54 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
