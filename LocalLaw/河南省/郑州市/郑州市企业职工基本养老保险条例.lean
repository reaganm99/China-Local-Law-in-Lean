import Std

/- 《郑州市企业职工基本养老保险条例》
郑州市人民代表大会常务委员会 · 索引公布日 2022-01-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市企业职工基本养老保险条例»

/- 原文
第十条　用人单位和参保人员缴纳的基本养老保险费，按照国家和省规定的比例分别记入统筹基金和个人账户，并按照国家和省规定计算利息。利息收入分别并入统筹基金和个人账户基金。
-/

/- 全文。缴纳基本养老保险费分别按规定比例归入统筹基金和个人账户，利息计入相应基金。 -/
def pensionBooking10 (contributions coveredPayer allocationsNationalProvincial interestCalculated interestBookedToMatchingFunds : Bool) : Bool := contributions && coveredPayer && allocationsNationalProvincial && interestCalculated && interestBookedToMatchingFunds
theorem pensionBooking10Positive : pensionBooking10 true true true true true = true := rfl
example : pensionBooking10 true true true true true = true := rfl
example : pensionBooking10 true true true true false = false := rfl

/- 原文
第十九条　基本养老保险基金的运营应当保证基金的保值增值，除按照国家和省规定的运营方式和转定期存款外，不得利用基金从事其他任何形式的投资行为。
基本养老保险基金运营的所得收益全部并入基本养老保险基金。
-/

/- 全文。基本养老保险基金只按规定方式运营或转定期，收益全部并入基金。 -/
def pensionOperation19 (basicPensionFund operation maintainsOrIncreases valueModeAllowed termDeposit earningsReturned : Bool) : Bool := basicPensionFund && operation && maintainsOrIncreases && (valueModeAllowed || termDeposit) && earningsReturned
theorem pensionOperation19Positive : pensionOperation19 true true true false true true = true := rfl
example : pensionOperation19 true true true false true true = true := rfl
example : pensionOperation19 true true true false false true = false := rfl

/- 原文
第二十二条　1994年12月31日前参加基本养老保险并按规定缴纳基本养老保险费的人员，从1995年1月1日起建立其基本养老保险个人账户；1995年1月1日以后缴纳基本养老保险费的人员，从本人缴费当月起建立其基本养老保险个人账户。
-/

/- 全文。1994-12-31前参保且按规定缴费者从1995-01-01建立个人账户，1995-01-01以后缴费者自缴费当月建立。 -/
def individualAccountMonth22 (insuredByLegacyCutoff contributionsCompliant : Bool)
    (contributionDate : Nat) : Option Nat :=
  if insuredByLegacyCutoff && contributionsCompliant then some 199501
  else if 19950101 ≤ contributionDate then some (contributionDate / 100)
  else none
theorem legacyPensionStart22 : individualAccountMonth22 true true 19941231 = some 199501 := by decide
example : individualAccountMonth22 false true 19950320 = some 199503 := by decide
example : individualAccountMonth22 false true 19941231 = none := by decide

/- 原文
第三十条　基本养老金由统筹养老金、个人账户养老金组成。
退休、退职人员有视同缴费年限的，其基本养老金由统筹养老金、个人账户养老金和过渡性养老金组成。
2007年6月30日前在本市统筹范围内参加基本养老保险、2007年1月1日以后退休、退职的人员，其视同缴费年限发生在1994年12月31日以前的，其基本养老金由统筹养老金、个人账户养老金、过渡性养老金和过渡性补贴组成。
-/

/- 全文。统筹与个人账户养老金为基础，视同缴费年限触发过渡性养老金；另外满足本市参保、退休退职日期及视同缴费日期三条件时加过渡性补贴。 -/
def pensionComponentCount30
    (withinMunicipalPool deemedPeriod : Bool) (insuredDate retiredDate deemedDate : Nat) : Nat :=
  2 + (if deemedPeriod then 1 else 0) +
    (if withinMunicipalPool && deemedPeriod &&
        decide (insuredDate ≤ 20070630 ∧ 20070101 ≤ retiredDate ∧ deemedDate ≤ 19941231)
     then 1 else 0)
theorem legacySupplement30 : pensionComponentCount30 true true 20070630 20070101 19941231 = 4 := by decide
example : pensionComponentCount30 true true 20070701 20070101 19941231 = 3 := by decide
example : pensionComponentCount30 true false 20070630 20070101 19941231 = 2 := by decide

end LocalLaw.«河南省».«郑州市».«郑州市企业职工基本养老保险条例»
