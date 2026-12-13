import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第十二条（节选）　责任区和责任人尚未确定或者责任未书面告知的，由属地城市管理综合执法部门和街道办事处共同负责市容环境卫生工作。
办理事项与权限核对
-/
def check_6e0584873b33_12 : Rule :=
  ⟨"责任区和责任人尚未确定或者责任未书面告知的，", "属地城市管理综合执法部门和街道办事处", none, "共同负责市容环境卫生工作", false⟩
theorem rule_6e0584873b33_12 (e : Evidence) :
    review check_6e0584873b33_12 e = seen check_6e0584873b33_12 ↔
    e.scope check_6e0584873b33_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6e0584873b33_12.principal = .yes ∧ e.competent check_6e0584873b33_12.principal check_6e0584873b33_12.act = .yes ∧
    partnerStatus check_6e0584873b33_12 e = .yes ∧ e.recorded check_6e0584873b33_12.act = .yes :=
  seen_iff check_6e0584873b33_12 e
example : tests check_6e0584873b33_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
