import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第二十九条（节选）　城乡规划确定的铁路、公路、道路、输配电设施及输电线路走廊、防汛通道、消防通道、通信设施、广播电视设施、管道设施、绿地、河道、水库、基本农田保护区、水源保护区、湿地保护区、生态自然保护区、文物保护区、垃圾填埋场及焚烧厂、给水厂、污水处理厂和公共服务设施的用地以及其他需要依法保护的用地，禁止擅自改变用途。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e7117aa80d4e_29 : Rule :=
  ⟨"城乡规划确定的铁路、公路、道路、输配电设施及输电线路走廊、防汛通道、消防通道、通信设施、广播电视设施、管道设施、绿地、河道、水库、基本农田保护区、水源保护区、湿地保护区、生态自然保护区、文物保护区、垃圾填埋场及焚烧厂、给水厂、污水处理厂和公共服务设施的用地以及其他需要依法保护的用地，", "本分句依上下文确定的适用主体", "", "擅自改变用途", .ban⟩
theorem rule_e7117aa80d4e_29 (e : Evidence) :
    review check_e7117aa80d4e_29 e = outcome check_e7117aa80d4e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7117aa80d4e_29.context = .yes ∧ e.party check_e7117aa80d4e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7117aa80d4e_29.action = .yes ∧ qualification check_e7117aa80d4e_29 e = .yes :=
  review_iff check_e7117aa80d4e_29 e
example : tests check_e7117aa80d4e_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第十八条（节选）　集会、游行、示威的负责人应当保证按照主管机关许可的事项和平地进行，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4ea976024e74_18 : Rule :=
  ⟨"本条适用范围与共同条件", "集会、游行、示威的负责人", "", "保证按照主管机关许可的事项和平地进行", .duty⟩
theorem rule_4ea976024e74_18 (e : Evidence) :
    review check_4ea976024e74_18 e = outcome check_4ea976024e74_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea976024e74_18.context = .yes ∧ e.party check_4ea976024e74_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea976024e74_18.action = .yes ∧ qualification check_4ea976024e74_18 e = .yes :=
  review_iff check_4ea976024e74_18 e
example : tests check_4ea976024e74_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第九条（节选）　任何单位和个人有义务维护市容环境卫生，不得妨碍、阻挠市容环境卫生工作人员履行职责，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bd5b83cfad63_9 : Rule :=
  ⟨"任何单位和个人有义务维护市容环境卫生，", "本分句依上下文确定的适用主体", "", "妨碍、阻挠市容环境卫生工作人员履行职责", .ban⟩
theorem rule_bd5b83cfad63_9 (e : Evidence) :
    review check_bd5b83cfad63_9 e = outcome check_bd5b83cfad63_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd5b83cfad63_9.context = .yes ∧ e.party check_bd5b83cfad63_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd5b83cfad63_9.action = .yes ∧ qualification check_bd5b83cfad63_9 e = .yes :=
  review_iff check_bd5b83cfad63_9 e
example : tests check_bd5b83cfad63_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第十六条（节选）　住宅小区内现有停车设施不能满足停车需要的，在不影响消防安全和道路通行的前提下，经业主依法共同决定，可以在共有部分的场地、道路划定业主共有的停车泊位。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a19eb95e29a2_16 : Rule :=
  ⟨"住宅小区内现有停车设施不能满足停车需要的，在不影响消防安全和道路通行的前提下，经业主依法共同决定，", "本分句依上下文确定的适用主体", "", "在共有部分的场地、道路划定业主共有的停车泊位", .choice⟩
theorem rule_a19eb95e29a2_16 (e : Evidence) :
    review check_a19eb95e29a2_16 e = outcome check_a19eb95e29a2_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a19eb95e29a2_16.context = .yes ∧ e.party check_a19eb95e29a2_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a19eb95e29a2_16.action = .yes ∧ qualification check_a19eb95e29a2_16 e = .yes :=
  review_iff check_a19eb95e29a2_16 e
example : tests check_a19eb95e29a2_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
