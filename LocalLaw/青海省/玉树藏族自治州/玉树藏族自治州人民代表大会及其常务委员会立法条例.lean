import Std

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
玉树藏族自治州人民代表大会 · 索引公布日 2024-06-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
-/

namespace LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第六条　自治州人民代表大会常务委员会（以下简称常务委员会）通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，促进科学立法、民主立法、依法立法。
-/

/- 促进科学、民主、依法立法的列举措施。聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地均为列举措施。 -/
def usesListedMeasure (adviser contactPoint researchBase : Bool) : Bool :=
  adviser || contactPoint || researchBase

theorem contactPointIsListed (adviser researchBase : Bool) :
    usesListedMeasure adviser true researchBase = true := by
  cases adviser <;> rfl

example : usesListedMeasure false true false = true := by decide
example : usesListedMeasure false false false = false := by decide

/- 原文
第十条　自治州人民代表大会制定的自治条例和单行条例可以依照当地民族的特点，对法律、行政法规和本省地方性法规的规定作出变通规定，但不得违背法律或者行政法规的基本原则，不得对宪法、民族区域自治法的规定以及其他有关法律、行政法规专门就民族自治地方所作的规定作出变通规定。
-/

/- 自治条例和单行条例的变通限制。在依照当地民族特点作出变通的前提下，排除违背基本原则或触及条文列明的禁止变通规定的情形。 -/
def adaptationPermitted (basedOnEthnicCharacteristics conflictsWithBasicPrinciples
    affectsProtectedProvision : Bool) : Bool :=
  basedOnEthnicCharacteristics && !conflictsWithBasicPrinciples && !affectsProtectedProvision

theorem protectedProvisionBarsAdaptation (conflicts : Bool) :
    adaptationPermitted true conflicts true = false := by
  cases conflicts <;> rfl

example : adaptationPermitted true false false = true := by decide
example : adaptationPermitted true true false = false := by decide

/- 原文
第十三条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关自治州、设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
-/

/- 协同立法法规的实施区域。已协同制定的法规可在本行政区域或者有关区域内实施。 -/
def collaborativeImplementationArea (withinOwnRegion withinRelatedRegion : Bool) : Bool :=
  withinOwnRegion || withinRelatedRegion

theorem relatedRegionIsWithinScope (withinOwnRegion : Bool) :
    collaborativeImplementationArea withinOwnRegion true = true := by
  cases withinOwnRegion <;> rfl

example : collaborativeImplementationArea false true = true := by decide
example : collaborativeImplementationArea false false = false := by decide

/- 原文
第二十五条　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主席团同意，并向大会报告，对该案的审议即行终止。
-/

/- 列入大会会议议程的法规案在交付表决前撤回。提案人提出撤回要求后，书面报告、理由说明、主席团同意和向大会报告齐备时终止审议。 -/
def terminatesAgendaReview (beforeVote requested written reasons presidiumConsent
    reportedToAssembly : Bool) : Bool :=
  beforeVote && requested && written && reasons && presidiumConsent && reportedToAssembly

theorem withdrawalNeedsPresidiumConsent (reportedToAssembly : Bool) :
    terminatesAgendaReview true true true true false reportedToAssembly = false := rfl

example : terminatesAgendaReview true true true true true true = true := by decide
example : terminatesAgendaReview false true true true true true = false := by decide

/- 原文
第三十四条　常务委员会会议第一次审议地方性法规案，听取提案人的说明。会议对地方性法规草案的合法性、必要性、可行性及可操作性等主要问题进行审议。
常务委员会会议第二次审议地方性法规案，听取法制委员会关于地方性法规草案审议结果的报告和修改情况及主要问题的汇报。会议对地方性法规草案修改稿的重点、难点及主要分歧意见进行审议。
-/

/- 常委会初审和二审听取陈述的分工。初审听取提案人说明，二审听取法制委员会关于审议结果、修改情况及主要问题的报告。 -/
def requiredHearingComplete (secondReading sponsorExplanation reviewResults
    revisionsAndIssues : Bool) : Bool :=
  if secondReading then reviewResults && revisionsAndIssues else sponsorExplanation

theorem sponsorExplanationDoesNotSufficeAtSecondReading :
    requiredHearingComplete false true false false = true ∧
    requiredHearingComplete true true false false = false := by decide

example : requiredHearingComplete true false true true = true := by decide
example : requiredHearingComplete true true true false = false := by decide

/- 原文
第五十五条　在自治州人民代表大会闭会期间，常务委员会可以对自治州人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。
-/

/- 大会闭会期间常委会部分补充修改。对大会制定的地方性法规，常委会闭会期间的部分补充修改不得抵触该法规的基本原则。 -/
def partialAmendmentPermitted (assemblyInRecess isPartial conflictsWithBasicPrinciples :
    Bool) : Bool :=
  assemblyInRecess && isPartial && !conflictsWithBasicPrinciples

theorem partialAmendmentMustRespectBasicPrinciples :
    partialAmendmentPermitted true true true = false := rfl

example : partialAmendmentPermitted true true false = true := by decide
example : partialAmendmentPermitted false true false = false := by decide

end LocalLaw.«青海省».«玉树藏族自治州».«玉树藏族自治州人民代表大会及其常务委员会立法条例»
