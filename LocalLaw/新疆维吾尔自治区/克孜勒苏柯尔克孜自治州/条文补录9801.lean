import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十八条（节选）　常务委员会有关工作机构研究拟定地方性法规、自治条例和单行条例解释草案，由主任会议提请常务委员会会议审议。
办理事项与权限核对
-/
def check_f8464127ec6a_48 : Rule :=
  ⟨"常务委员会有关工作机构研究拟定地方性法规、自治条例和单行条例解释草案，", "主任会议", none, "提请常务委员会会议审议", false⟩
theorem rule_f8464127ec6a_48 (e : Evidence) :
    review check_f8464127ec6a_48 e = seen check_f8464127ec6a_48 ↔
    e.scope check_f8464127ec6a_48.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f8464127ec6a_48.principal = .yes ∧ e.competent check_f8464127ec6a_48.principal check_f8464127ec6a_48.act = .yes ∧
    partnerStatus check_f8464127ec6a_48 e = .yes ∧ e.recorded check_f8464127ec6a_48.act = .yes :=
  seen_iff check_f8464127ec6a_48 e
example : tests check_f8464127ec6a_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十一条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_073362df1073_41 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_073362df1073_41 (e : Evidence) :
    review check_073362df1073_41 e = seen check_073362df1073_41 ↔
    e.scope check_073362df1073_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_073362df1073_41.principal = .yes ∧ e.competent check_073362df1073_41.principal check_073362df1073_41.act = .yes ∧
    partnerStatus check_073362df1073_41 e = .yes ∧ e.recorded check_073362df1073_41.act = .yes :=
  seen_iff check_073362df1073_41 e
example : tests check_073362df1073_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
