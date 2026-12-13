import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第三十六条（节选）　常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，由分组会议进行审议。
办理事项与权限核对
-/
def check_f3155e3327e6_36 : Rule :=
  ⟨"常务委员会会议第一次审议法规案时，在全体会议上听取提案人的说明、有关专门委员会审议意见的报告或者常务委员会有关工作机构研究意见的报告后，", "分组会议", none, "进行审议", false⟩
theorem rule_f3155e3327e6_36 (e : Evidence) :
    review check_f3155e3327e6_36 e = seen check_f3155e3327e6_36 ↔
    e.scope check_f3155e3327e6_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3155e3327e6_36.principal = .yes ∧ e.competent check_f3155e3327e6_36.principal check_f3155e3327e6_36.act = .yes ∧
    partnerStatus check_f3155e3327e6_36 e = .yes ∧ e.recorded check_f3155e3327e6_36.act = .yes :=
  seen_iff check_f3155e3327e6_36 e
example : tests check_f3155e3327e6_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第五十八条（节选）　市人民代表大会及其常务委员会制定的法规，由市人民代表大会常务委员会进行立法解释。
办理事项与权限核对
-/
def check_f3155e3327e6_58 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，", "市人民代表大会常务委员会", none, "进行立法解释", false⟩
theorem rule_f3155e3327e6_58 (e : Evidence) :
    review check_f3155e3327e6_58 e = seen check_f3155e3327e6_58 ↔
    e.scope check_f3155e3327e6_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3155e3327e6_58.principal = .yes ∧ e.competent check_f3155e3327e6_58.principal check_f3155e3327e6_58.act = .yes ∧
    partnerStatus check_f3155e3327e6_58 e = .yes ∧ e.recorded check_f3155e3327e6_58.act = .yes :=
  seen_iff check_f3155e3327e6_58 e
example : tests check_f3155e3327e6_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第六十一条（节选）　列入市人民代表大会常务委员会会议议程的法规解释案，在全体会议上听取关于解释草案的说明后，由分组会议进行审议。
办理事项与权限核对
-/
def check_f3155e3327e6_61 : Rule :=
  ⟨"列入市人民代表大会常务委员会会议议程的法规解释案，在全体会议上听取关于解释草案的说明后，", "分组会议", none, "进行审议", false⟩
theorem rule_f3155e3327e6_61 (e : Evidence) :
    review check_f3155e3327e6_61 e = seen check_f3155e3327e6_61 ↔
    e.scope check_f3155e3327e6_61.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f3155e3327e6_61.principal = .yes ∧ e.competent check_f3155e3327e6_61.principal check_f3155e3327e6_61.act = .yes ∧
    partnerStatus check_f3155e3327e6_61 e = .yes ∧ e.recorded check_f3155e3327e6_61.act = .yes :=
  seen_iff check_f3155e3327e6_61 e
example : tests check_f3155e3327e6_61 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
