import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第三十九条（节选）　业主、物业使用人装饰装修房屋过程中产生的建筑垃圾，由业主、物业使用人负责清理。
办理事项与权限核对
-/
def check_f6dbdcda5567_39 : Rule :=
  ⟨"业主、物业使用人装饰装修房屋过程中产生的建筑垃圾，", "业主、物业使用人", none, "负责清理", false⟩
theorem rule_f6dbdcda5567_39 (e : Evidence) :
    review check_f6dbdcda5567_39 e = seen check_f6dbdcda5567_39 ↔
    e.scope check_f6dbdcda5567_39.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f6dbdcda5567_39.principal = .yes ∧ e.competent check_f6dbdcda5567_39.principal check_f6dbdcda5567_39.act = .yes ∧
    partnerStatus check_f6dbdcda5567_39 e = .yes ∧ e.recorded check_f6dbdcda5567_39.act = .yes :=
  seen_iff check_f6dbdcda5567_39 e
example : tests check_f6dbdcda5567_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
