import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十八条（节选）　在紧急防汛期，防汛指挥机构根据防汛抗洪需要，有权在其管辖范围内，对阻水障碍物实施紧急强制措施，予以清除。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79a6d7b4b86b_18 : Rule :=
  ⟨"在紧急防汛期，防汛指挥机构根据防汛抗洪需要，", "本分句依上下文确定的适用主体", "", "在其管辖范围内，对阻水障碍物实施紧急强制措施，予以清除", .right⟩
theorem rule_79a6d7b4b86b_18 (e : Evidence) :
    review check_79a6d7b4b86b_18 e = outcome check_79a6d7b4b86b_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_79a6d7b4b86b_18.context = .yes ∧ e.party check_79a6d7b4b86b_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79a6d7b4b86b_18.action = .yes ∧ qualification check_79a6d7b4b86b_18 e = .yes :=
  review_iff check_79a6d7b4b86b_18 e
example : tests check_79a6d7b4b86b_18 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林市高危体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134
原文节选
第八条（节选）　从事高危体育经营活动的经营者，必须对项目参与者和观众进行安全警示教育，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d67817f844a9_8 : Rule :=
  ⟨"从事高危体育经营活动的经营者，", "本分句依上下文确定的适用主体", "", "对项目参与者和观众进行安全警示教育", .duty⟩
theorem rule_d67817f844a9_8 (e : Evidence) :
    review check_d67817f844a9_8 e = outcome check_d67817f844a9_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d67817f844a9_8.context = .yes ∧ e.party check_d67817f844a9_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d67817f844a9_8.action = .yes ∧ qualification check_d67817f844a9_8 e = .yes :=
  review_iff check_d67817f844a9_8 e
example : tests check_d67817f844a9_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
