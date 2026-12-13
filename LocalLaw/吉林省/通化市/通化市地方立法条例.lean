import Std

/- 《通化市地方立法条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
-/

namespace LocalLaw.«吉林省».«通化市».«通化市地方立法条例»

/- 原文
第五十九条　提请市人民代表大会及其常务委员会审议地方性法规的议案必须签署。市人民代表大会主席团提请的，由大会秘书长签署；常务委员会或者常务委员会主任会议提请的，由常务委员会主任或者主任委托的副主任签署；市人民政府提请的，由市长签署；市人民代表大会专门委员会提请的，由主任委员签署；市人民代表大会代表联名、常务委员会组成人员联名提请的，由参与联名人共同签署。
-/

/- 地方性法规议案的签署主体。依提请主体确定签署人，主任委托的副主任可签署常务委员会或者主任会议提请的议案，联名提请须由参与联名人共同签署。 -/
inductive Proposer where
  | presidium | standingCommittee | chairsMeeting | government
  | specialCommittee | deputiesJointly | standingMembersJointly

def proposalDulySigned (proposer : Proposer)
    (secretaryGeneral chair delegatedDeputy mayor specialChair jointSigners : Bool) :
    Prop :=
  match proposer with
  | .presidium => secretaryGeneral = true
  | .standingCommittee | .chairsMeeting => chair = true ∨ delegatedDeputy = true
  | .government => mayor = true
  | .specialCommittee => specialChair = true
  | .deputiesJointly | .standingMembersJointly => jointSigners = true

theorem standing_proposal_requires_chair_or_delegated_deputy
    (secretaryGeneral chair delegatedDeputy mayor specialChair jointSigners : Bool)
    (noChair : chair = false) (noDelegatedDeputy : delegatedDeputy = false) :
    ¬ proposalDulySigned .standingCommittee secretaryGeneral chair delegatedDeputy
      mayor specialChair jointSigners := by
  simp [proposalDulySigned, noChair, noDelegatedDeputy]

example : proposalDulySigned .chairsMeeting false false true false false false := by
  exact Or.inr rfl

example : ¬ proposalDulySigned .standingCommittee true false false true true true := by
  exact standing_proposal_requires_chair_or_delegated_deputy
    true false false true true true rfl rfl

end LocalLaw.«吉林省».«通化市».«通化市地方立法条例»


/- 《通化市地方立法条例》
通化市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-10-09
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
-/

namespace LocalLaw.«吉林省».«通化市».«通化市地方立法条例».Extra13

/- 原文
第十三条　立法规划和年度立法计划经常务委员会主任会议通过，印发常务委员会会议，并向社会公布。
-/

/- 立法规划和年度立法计划。经常务委员会主任会议通过，印发常务委员会会议，并向社会公布。 -/
def legislativePlanningProcedure (planOrAnnualProgram : Bool) (passedByChairMeeting : Bool) (circulatedToStandingCommitteeMeeting : Bool) (publiclyPublished : Bool) : Bool :=
  planOrAnnualProgram && passedByChairMeeting && circulatedToStandingCommitteeMeeting && publiclyPublished

theorem legislativePlanningProcedureSpec (planOrAnnualProgram : Bool) (passedByChairMeeting : Bool) (circulatedToStandingCommitteeMeeting : Bool) (publiclyPublished : Bool) :
    legislativePlanningProcedure planOrAnnualProgram passedByChairMeeting circulatedToStandingCommitteeMeeting publiclyPublished = (planOrAnnualProgram && passedByChairMeeting && circulatedToStandingCommitteeMeeting && publiclyPublished) := rfl

example : legislativePlanningProcedure true true true true = true := by decide
example : legislativePlanningProcedure true true true false = false := by decide

/- 原文
第六十五条　地方性法规的修改、废止程序，适用本条例第三章、第四章、第五章的有关规定。
-/

/- 地方性法规修改、废止程序。对修改或废止适用第三章、第四章、第五章的有关规定。章内具体规定是否有关由个案给定。 -/
inductive ProceduralAction where
  | amend | repeal | other

def relevantProcedureApplies (action : ProceduralAction) (chapter : Nat)
    (relevant : Bool) : Bool :=
  match action with
  | .amend | .repeal => decide (3 ≤ chapter ∧ chapter ≤ 5) && relevant
  | .other => false

theorem amendmentAndRepealUseRelevantChapters (chapter : Nat) (relevant : Bool) :
    relevantProcedureApplies .amend chapter relevant =
      (decide (3 ≤ chapter ∧ chapter ≤ 5) && relevant) ∧
    relevantProcedureApplies .repeal chapter relevant =
      (decide (3 ≤ chapter ∧ chapter ≤ 5) && relevant) := ⟨rfl, rfl⟩

example : relevantProcedureApplies .amend 3 true = true := by decide
example : relevantProcedureApplies .repeal 5 true = true := by decide
example : relevantProcedureApplies .repeal 6 true = false := by decide
example : relevantProcedureApplies .amend 4 false = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市地方立法条例».Extra13
