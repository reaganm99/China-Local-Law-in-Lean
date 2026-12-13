import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第十九条（节选）　公共文化设施管理人可以开展与其管理的文化设施功能、特点相配套的服务项目，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_95eacf9f6f5d_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公共文化设施管理人", "", "开展与其管理的文化设施功能、特点相配套的服务项目", .choice⟩
theorem rule_95eacf9f6f5d_19 (e : Evidence) :
    review check_95eacf9f6f5d_19 e = outcome check_95eacf9f6f5d_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_95eacf9f6f5d_19.context = .yes ∧ e.party check_95eacf9f6f5d_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95eacf9f6f5d_19.action = .yes ∧ qualification check_95eacf9f6f5d_19 e = .yes :=
  review_iff check_95eacf9f6f5d_19 e
example : tests check_95eacf9f6f5d_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十九条（节选）　消防救援机构在执行火灾扑救和应急救援任务等紧急情况下，对阻碍消防车通行和登高操作的栏杆、隔离墩、车辆等障碍物，可以依法实施拖移、拆除或者破损等措施。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_db3a414dc42e_19 : Rule :=
  ⟨"消防救援机构在执行火灾扑救和应急救援任务等紧急情况下，对阻碍消防车通行和登高操作的栏杆、隔离墩、车辆等障碍物，", "本分句依上下文确定的适用主体", "依法", "实施拖移、拆除或者破损等措施", .choice⟩
theorem rule_db3a414dc42e_19 (e : Evidence) :
    review check_db3a414dc42e_19 e = outcome check_db3a414dc42e_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_db3a414dc42e_19.context = .yes ∧ e.party check_db3a414dc42e_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db3a414dc42e_19.action = .yes ∧ qualification check_db3a414dc42e_19 e = .yes :=
  review_iff check_db3a414dc42e_19 e
example : tests check_db3a414dc42e_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十七条（节选）　常务委员会根据前款规定审议法规案，应当通过多种形式征求市人民代表大会代表、驻本市自治区人民代表大会代表和驻本市全国人民代表大会代表的意见，并将有关情况予以反馈。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7e25c278474b_27 : Rule :=
  ⟨"常务委员会根据前款规定审议法规案，", "本分句依上下文确定的适用主体", "", "通过多种形式征求市人民代表大会代表、驻本市自治区人民代表大会代表和驻本市全国人民代表大会代表的意见，并将有关情况予以反馈", .duty⟩
theorem rule_7e25c278474b_27 (e : Evidence) :
    review check_7e25c278474b_27 e = outcome check_7e25c278474b_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_7e25c278474b_27.context = .yes ∧ e.party check_7e25c278474b_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7e25c278474b_27.action = .yes ∧ qualification check_7e25c278474b_27 e = .yes :=
  review_iff check_7e25c278474b_27 e
example : tests check_7e25c278474b_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
