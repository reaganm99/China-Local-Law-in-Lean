import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第二十一条（节选）　社会服务的具体实施办法，由市人民政府制定。
办理事项与权限核对
-/
def check_ac42e859a8df_21 : Rule :=
  ⟨"社会服务的具体实施办法，", "市人民政府", none, "制定", false⟩
theorem rule_ac42e859a8df_21 (e : Evidence) :
    review check_ac42e859a8df_21 e = seen check_ac42e859a8df_21 ↔
    e.scope check_ac42e859a8df_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ac42e859a8df_21.principal = .yes ∧ e.competent check_ac42e859a8df_21.principal check_ac42e859a8df_21.act = .yes ∧
    partnerStatus check_ac42e859a8df_21 e = .yes ∧ e.recorded check_ac42e859a8df_21.act = .yes :=
  seen_iff check_ac42e859a8df_21 e
example : tests check_ac42e859a8df_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
