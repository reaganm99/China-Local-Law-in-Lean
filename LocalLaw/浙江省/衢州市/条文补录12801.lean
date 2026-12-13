import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十二条（节选）　衢州国际围棋文化交流中心主要开展下列活动：（一）国际围棋赛事举办；（二）国际围棋文化交流；（三）围棋人才培训；（四）烂柯围棋文化展示；（五）支持国（境）外围棋组织设立烂柯围棋文化交流联络机构。
列举事项的分项归属
-/
def check_1c458dddcc82_22 : Rule :=
  ⟨"衢州国际围棋文化交流中心主要开展下列活动：", .candidate, ["国际围棋赛事举办", "国际围棋文化交流", "围棋人才培训", "烂柯围棋文化展示", "支持国（境）外围棋组织设立烂柯围棋文化交流联络机构"]⟩
theorem rule_1c458dddcc82_22 (e : Evidence) :
    confirmed check_1c458dddcc82_22 e = true ↔ e.sameCase = true ∧ e.common check_1c458dddcc82_22.head = .yes ∧
      (∃ s ∈ check_1c458dddcc82_22.items, matched check_1c458dddcc82_22 e s = true) ∧
      (requiresAll check_1c458dddcc82_22.mode = true → ∀ s ∈ check_1c458dddcc82_22.items, accounted check_1c458dddcc82_22 e s = true) :=
  confirmed_iff check_1c458dddcc82_22 e
set_option maxRecDepth 4096 in
example : tests check_1c458dddcc82_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
