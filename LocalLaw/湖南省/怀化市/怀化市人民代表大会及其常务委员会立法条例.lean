import Std

/- 《怀化市人民代表大会及其常务委员会立法条例》
怀化市人民代表大会 · 索引公布日 2018-04-18，施行日 2018-04-18
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市人民代表大会及其常务委员会立法条例»

/- 原文
第四条　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会制定。
市人民代表大会常务委员会制定除应当由市人民代表大会制定的地方性法规以外的其他地方性法规;在市人民代表大会闭会期间，可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 常委会部分补充修改市人大制定的地方性法规。市人大闭会时可作部分补充修改，且不得抵触该法规基本原则。 -/
def permitsPartialChange (assemblyInRecess conflictsWithPrinciples : Bool) : Bool :=
  assemblyInRecess && !conflictsWithPrinciples
theorem conflictBarsPartialChange (assemblyInRecess : Bool) :
    permitsPartialChange assemblyInRecess true = false := by
  cases assemblyInRecess <;> decide
example : permitsPartialChange true false = true := by decide
example : permitsPartialChange false false = false := by decide

end LocalLaw.«湖南省».«怀化市».«怀化市人民代表大会及其常务委员会立法条例»


/- 《怀化市人民代表大会及其常务委员会立法条例》
怀化市人民代表大会 · 索引公布日 2018-04-18，施行日 2018-04-18
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市人民代表大会及其常务委员会立法条例».Extra20

/- 原文
第二十条　常务委员会会议审议地方性法规案，主要审议地方性法规草案是否与宪法、法律、行政法规和省本级地方性法规相抵触，是否符合本市实际。
-/

/- 常委会会议主要审议事项。审议草案是否与宪法、法律、行政法规和省本级地方性法规相抵触，以及是否符合本市实际 -/
structure DraftReview where
  conflictsWithConstitution : Bool
  conflictsWithNationalLaw : Bool
  conflictsWithAdministrativeRegulation : Bool
  conflictsWithProvinceLevelLocalRegulation : Bool
  fitsCityCircumstances : Bool

def favorableFindingsOnPrincipalQuestions (draft : DraftReview) : Prop :=
  draft.conflictsWithConstitution = false ∧
  draft.conflictsWithNationalLaw = false ∧
  draft.conflictsWithAdministrativeRegulation = false ∧
  draft.conflictsWithProvinceLevelLocalRegulation = false ∧
  draft.fitsCityCircumstances = true

theorem provincialConflictPreventsFavorableFindings {draft : DraftReview}
    (conflict : draft.conflictsWithProvinceLevelLocalRegulation = true) :
    ¬ favorableFindingsOnPrincipalQuestions draft := by
  intro h
  have impossible : true = false := conflict.symm.trans h.2.2.2.1
  contradiction

example : favorableFindingsOnPrincipalQuestions ⟨false, false, false, false, true⟩ := by
  unfold favorableFindingsOnPrincipalQuestions
  decide
example : ¬ favorableFindingsOnPrincipalQuestions ⟨false, false, false, true, true⟩ :=
  provincialConflictPreventsFavorableFindings rfl
example : ¬ favorableFindingsOnPrincipalQuestions ⟨false, false, false, false, false⟩ := by
  unfold favorableFindingsOnPrincipalQuestions
  decide

end LocalLaw.«湖南省».«怀化市».«怀化市人民代表大会及其常务委员会立法条例».Extra20
