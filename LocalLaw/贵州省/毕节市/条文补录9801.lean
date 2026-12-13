import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三十六条（节选）　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和市人民代表大会有关专门委员会的审议意见，由会议进行审议。
办理事项与权限核对
-/
def check_637dda4ef60e_36 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和市人民代表大会有关专门委员会的审议意见，", "会议", none, "进行审议", false⟩
theorem rule_637dda4ef60e_36 (e : Evidence) :
    review check_637dda4ef60e_36 e = seen check_637dda4ef60e_36 ↔
    e.scope check_637dda4ef60e_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_637dda4ef60e_36.principal = .yes ∧ e.competent check_637dda4ef60e_36.principal check_637dda4ef60e_36.act = .yes ∧
    partnerStatus check_637dda4ef60e_36 e = .yes ∧ e.recorded check_637dda4ef60e_36.act = .yes :=
  seen_iff check_637dda4ef60e_36 e
example : tests check_637dda4ef60e_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第八条（节选）　物业管理区域由物业所在地县级人民政府住房城乡建设主管部门依照有关法律、法规和省的有关规定划分。
办理事项与权限核对
-/
def check_b1a783e046e3_8 : Rule :=
  ⟨"物业管理区域", "物业所在地县级人民政府住房城乡建设主管部门", none, "依照有关法律、法规和省的有关规定划分", false⟩
theorem rule_b1a783e046e3_8 (e : Evidence) :
    review check_b1a783e046e3_8 e = seen check_b1a783e046e3_8 ↔
    e.scope check_b1a783e046e3_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b1a783e046e3_8.principal = .yes ∧ e.competent check_b1a783e046e3_8.principal check_b1a783e046e3_8.act = .yes ∧
    partnerStatus check_b1a783e046e3_8 e = .yes ∧ e.recorded check_b1a783e046e3_8.act = .yes :=
  seen_iff check_b1a783e046e3_8 e
example : tests check_b1a783e046e3_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
