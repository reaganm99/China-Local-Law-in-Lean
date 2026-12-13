import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《娄底市大熊山国家森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31509ea3f3b
原文节选
第九条（节选）　各功能区范围根据森林公园总体规划确定，具体界线由森林公园管理机构设立标识予以标明，并向社会公布。
办理事项与权限核对
-/
def check_61a10b6a14ea_9 : Rule :=
  ⟨"各功能区范围根据森林公园总体规划确定，具体界线", "森林公园管理机构", none, "设立标识予以标明，并向社会公布", false⟩
theorem rule_61a10b6a14ea_9 (e : Evidence) :
    review check_61a10b6a14ea_9 e = seen check_61a10b6a14ea_9 ↔
    e.scope check_61a10b6a14ea_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_61a10b6a14ea_9.principal = .yes ∧ e.competent check_61a10b6a14ea_9.principal check_61a10b6a14ea_9.act = .yes ∧
    partnerStatus check_61a10b6a14ea_9 e = .yes ∧ e.recorded check_61a10b6a14ea_9.act = .yes :=
  seen_iff check_61a10b6a14ea_9 e
example : tests check_61a10b6a14ea_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
