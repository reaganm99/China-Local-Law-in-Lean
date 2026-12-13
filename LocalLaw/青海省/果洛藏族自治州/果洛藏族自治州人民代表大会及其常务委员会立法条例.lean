import Std

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
果洛藏族自治州人民代表大会 · 索引公布日 2024-04-17，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
-/

namespace LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第十一条　自治州人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不与宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面事项制定地方性法规，法律另有规定的从其规定。
前款所列事项中，涉及本行政区域内特别重大事项、自治州人民代表大会职权范围内的事项，以及自治州人民代表大会认为应当由其制定地方性法规的事项，由自治州人民代表大会制定。
自治州人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，应当与政协委员、工商联、人民团体和社会组织等进行立法协商。
-/

/- 第二款和第三款。第一款所列事项中，特别重大、属代表大会职权或代表大会认为应由其制定的，由代表大会制定。事关行政区域经济社会发展和公众利益的重大立法事项应当进行立法协商。 -/
def requiresAssembly
    (especiallySignificant withinAssemblyAuthority assemblySoDetermines : Bool) : Bool :=
  especiallySignificant || withinAssemblyAuthority || assemblySoDetermines

def requiresLegislativeConsultation
    (majorMatter concernsDevelopmentAndPublicInterest : Bool) : Bool :=
  majorMatter && concernsDevelopmentAndPublicInterest

theorem assemblyAuthorityRequiresAssembly (especiallySignificant assemblySoDetermines : Bool) :
    requiresAssembly especiallySignificant true assemblySoDetermines = true := by
  cases especiallySignificant <;> rfl

example : requiresAssembly false true false = true ∧
    requiresLegislativeConsultation true true = true := by decide
example : requiresAssembly false false false = false ∧
    requiresLegislativeConsultation false true = false := by decide

/- 原文
第二十六条　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由自治州人民代表大会法制委员会（以下简称法制委员会）根据各代表团和有关专门委员会的审议意见，进行统一审议，向主席团提出审议结果报告和草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 列入代表大会会议议程的三类法规案。法制委员会依据审议意见统一审议并向主席团提出审议结果报告和草案修改稿。重要的不同意见须在报告中说明，经主席团会议审议通过后印发。 -/
def readyForCirculation
    (unifiedReview reportSubmitted revisedDraftSubmitted importantDissent
      dissentExplained presidiumApproved : Bool) : Bool :=
  unifiedReview && reportSubmitted && revisedDraftSubmitted &&
    (!importantDissent || dissentExplained) && presidiumApproved

theorem unexplainedImportantDissentPreventsCirculation
    (unifiedReview reportSubmitted revisedDraftSubmitted presidiumApproved : Bool) :
    readyForCirculation unifiedReview reportSubmitted revisedDraftSubmitted true false
      presidiumApproved = false := by
  simp [readyForCirculation]

example : readyForCirculation true true true true true true = true := by decide
example : readyForCirculation true true true false false false = false := by decide

/- 原文
第五十六条　起草单位应当深入调查研究，广泛听取人大代表和各方面的意见，对单行条例、地方性法规草案规范的主要问题和涉及到的专业技术问题应当进行论证。
-/

/- 单行条例和地方性法规草案的起草程序。起草单位应深入调查研究，广泛听取人大代表和各方面意见，对主要问题和涉及的专业技术问题进行论证。 -/
def draftingRequirementsMet
    (investigated heardDeputies heardOtherViews mainIssuesExamined
      hasTechnicalIssues technicalIssuesExamined : Bool) : Bool :=
  investigated && heardDeputies && heardOtherViews && mainIssuesExamined &&
    (!hasTechnicalIssues || technicalIssuesExamined)

theorem unexaminedTechnicalIssuesPreventCompliance
    (investigated heardDeputies heardOtherViews mainIssuesExamined : Bool) :
    draftingRequirementsMet investigated heardDeputies heardOtherViews mainIssuesExamined
      true false = false := by
  simp [draftingRequirementsMet]

example : draftingRequirementsMet true true true true false false = true := by decide
example : draftingRequirementsMet true true true true true false = false := by decide

/- 原文
第六十一条　自治州人民代表大会闭会期间，常务委员会可以对州人民代表大会制定的地方性法规进行部分补充和修改，但不得同该法规的基本原则相抵触。
-/

/- 常务委员会部分补充和修改州人民代表大会制定的地方性法规。授权适用于自治州人民代表大会闭会期间的部分补充和修改，且不得抵触该法规的基本原则。 -/
def permitsPartialAmendment
    (assemblyInRecess enactedByAssembly changeIsPartial conflictsWithBasicPrinciples : Bool) :
    Bool :=
  assemblyInRecess && enactedByAssembly && changeIsPartial && !conflictsWithBasicPrinciples

theorem conflictWithBasicPrinciplesBarsAmendment
    (assemblyInRecess enactedByAssembly changeIsPartial : Bool) :
    permitsPartialAmendment assemblyInRecess enactedByAssembly changeIsPartial true = false := by
  simp [permitsPartialAmendment]

example : permitsPartialAmendment true true true false = true := by decide
example : permitsPartialAmendment true true true true = false := by decide

end LocalLaw.«青海省».«果洛藏族自治州».«果洛藏族自治州人民代表大会及其常务委员会立法条例»
