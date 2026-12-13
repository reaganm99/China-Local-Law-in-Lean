import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三十七条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_88a1a68cbcbc_37 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_88a1a68cbcbc_37 (e : Evidence) :
    review check_88a1a68cbcbc_37 e = seen check_88a1a68cbcbc_37 ↔
    e.scope check_88a1a68cbcbc_37.context = .yes ∧ e.linked = .yes ∧
    e.actor check_88a1a68cbcbc_37.principal = .yes ∧ e.competent check_88a1a68cbcbc_37.principal check_88a1a68cbcbc_37.act = .yes ∧
    partnerStatus check_88a1a68cbcbc_37 e = .yes ∧ e.recorded check_88a1a68cbcbc_37.act = .yes :=
  seen_iff check_88a1a68cbcbc_37 e
example : tests check_88a1a68cbcbc_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
