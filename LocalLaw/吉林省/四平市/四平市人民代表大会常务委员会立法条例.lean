import Std

/- 《四平市人民代表大会常务委员会立法条例》
四平市人民代表大会常务委员会 · 索引公布日 2016-07-29，施行日 2016-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
-/

namespace LocalLaw.«吉林省».«四平市».«四平市人民代表大会常务委员会立法条例»

/- 原文
第三十八条　地方性法规应当自公布之日起三十日后施行；但是，公布后不立即施行将有碍地方性法规施行的，可以自公布之日起施行。
-/

/- 地方性法规的公布与施行。通常施行日为公布三十日后。若公布后不立即施行将有碍法规施行，也可在公布当日施行。 -/
def effectiveDayAllowed (delayImpairs : Bool) (daysAfterPublication : Nat) : Prop :=
  daysAfterPublication = 30 ∨ (delayImpairs = true ∧ daysAfterPublication = 0)

theorem effectiveDayWhenDelayImpairs (daysAfterPublication : Nat) :
    effectiveDayAllowed true daysAfterPublication ↔
      daysAfterPublication = 0 ∨ daysAfterPublication = 30 := by
  simp [effectiveDayAllowed, or_comm]

example : effectiveDayAllowed true 0 := by
  unfold effectiveDayAllowed
  decide

example : ¬ effectiveDayAllowed false 0 := by
  unfold effectiveDayAllowed
  decide

example : ¬ effectiveDayAllowed true 15 := by
  unfold effectiveDayAllowed
  decide

example : effectiveDayAllowed false 30 := by
  unfold effectiveDayAllowed
  decide

end LocalLaw.«吉林省».«四平市».«四平市人民代表大会常务委员会立法条例»


/- 《四平市人民代表大会常务委员会立法条例》
四平市人民代表大会常务委员会 · 索引公布日 2016-07-29，施行日 2016-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
-/

namespace LocalLaw.«吉林省».«四平市».«四平市人民代表大会常务委员会立法条例».Extra3

/- 原文
第三条　制定地方性法规仅限于本市城乡建设与管理、环境保护、历史文化保护等方面的事项。
-/

/- 本市地方性法规的事项范围。城乡建设与管理、环境保护、历史文化保护及依法属于等字所及范围的本市事项，满足本条事项范围条件 -/
inductive LegislativeSubject where
  | urbanRuralConstructionAndManagement | environmentalProtection
  | historicalCulturalProtection | comparableMatter | outsideScope

def article3_topicWithinScope (concernsSiping : Bool) (subject : LegislativeSubject) : Bool :=
  concernsSiping && (match subject with
    | .outsideScope => false
    | _ => true)

theorem article3_localHeritageWithinScope :
    article3_topicWithinScope true .historicalCulturalProtection = true ∧
    article3_topicWithinScope false .historicalCulturalProtection = false := by decide

example : article3_topicWithinScope true .environmentalProtection = true := by decide
example : article3_topicWithinScope true .outsideScope = false := by decide

/- 原文
第二十一条　常务委员会会议审议法规案，主要审议法规草案是否同宪法、法律、行政法规和本省地方性法规相抵触，是否符合本市具体情况和实际需要，具体规定是否适当可行，体例、结构是否科学以及用语是否准确、规范等。
-/

/- 常务委员会会议审议法规案。把上位法及省地方性法规冲突、本市情况和需要、规定适当可行、体例结构及用语列为主要审议事项 -/
inductive DraftReviewItem where
  | constitution | nationalLaw | administrativeRegulation | provincialLocalRegulation
  | localCircumstances | actualNeeds | appropriateness | feasibility
  | draftingForm | structure | wordingAccuracy | wordingStandardization
  deriving DecidableEq

def article21_mainReviewItems : List DraftReviewItem :=
  [.constitution, .nationalLaw, .administrativeRegulation, .provincialLocalRegulation,
   .localCircumstances, .actualNeeds, .appropriateness, .feasibility,
   .draftingForm, .structure, .wordingAccuracy, .wordingStandardization]

def article21_coversMainReview (reviewed : List DraftReviewItem) : Bool :=
  article21_mainReviewItems.all (fun item => reviewed.contains item)

theorem article21_provincialConflictReviewRequired (reviewed : List DraftReviewItem)
    (complete : article21_coversMainReview reviewed = true) :
    reviewed.contains .provincialLocalRegulation = true :=
  List.all_eq_true.mp complete _ (by decide)

example : article21_coversMainReview article21_mainReviewItems = true := by decide
example : article21_coversMainReview
    (article21_mainReviewItems.filter (· != .provincialLocalRegulation)) = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市人民代表大会常务委员会立法条例».Extra3
