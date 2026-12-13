import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十九条（节选）　运营期限届满六十日前，由市、县级人民政府重新确定下一期限的运营企业。
所列节点之前的承办核对
-/
def check_a1349aab887a_19 : Rule :=
  ⟨"运营期限届满六十日前", .earlier, "市、县级人民政府重新确定下一期限的运营企业"⟩
theorem rule_a1349aab887a_19 (e : Evidence) :
    review check_a1349aab887a_19 e = .recorded ↔ e.scope check_a1349aab887a_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a1349aab887a_19 e = .yes ∧ e.office check_a1349aab887a_19.handling = .yes ∧
      e.action check_a1349aab887a_19.handling = .yes :=
  recorded_iff check_a1349aab887a_19 e
example : tests check_a1349aab887a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .differentStage, .differentStage, .pending] := by rfl

end LocalLaw.Supplement
