import Std

/- 《锦州市畜禽养殖污染防治条例》
锦州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市畜禽养殖污染防治条例»

/- 原文
第九条　畜禽养殖专业户、散养户可以自行或者委托第三方对畜禽养殖废弃物进行无害化处理和资源化利用。
受委托对畜禽养殖废弃物代为无害化处理和资源化利用的第三方应当具有相应的处理设施和能力，污染物排放应当符合标准和要求。
-/

/- 养殖专业户、散养户及受托第三方。养殖户可以自行处理利用废弃物，也可委托第三方；受托方须具备相应设施和能力，排放须符合标准和要求。 -/
def wasteHandlingMeetsArticle9
    (delegated appropriateFacility capable dischargeCompliant : Bool) : Bool :=
  !delegated || (appropriateFacility && capable && dischargeCompliant)

theorem delegatedWasteHandlingRejectsNoncompliantDischarge (facility capable : Bool) :
    wasteHandlingMeetsArticle9 true facility capable false = false := by
  cases facility <;> cases capable <;> decide

example : wasteHandlingMeetsArticle9 true true true true = true := by decide
example : wasteHandlingMeetsArticle9 true true false true = false := by decide
example : wasteHandlingMeetsArticle9 false false false false = true := by decide

/- 原文
第十三条　鼓励和逐步推行养殖专业户、散养户建立粪污处理和利用台账，及时准确记录有关信息。
-/

/- 养殖专业户、散养户的粪污处理和利用台账。鼓励并逐步推行建立台账，及时、准确记录有关信息。 -/
def reachesEncouragedLedgerTarget (hasLedger timely accurate : Bool) : Bool :=
  hasLedger && timely && accurate

theorem inaccurateRecordsFailLedgerTarget (timely : Bool) :
    reachesEncouragedLedgerTarget true timely false = false := by
  cases timely <;> decide

example : reachesEncouragedLedgerTarget true true true = true := by decide
example : reachesEncouragedLedgerTarget true false true = false := by decide

/- 原文
第二十条　本条例所称的养殖专业户是指达到辽宁省人民政府确定的畜禽养殖规模的养殖户；散养户是指畜禽养殖规模在养殖专业户以下的养殖户。
-/

/- 养殖专业户和散养户的规模界定。以辽宁省人民政府确定的畜禽养殖规模为阈值，达到阈值为养殖专业户，低于阈值为散养户。 -/
inductive FarmHouseholdKind where
  | professional
  | smallholder
  deriving DecidableEq

def farmHouseholdKind (farmSize provincialThreshold : Nat) : FarmHouseholdKind :=
  if provincialThreshold ≤ farmSize then .professional else .smallholder

theorem thresholdSizeClassifiesAsProfessional (provincialThreshold : Nat) :
    farmHouseholdKind provincialThreshold provincialThreshold = .professional := by
  simp [farmHouseholdKind]

example : farmHouseholdKind 51 50 = .professional := by
  unfold farmHouseholdKind
  decide
example : farmHouseholdKind 49 50 = .smallholder := by
  unfold farmHouseholdKind
  decide

end LocalLaw.«辽宁省».«锦州市».«锦州市畜禽养殖污染防治条例»


/- 《锦州市畜禽养殖污染防治条例》
锦州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
-/

namespace LocalLaw.«辽宁省».«锦州市».«锦州市畜禽养殖污染防治条例».Extra16

/- 原文
第十六条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当依法进行处理，不得随意处置。
-/

/- 病害畜禽养殖废弃物处置义务。所列病害畜禽养殖废弃物以及属于同类的其他废弃物，应当依法处理，不得随意处置。 -/
inductive LivestockWaste where
  | infectedAnimal | infectedAnimalExcreta | infectedAnimalProduct
  | carcassDeadFromDisease | carcassUnknownCause | otherDiseasedWaste | other

def coveredWaste : LivestockWaste → Bool
  | .other => false
  | _ => true

def article16Satisfied (waste : LivestockWaste)
    (handledAccordingToLaw arbitrarilyDisposed : Bool) : Bool :=
  !coveredWaste waste || (handledAccordingToLaw && !arbitrarilyDisposed)

theorem arbitraryDisposalFails (waste : LivestockWaste)
    (covered : coveredWaste waste = true) :
    article16Satisfied waste true true = false := by
  simp [article16Satisfied, covered]

example : article16Satisfied .carcassUnknownCause true false = true := by decide
example : article16Satisfied .infectedAnimalProduct true true = false := by decide
example : article16Satisfied .otherDiseasedWaste false false = false := by decide
example : article16Satisfied .other false false = true := by decide

end LocalLaw.«辽宁省».«锦州市».«锦州市畜禽养殖污染防治条例».Extra16
