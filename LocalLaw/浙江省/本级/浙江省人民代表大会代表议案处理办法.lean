import Std

/- 《浙江省人民代表大会代表议案处理办法》
浙江省人民代表大会常务委员会 · 索引公布日 2006-09-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
-/

namespace LocalLaw.«浙江省».«本级».«浙江省人民代表大会代表议案处理办法»

/- 原文
第七条　代表议案应当有案由、案据和方案。案由应当明确清楚，案据应当充分合理，方案应当具体可行。
代表提出地方性法规案的，一般应当同时提出法规草案文本及其说明，或者提出立法的必要性、有关依据和主要内容。
-/

/- 代表提出地方性法规案时通常提交的材料。法规草案文本与说明须同时具备，或者同时提供立法必要性、有关依据和主要内容。 -/
def ordinaryLegislationMaterials
    (draft explanation necessity basis mainContent : Bool) : Bool :=
  (draft && explanation) || (necessity && basis && mainContent)

theorem missingDraftExplanationRequiresAlternative (necessity basis mainContent : Bool) :
    ordinaryLegislationMaterials true false necessity basis mainContent =
      (necessity && basis && mainContent) := by
  rfl

example : ordinaryLegislationMaterials false false true true true = true := by decide
example : ordinaryLegislationMaterials true false true false true = false := by decide

/- 原文
第十五条　大会主席团决定列入本次会议议程的代表议案，应当交由各代表团进行审议，并同时交有关专门委员会进行审议、提出报告，再由主席团审议决定是否提请大会全体会议表决。
列入会议议程的议案，在交付表决前，提议案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
-/

/- 列入会议议程的代表议案在交付表决前撤回。交付表决前，提议案人要求撤回并获主席团同意，会议对该项议案的审议终止。 -/
def endsDeliberationOnWithdrawal
    (onAgenda beforeSubmissionToVote requestedByProposer presidiumConsent : Bool) : Bool :=
  onAgenda && beforeSubmissionToVote && requestedByProposer && presidiumConsent

theorem preVoteWithdrawalRequiresConsent (consent : Bool) :
    endsDeliberationOnWithdrawal true true true consent = consent := by
  rfl

example : endsDeliberationOnWithdrawal true true true true = true := by decide
example : endsDeliberationOnWithdrawal true false true true = false := by decide
example : endsDeliberationOnWithdrawal true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省人民代表大会代表议案处理办法»
