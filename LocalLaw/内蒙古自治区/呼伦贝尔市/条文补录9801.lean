import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十二条（节选）　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由分组会议进行审议。
办理事项与权限核对
-/
def check_84393de6381b_32 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，", "分组会议", none, "进行审议", false⟩
theorem rule_84393de6381b_32 (e : Evidence) :
    review check_84393de6381b_32 e = seen check_84393de6381b_32 ↔
    e.scope check_84393de6381b_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_84393de6381b_32.principal = .yes ∧ e.competent check_84393de6381b_32.principal check_84393de6381b_32.act = .yes ∧
    partnerStatus check_84393de6381b_32 e = .yes ∧ e.recorded check_84393de6381b_32.act = .yes :=
  seen_iff check_84393de6381b_32 e
example : tests check_84393de6381b_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第七十条（节选）　制定地方性法规的经费，由市人民政府财政部门根据市人民代表大会常务委员会编制的立法计划列入预算。
办理事项与权限核对
-/
def check_84393de6381b_70 : Rule :=
  ⟨"制定地方性法规的经费，", "市人民政府财政部门", none, "根据市人民代表大会常务委员会编制的立法计划列入预算", false⟩
theorem rule_84393de6381b_70 (e : Evidence) :
    review check_84393de6381b_70 e = seen check_84393de6381b_70 ↔
    e.scope check_84393de6381b_70.context = .yes ∧ e.linked = .yes ∧
    e.actor check_84393de6381b_70.principal = .yes ∧ e.competent check_84393de6381b_70.principal check_84393de6381b_70.act = .yes ∧
    partnerStatus check_84393de6381b_70 e = .yes ∧ e.recorded check_84393de6381b_70.act = .yes :=
  seen_iff check_84393de6381b_70 e
example : tests check_84393de6381b_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
