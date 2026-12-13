import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第三条（节选）　重点管理区由市和县、区人民政府根据城镇建设、人口密度等情况进行确定、调整，并向社会公布。
办理事项与权限核对
-/
def check_97f30cab418c_3 : Rule :=
  ⟨"重点管理区", "市和县、区人民政府", none, "根据城镇建设、人口密度等情况进行确定、调整，并向社会公布", false⟩
theorem rule_97f30cab418c_3 (e : Evidence) :
    review check_97f30cab418c_3 e = seen check_97f30cab418c_3 ↔
    e.scope check_97f30cab418c_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_97f30cab418c_3.principal = .yes ∧ e.competent check_97f30cab418c_3.principal check_97f30cab418c_3.act = .yes ∧
    partnerStatus check_97f30cab418c_3 e = .yes ∧ e.recorded check_97f30cab418c_3.act = .yes :=
  seen_iff check_97f30cab418c_3 e
example : tests check_97f30cab418c_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
