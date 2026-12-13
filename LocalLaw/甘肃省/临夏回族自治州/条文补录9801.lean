import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十条（节选）　建筑区划内，规划用于停放汽车的车位、车库的归属，由当事人通过出售、附赠或者出租等方式约定。
办理事项与权限核对
-/
def check_964f80f2700f_40 : Rule :=
  ⟨"建筑区划内，规划用于停放汽车的车位、车库的归属，", "当事人", none, "通过出售、附赠或者出租等方式约定", false⟩
theorem rule_964f80f2700f_40 (e : Evidence) :
    review check_964f80f2700f_40 e = seen check_964f80f2700f_40 ↔
    e.scope check_964f80f2700f_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_964f80f2700f_40.principal = .yes ∧ e.competent check_964f80f2700f_40.principal check_964f80f2700f_40.act = .yes ∧
    partnerStatus check_964f80f2700f_40 e = .yes ∧ e.recorded check_964f80f2700f_40.act = .yes :=
  seen_iff check_964f80f2700f_40 e
example : tests check_964f80f2700f_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
