import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十九条（节选）　其他垃圾，可以采用卫生填埋法以及垃圾发电等综合利用方式进行处理。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2161f2e7789_19 : Rule :=
  ⟨"其他垃圾，", "本分句依上下文确定的适用主体", "", "采用卫生填埋法以及垃圾发电等综合利用方式进行处理", .choice⟩
theorem rule_d2161f2e7789_19 (e : Evidence) :
    review check_d2161f2e7789_19 e = outcome check_d2161f2e7789_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2161f2e7789_19.context = .yes ∧ e.party check_d2161f2e7789_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2161f2e7789_19.action = .yes ∧ qualification check_d2161f2e7789_19 e = .yes :=
  review_iff check_d2161f2e7789_19 e
example : tests check_d2161f2e7789_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第四十六条（节选）　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_832ca0ef4d41_46 : Rule :=
  ⟨"法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "本分句依上下文确定的适用主体", "", "暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究", .choice⟩
theorem rule_832ca0ef4d41_46 (e : Evidence) :
    review check_832ca0ef4d41_46 e = outcome check_832ca0ef4d41_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_832ca0ef4d41_46.context = .yes ∧ e.party check_832ca0ef4d41_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_832ca0ef4d41_46.action = .yes ∧ qualification check_832ca0ef4d41_46 e = .yes :=
  review_iff check_832ca0ef4d41_46 e
example : tests check_832ca0ef4d41_46 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第二十三条（节选）　公民应当爱护生态环境，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f2d790909ac1_23 : Rule :=
  ⟨"本条适用范围与共同条件", "公民", "", "爱护生态环境", .duty⟩
theorem rule_f2d790909ac1_23 (e : Evidence) :
    review check_f2d790909ac1_23 e = outcome check_f2d790909ac1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2d790909ac1_23.context = .yes ∧ e.party check_f2d790909ac1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2d790909ac1_23.action = .yes ∧ qualification check_f2d790909ac1_23 e = .yes :=
  review_iff check_f2d790909ac1_23 e
example : tests check_f2d790909ac1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第二十一条（节选）　地处郊野的，管理机构应当清除文物保护单位保护范围内以及之外三十米范围的杂草、干枯树枝等可燃物。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ba257292c685_21 : Rule :=
  ⟨"地处郊野的", "管理机构", "", "清除文物保护单位保护范围内以及之外三十米范围的杂草、干枯树枝等可燃物", .duty⟩
theorem rule_ba257292c685_21 (e : Evidence) :
    review check_ba257292c685_21 e = outcome check_ba257292c685_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba257292c685_21.context = .yes ∧ e.party check_ba257292c685_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba257292c685_21.action = .yes ∧ qualification check_ba257292c685_21 e = .yes :=
  review_iff check_ba257292c685_21 e
example : tests check_ba257292c685_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
