import Std

/- 《天水市人民代表大会及其常务委员会立法条例》
天水市人民代表大会 · 索引公布日 2024-08-15，施行日 2024-08-15
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
-/

namespace LocalLaw.«甘肃省».«天水市».«天水市人民代表大会及其常务委员会立法条例»

/- 原文
第七条　市人民代表大会常务委员会制定除应当由市人民代表大会制定的地方性法规以外的其他地方性法规。在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则和精神相抵触。
-/

/- 闭会期间常委会部分补充修改的限制。常委会部分补充修改人代会制定的法规须在闭会期间，且不得抵触原法规基本原则和精神 -/
def partialAmendmentPreservesBasicPrinciplesRule (assemblyInRecess consistentWithBasicPrinciplesAndSpirit : Bool) : Bool :=
  assemblyInRecess && consistentWithBasicPrinciplesAndSpirit
theorem partialAmendmentPreservesBasicPrinciples (assemblyInRecess consistentWithBasicPrinciplesAndSpirit : Bool) : partialAmendmentPreservesBasicPrinciplesRule assemblyInRecess consistentWithBasicPrinciplesAndSpirit = true → consistentWithBasicPrinciplesAndSpirit = true := by
  cases assemblyInRecess <;> cases consistentWithBasicPrinciplesAndSpirit <;> decide
example : partialAmendmentPreservesBasicPrinciplesRule true true = true := by decide
example : partialAmendmentPreservesBasicPrinciplesRule true false = false := by decide

/- 原文
第十二条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市或者有关区域内实施。
-/

/- 建立区域协同立法工作机制。根据区域协调发展需要，可以会同相关市级人大及其常委会建立机制 -/
def regionalMechanismRequiresJointActionRule (regionalCoordinationNeed jointActionWithRelevantLegislatures : Bool) : Bool :=
  regionalCoordinationNeed && jointActionWithRelevantLegislatures
theorem regionalMechanismRequiresJointAction (regionalCoordinationNeed jointActionWithRelevantLegislatures : Bool) : regionalMechanismRequiresJointActionRule regionalCoordinationNeed jointActionWithRelevantLegislatures = true → jointActionWithRelevantLegislatures = true := by
  cases regionalCoordinationNeed <;> cases jointActionWithRelevantLegislatures <;> decide
example : regionalMechanismRequiresJointActionRule true true = true := by decide
example : regionalMechanismRequiresJointActionRule true false = false := by decide

/- 原文
第二十三条　起草地方性法规草案，应当把创制性立法的内容、解决本地实际问题的内容和贯彻保障上位法的具体落实措施作为法规设计的重点；属于机构设置和编制管理等由政府可以自行解决的事项一般不予规定。
-/

/- 地方性法规草案的设计重点。法规设计应重视本地实际问题、创制性内容和上位法具体落实措施；本模型覆盖本地问题和落实措施两项 -/
def draftFocusIncludesImplementationRule (addressesLocalProblems specifiesHigherLawImplementation : Bool) : Bool :=
  addressesLocalProblems && specifiesHigherLawImplementation
theorem draftFocusIncludesImplementation (addressesLocalProblems specifiesHigherLawImplementation : Bool) : draftFocusIncludesImplementationRule addressesLocalProblems specifiesHigherLawImplementation = true → specifiesHigherLawImplementation = true := by
  cases addressesLocalProblems <;> cases specifiesHigherLawImplementation <;> decide
example : draftFocusIncludesImplementationRule true true = true := by decide
example : draftFocusIncludesImplementationRule true false = false := by decide

/- 原文
第三十八条　市人民代表大会常务委员会会议第一次审议地方性法规案，先在全体会议上听取提案人作关于地方性法规草案的说明，并听取有关专门委员会的审议意见报告或者常务委员会有关工作机构的研究意见报告，再由分组会议就立法的必要性、可行性和地方性法规草案中的主要问题进行审议。
-/

/- 常委会第一次审议的先后顺序。先在全体会议听取说明和报告，后由分组会议审议，阶段序号按会议进程递增 -/
def firstReadingOrder (plenaryHearings groupReview : Nat) : Prop :=
  plenaryHearings < groupReview
theorem firstReadingRequiresDistinctStages (plenaryHearings groupReview : Nat)
    (ordered : firstReadingOrder plenaryHearings groupReview) :
    plenaryHearings ≠ groupReview := Nat.ne_of_lt ordered
example : firstReadingOrder 1 2 := by unfold firstReadingOrder; decide
example : ¬ firstReadingOrder 2 1 := by unfold firstReadingOrder; decide

/- 原文
第五十九条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
-/

/- 同等效力的适用范围。市人大常委会的地方性法规解释与地方性法规具有同等效力；其他说明不由本条赋予此效力 -/
inductive LegislativeDocument where
  | localRegulation | standingCommitteeInterpretation | otherExplanation
def localRegulationEffect : LegislativeDocument → Bool
  | .localRegulation | .standingCommitteeInterpretation => true
  | .otherExplanation => false
theorem standingInterpretationSharesRegulationEffect :
    localRegulationEffect .standingCommitteeInterpretation = localRegulationEffect .localRegulation := rfl
example : localRegulationEffect .standingCommitteeInterpretation = true := by decide
example : localRegulationEffect .otherExplanation = false := by decide

end LocalLaw.«甘肃省».«天水市».«天水市人民代表大会及其常务委员会立法条例»
