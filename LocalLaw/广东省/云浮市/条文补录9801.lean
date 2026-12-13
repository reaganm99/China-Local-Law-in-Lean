import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《云浮市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d
原文节选
第十条（节选）　对责任人不明确的区域，在责任人确定之前，由所在地的镇人民政府、街道办事处组织做好相关区域的市容和环境卫生工作。
办理事项与权限核对
-/
def check_00aef399f7f7_10 : Rule :=
  ⟨"对责任人不明确的区域，在责任人确定之前，", "所在地的镇人民政府、街道办事处", none, "组织做好相关区域的市容和环境卫生工作", false⟩
theorem rule_00aef399f7f7_10 (e : Evidence) :
    review check_00aef399f7f7_10 e = seen check_00aef399f7f7_10 ↔
    e.scope check_00aef399f7f7_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_00aef399f7f7_10.principal = .yes ∧ e.competent check_00aef399f7f7_10.principal check_00aef399f7f7_10.act = .yes ∧
    partnerStatus check_00aef399f7f7_10 e = .yes ∧ e.recorded check_00aef399f7f7_10.act = .yes :=
  seen_iff check_00aef399f7f7_10 e
example : tests check_00aef399f7f7_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
