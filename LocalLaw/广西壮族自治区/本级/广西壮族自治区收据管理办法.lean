import Std

/- 《广西壮族自治区收据管理办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区收据管理办法»

/- 原文
第九条　收据领购实行分次限量领购和验旧领新制度。使用收据的单位再次领购收据时，应当出示《收据领购证》，并提交前一次使用收据的册数、号码、收取资金数额等有关情况，经原发放的财政部门审核，确定使用收据的单位收取的资金已按规定上缴国库或者同级财政专户后，方能领购新的收据。
-/

/- 收据再次领购的审核条件。再次领购须出示领购证、提交前次使用情况，并由原发放部门审核确认资金已按规定上缴国库或同级财政专户。 -/
def repeatPurchaseConditions (certificate priorUseDetails issuerReview treasury fiscalAccount : Bool) : Bool :=
  certificate && priorUseDetails && issuerReview && (treasury || fiscalAccount)

theorem repeatPurchaseRequiresFiscalAccountWithoutTreasury
    (certificate priorUseDetails issuerReview fiscalAccount : Bool)
    (h : repeatPurchaseConditions certificate priorUseDetails issuerReview false fiscalAccount = true) :
    fiscalAccount = true := by
  simp only [repeatPurchaseConditions, Bool.false_or, Bool.and_eq_true] at h
  exact h.2

example : repeatPurchaseConditions true true true false true = true := by decide
example : repeatPurchaseConditions true true false true false = false := by decide

/- 原文
第二十条　遗失收据的，应当及时登报声明作废，并自遗失之日起十五日内书面报告原发放的财政部门。
-/

/- 遗失收据后的声明及书面报告。及时登报声明作废，并在遗失之日起十五日内向原发放的财政部门提交书面报告。 -/
def lostReceiptDuties (promptNewspaperNotice writtenReportToIssuer : Bool) (daysSinceLoss : Nat) : Prop :=
  promptNewspaperNotice = true ∧ writtenReportToIssuer = true ∧ daysSinceLoss ≤ 15

theorem lostReceiptReportWithinFifteenDays (notice report : Bool) (days : Nat)
    (h : lostReceiptDuties notice report days) : days ≤ 15 :=
  h.2.2

example : lostReceiptDuties true true 15 := by simp [lostReceiptDuties]
example : ¬ lostReceiptDuties true true 16 := by simp [lostReceiptDuties]

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区收据管理办法»
