import Std

/- 《吉林市房屋权属登记条例》
吉林市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c3684e0447
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市房屋权属登记条例»

/- 原文
第四十四条　人民法院预查封法律规定范围内、尚未进行权属登记的房屋，登记机关应当办理预查封登记。
人民法院办理房屋预查封登记，除法律文书外，还应当依法向登记机关提供准确的预查封房屋的有关资料。
-/

/- 房屋预查封登记。人民法院预查封法定范围内、尚未登记权属的房屋，登记机关应办理预查封登记。 -/
def advanceSeizureRegistrationRequired (courtAdvanceSeized inLegalScope registered : Bool) :
    Bool :=
  courtAdvanceSeized && inLegalScope && !registered

theorem existingTitleExcludesAdvanceSeizureRegistration (courtAdvanceSeized inLegalScope : Bool) :
    advanceSeizureRegistrationRequired courtAdvanceSeized inLegalScope true = false := by
  simp [advanceSeizureRegistrationRequired]

example : advanceSeizureRegistrationRequired true true false = true := rfl
example : advanceSeizureRegistrationRequired true true true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市房屋权属登记条例»


/- 《吉林市房屋权属登记条例》
吉林市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127c3684e0447
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市房屋权属登记条例».Extra7

/- 原文
第七条　房屋权属登记按照权属范围以幢、套（间）以及有权属界线的部分为基本单位进行。
-/

/- 登记的基本单位。按权属范围以幢、套间及有权属界线的部分为基本单位。 -/
inductive BuildingUnit where
  | wholeBuilding | apartmentOrRoom | part
def validRegistrationUnit (unit : BuildingUnit) (withinTitleScope hasTitleBoundary : Bool) : Bool :=
  withinTitleScope && match unit with
  | .wholeBuilding | .apartmentOrRoom => true
  | .part => hasTitleBoundary
theorem partRegistrationRequiresBoundary (withinTitleScope hasTitleBoundary : Bool) :
    validRegistrationUnit .part withinTitleScope hasTitleBoundary = true ↔
      withinTitleScope = true ∧ hasTitleBoundary = true := by
  simp [validRegistrationUnit, Bool.and_eq_true]
example : validRegistrationUnit .apartmentOrRoom true false = true := by decide
example : validRegistrationUnit .part true false = false := by decide

/- 原文
第八条　房屋权属登记分为：初始登记、转移登记、变更登记、他项权利登记、注销登记以及其他登记。
-/

/- 房屋权属登记类型。分类包括初始、转移、变更、他项权利、注销以及其他登记。 -/
inductive TitleRegistrationAction where
  | establishesTitle | transfersTitle | changesTitle | registersEncumbrance | cancelsTitle | other
inductive TitleRegistrationCategory where
  | initial | transfer | alteration | encumbrance | cancellation | other
  deriving DecidableEq
def titleRegistrationCategory : TitleRegistrationAction → TitleRegistrationCategory
  | .establishesTitle => .initial
  | .transfersTitle => .transfer
  | .changesTitle => .alteration
  | .registersEncumbrance => .encumbrance
  | .cancelsTitle => .cancellation
  | .other => .other
theorem titleRegistrationClassification :
    titleRegistrationCategory .registersEncumbrance = .encumbrance ∧
    titleRegistrationCategory .cancelsTitle = .cancellation := by decide
example : titleRegistrationCategory .establishesTitle = .initial := by decide
example : titleRegistrationCategory .cancelsTitle ≠ .transfer := by decide

/- 原文
第二十五条　尚未办理初始登记的房屋，一般不予办理转移登记、变更登记、他项权利登记、注销登记以及其他登记。
-/

/- 先行初始登记原则。尚未办初始登记，一般不办其他五类登记。 -/
inductive RegistrationRequest where
  | initial | transfer | variation | encumbrance | cancellation | other
  deriving DecidableEq
def blockedByMissingInitialTitle (request : RegistrationRequest) (initialCompleted : Bool) : Bool :=
  (request != .initial) && !initialCompleted
theorem defaultTitleTransferBlockIff (initialCompleted : Bool) :
    blockedByMissingInitialTitle .transfer initialCompleted = true ↔ initialCompleted = false := by
  cases initialCompleted <;> decide
example : blockedByMissingInitialTitle .cancellation false = true := by decide
example : blockedByMissingInitialTitle .initial false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市房屋权属登记条例».Extra7
