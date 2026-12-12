import Std

/- 《上海市促进多元化解矛盾纠纷条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-02-26，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
-/

namespace LocalLaw.«上海市».«上海市促进多元化解矛盾纠纷条例»

/- 原文
第二十七条　仲裁机构应当完善仲裁程序中的调解规则，在作出仲裁裁决前，可以先行调解；当事人不愿调解或者调解不成的，应当及时作出裁决。
-/

/- 仲裁调解后的裁决。当事人不愿调解或者调解不成时，仲裁机构应当及时作出裁决。 -/
def mustIssuePromptAward (unwilling mediationFailed : Bool) : Bool :=
  unwilling || mediationFailed

theorem failedMediationTriggersAward (unwilling : Bool) :
    mustIssuePromptAward unwilling true = true := by
  cases unwilling <;> rfl

example : mustIssuePromptAward true false = true := rfl
example : mustIssuePromptAward false false = false := rfl

/- 原文
第四十条　申请人与被申请人在行政复议决定作出前自愿达成和解的，应当向行政复议机关提交书面和解协议；和解协议内容不损害社会公共利益和他人合法权益的，行政复议机关应当准许，并终止行政复议。
-/

/- 行政复议和解。在复议决定作出前自愿达成和解的，双方应当提交书面协议。对已提交且不损害社会公共利益且不损害他人合法权益的协议，应当准许和解并终止复议。 -/
def mustApproveSettlementAndEndReview
    (beforeDecision voluntary writtenSubmitted harmsPublic harmsOthers : Bool) : Bool :=
  beforeDecision && voluntary && writtenSubmitted && !harmsPublic && !harmsOthers

theorem harmToOthersBlocksApproval (beforeDecision voluntary writtenSubmitted harmsPublic : Bool) :
    mustApproveSettlementAndEndReview beforeDecision voluntary writtenSubmitted harmsPublic true =
      false := by
  simp [mustApproveSettlementAndEndReview]

example : mustApproveSettlementAndEndReview true true true false false = true := rfl
example : mustApproveSettlementAndEndReview true true false false false = false := rfl

end LocalLaw.«上海市».«上海市促进多元化解矛盾纠纷条例»
