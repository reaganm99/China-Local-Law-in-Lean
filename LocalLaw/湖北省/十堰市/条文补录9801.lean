import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第六条（节选）　享有本市公共服务权益人员的范围由市人民政府相关部门确定或者认定。
办理事项与权限核对
-/
def check_60a17cdb9197_6 : Rule :=
  ⟨"享有本市公共服务权益人员的范围", "市人民政府相关部门", none, "确定或者认定", false⟩
theorem rule_60a17cdb9197_6 (e : Evidence) :
    review check_60a17cdb9197_6 e = seen check_60a17cdb9197_6 ↔
    e.scope check_60a17cdb9197_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_60a17cdb9197_6.principal = .yes ∧ e.competent check_60a17cdb9197_6.principal check_60a17cdb9197_6.act = .yes ∧
    partnerStatus check_60a17cdb9197_6 e = .yes ∧ e.recorded check_60a17cdb9197_6.act = .yes :=
  seen_iff check_60a17cdb9197_6 e
example : tests check_60a17cdb9197_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
