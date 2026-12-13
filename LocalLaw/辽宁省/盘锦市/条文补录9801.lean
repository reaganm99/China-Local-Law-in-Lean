import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第三十六条（节选）　社会服务的具体办法，由市人民政府制定。
办理事项与权限核对
-/
def check_94ed7415319b_36 : Rule :=
  ⟨"社会服务的具体办法，", "市人民政府", none, "制定", false⟩
theorem rule_94ed7415319b_36 (e : Evidence) :
    review check_94ed7415319b_36 e = seen check_94ed7415319b_36 ↔
    e.scope check_94ed7415319b_36.context = .yes ∧ e.linked = .yes ∧
    e.actor check_94ed7415319b_36.principal = .yes ∧ e.competent check_94ed7415319b_36.principal check_94ed7415319b_36.act = .yes ∧
    partnerStatus check_94ed7415319b_36 e = .yes ∧ e.recorded check_94ed7415319b_36.act = .yes :=
  seen_iff check_94ed7415319b_36 e
example : tests check_94ed7415319b_36 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第十六条（节选）　农村易腐垃圾收集运输由管理责任人负责。
办理事项与权限核对
-/
def check_89320eefb500_16 : Rule :=
  ⟨"农村易腐垃圾收集运输", "管理责任人", none, "负责", false⟩
theorem rule_89320eefb500_16 (e : Evidence) :
    review check_89320eefb500_16 e = seen check_89320eefb500_16 ↔
    e.scope check_89320eefb500_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_89320eefb500_16.principal = .yes ∧ e.competent check_89320eefb500_16.principal check_89320eefb500_16.act = .yes ∧
    partnerStatus check_89320eefb500_16 e = .yes ∧ e.recorded check_89320eefb500_16.act = .yes :=
  seen_iff check_89320eefb500_16 e
example : tests check_89320eefb500_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
