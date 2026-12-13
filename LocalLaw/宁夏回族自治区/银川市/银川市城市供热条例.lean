import Std

/- 《银川市城市供热条例》
银川市人民代表大会常务委员会 · 索引公布日 2010-10-18，施行日 2010-10-18
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市城市供热条例»

/- 原文
第四十条　热用户违反供用热合同约定，逾期不交纳采暖费的，供热单位应当督促其限期交纳，逾期仍不交纳的，从逾期之日起，可按欠费总额收取每日万分之五的滞纳金，但不得超过本金。
-/

/- 全文。违反合同逾期不交费应催交；限期仍不交，可自逾期日起按日万分之五计收，最多本金。 -/
def maximumLateFee40 (breachedContract unpaidAfterDemand : Bool) (principal overdueDays : Nat) : Nat :=
  if breachedContract && unpaidAfterDemand then min principal (principal * overdueDays * 5 / 10000)
  else 0
theorem heatLateFeeDaily40 : maximumLateFee40 true true 10000 1 = 5 := by decide
example : maximumLateFee40 true true 10000 2100 = 10000 := by decide
example : maximumLateFee40 true false 10000 1 = 0 := by decide

/- 原文
第四十四条　本条例自2005年9月1起施行。
PAGE
-/

/- 施行日。原文为“2005年9月1起”，末位数字后缺“日”字，须先确认该数字确指日数。本分支仅在此前提下检查起算门槛，不推定修订文本的生效时间。 -/
def commencedFromArchivedDate44 (dayConfirmed : Bool) (date : Nat) : Option Bool :=
  if dayConfirmed then some (decide (20050901 ≤ date)) else none
theorem heatDateStart44 : commencedFromArchivedDate44 true 20050901 = some true := by decide
example : commencedFromArchivedDate44 true 20050902 = some true := by decide
example : commencedFromArchivedDate44 true 20050831 = some false := by decide
example : commencedFromArchivedDate44 false 20050901 = none := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市城市供热条例»
