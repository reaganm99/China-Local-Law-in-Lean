import Std

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
-/

namespace LocalLaw.«天津市».«本级».«天津市人民代表大会代表建议、批评和意见工作条例»

/- 原文
第十条　下列事项不作为代表建议、批评和意见：
（一）不属于本市有关机关、组织职责范围的；
（二）解决代表本人及其亲属个人问题的；
（三）应当通过检举、控告、申诉等程序解决的；
（四）涉及监察机关、审判机关、检察机关依法处理的具体案件的；
（五）其他不宜作为代表建议、批评和意见的。
-/

/- 代表建议、批评和意见的排除条件。超出本市有关机关或组织职责、解决代表本人及亲属个人问题、应走检举等程序、涉及所列机关具体案件或其他不宜事项，任一情形触发排除。 -/
def excludedSuggestion (outOfScope personal otherProcedure specificCase otherwiseUnsuitable : Bool) :
    Bool :=
  outOfScope || personal || otherProcedure || specificCase || otherwiseUnsuitable

theorem specificCaseExcluded (outOfScope personal otherProcedure otherwiseUnsuitable : Bool) :
    excludedSuggestion outOfScope personal otherProcedure true otherwiseUnsuitable = true := by
  simp [excludedSuggestion]

example : excludedSuggestion false true false false false = true := rfl
example : excludedSuggestion false false false false false = false := rfl

/- 原文
第二十三条　承办单位应当针对代表建议、批评和意见的内容，区别不同情况，实事求是、具体明确地答复代表：
（一）代表建议、批评和意见所提事项已经解决或者采纳的，应当将解决或者采纳的情况答复代表；
（二）代表建议、批评和意见所提事项正在解决的，应当将解决方案、解决时限、工作进度等答复代表并予以落实；
（三）代表建议、批评和意见所提事项不具备解决条件或者不能采纳的，应当将具体原因如实向代表说明。
-/

/- 按事项进展作答。区分已解决或采纳、正在解决、无法解决或采纳三种情况，确定相应答复内容及落实要求。 -/
inductive SuggestionProgress where
  | resolvedOrAdopted | ongoing | cannotResolveOrAdopt

structure ReplyDuty where
  reportOutcome : Bool
  reportPlanDeadlineProgress : Bool
  implement : Bool
  explainSpecificReasonsTruthfully : Bool
  deriving DecidableEq

def replyDuty : SuggestionProgress → ReplyDuty
  | .resolvedOrAdopted => ⟨true, false, false, false⟩
  | .ongoing => ⟨false, true, true, false⟩
  | .cannotResolveOrAdopt => ⟨false, false, false, true⟩

theorem ongoingReplyAndImplementation :
    (replyDuty .ongoing).reportPlanDeadlineProgress = true ∧
      (replyDuty .ongoing).implement = true := ⟨rfl, rfl⟩

example : (replyDuty .cannotResolveOrAdopt).explainSpecificReasonsTruthfully = true := rfl
example : (replyDuty .resolvedOrAdopted).implement = false := rfl

end LocalLaw.«天津市».«本级».«天津市人民代表大会代表建议、批评和意见工作条例»


/- 《天津市人民代表大会代表建议、批评和意见工作条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
-/

namespace LocalLaw.«天津市».«本级».«天津市人民代表大会代表建议、批评和意见工作条例».Extra5

/- 原文
第五条　代表要围绕改革发展稳定大局和人民群众普遍关注的问题，积极提出建议、批评和意见。
-/

/- 代表建议批评意见的着眼点。代表围绕改革发展稳定和群众普遍关注问题积极建言 -/
def deputyProposalSubjectMatter (peopleCongressDeputy reformDevelopmentStability publicConcern proposal criticism opinion : Bool) : Bool :=
  peopleCongressDeputy && (reformDevelopmentStability || publicConcern) && (proposal || criticism || opinion)

theorem deputyProposalSubjectMatterBoundary :
    deputyProposalSubjectMatter true true true true true true = true ∧ deputyProposalSubjectMatter false true true true true true = false := by decide

example : deputyProposalSubjectMatter true true true true true true = true := by decide
example : deputyProposalSubjectMatter false true true true true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市人民代表大会代表建议、批评和意见工作条例».Extra5
