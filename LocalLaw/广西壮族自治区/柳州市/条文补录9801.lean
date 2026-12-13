import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
原文节选
第十四条（节选）　列入立法规划和立法计划的立法项目，法规草案由主任会议确定交有关的专门委员会、常务委员会法制工作机构或者市人民政府等有关方面组织起草。
办理事项与权限核对
-/
def check_625dff11d637_14 : Rule :=
  ⟨"列入立法规划和立法计划的立法项目，法规草案", "主任会议", none, "确定交有关的专门委员会、常务委员会法制工作机构或者市人民政府等有关方面组织起草", false⟩
theorem rule_625dff11d637_14 (e : Evidence) :
    review check_625dff11d637_14 e = seen check_625dff11d637_14 ↔
    e.scope check_625dff11d637_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_625dff11d637_14.principal = .yes ∧ e.competent check_625dff11d637_14.principal check_625dff11d637_14.act = .yes ∧
    partnerStatus check_625dff11d637_14 e = .yes ∧ e.recorded check_625dff11d637_14.act = .yes :=
  seen_iff check_625dff11d637_14 e
example : tests check_625dff11d637_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
