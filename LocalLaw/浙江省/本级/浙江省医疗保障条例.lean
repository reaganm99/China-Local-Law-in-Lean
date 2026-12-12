import Std

/- 《浙江省医疗保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
-/

namespace LocalLaw.«浙江省».«本级».«浙江省医疗保障条例»

/- 原文
第三十条　参保人员失业期间享受失业保险待遇的，其职工基本医疗保险费由失业保险基金支付，本人不缴纳。
享受失业保险待遇期满或者失业后不享受失业保险待遇的失业人员，可以作为灵活就业人员由其本人连续缴纳职工基本医疗保险费，并按照规定享受职工基本医疗保险待遇。
失业人员中断缴纳职工基本医疗保险费后，再以灵活就业人员缴纳职工基本医疗保险费的，自缴费月起的第三个自然月开始享受职工基本医疗保险待遇。
-/

/- 失业期间职工基本医疗保险费的承担及中断后重新缴费时的待遇起算。享受失业保险待遇期间由失业保险基金支付，本人不缴纳。中断后以灵活就业人员身份重新缴费的，缴费月计为第一个自然月。 -/
def unemploymentFundPays (receivesUnemploymentBenefits : Bool) : Bool :=
  receivesUnemploymentBenefits

def unemployedWorkerExemptFromPayment (receivesUnemploymentBenefits : Bool) : Bool :=
  receivesUnemploymentBenefits

def workerCoverageAfterRestart (paymentMonth queryMonth : Nat) : Bool :=
  decide (paymentMonth + 2 ≤ queryMonth)

theorem unemploymentPremiumAndRestart (paymentMonth : Nat) :
    unemploymentFundPays true = true ∧
    unemployedWorkerExemptFromPayment true = true ∧
    workerCoverageAfterRestart paymentMonth paymentMonth = false ∧
    workerCoverageAfterRestart paymentMonth (paymentMonth + 1) = false := by
  simp [unemploymentFundPays, unemployedWorkerExemptFromPayment, workerCoverageAfterRestart] <;> omega

example : workerCoverageAfterRestart 11 13 = true := rfl
example : workerCoverageAfterRestart 11 12 = false := rfl

/- 原文
第三十一条　城乡居民基本医疗保险参保人员按时缴纳保险费的，自每年1月1日起开始享受当年度城乡居民基本医疗保险待遇。
城乡居民基本医疗保险参保人员未按时缴纳保险费的，可以在当年补缴其全年个人缴费部分，并自缴费月起的第三个自然月开始享受城乡居民基本医疗保险待遇。
-/

/- 城乡居民基本医疗保险按时缴费和当年补缴后的待遇起算。按时缴费的，自待遇年度一月一日起享受待遇；未按时缴费而在当年补缴全年个人部分的，缴费月计为第一个自然月，第三个自然月起享受待遇。月份使用连续序号。 -/
def residentCoverageStarted
    (paidOnTime fullPersonalSharePaidWithinYear : Bool)
    (january paymentMonth queryMonth : Nat) : Bool :=
  if paidOnTime then decide (january ≤ queryMonth)
  else fullPersonalSharePaidWithinYear && decide (paymentMonth + 2 ≤ queryMonth)

theorem noResidentCoverageWithoutQualifyingPayment (january paymentMonth queryMonth : Nat) :
    residentCoverageStarted false false january paymentMonth queryMonth = false := rfl

example : residentCoverageStarted true false 12 0 12 = true := rfl
example : residentCoverageStarted false true 12 23 24 = false := rfl
example : residentCoverageStarted false true 12 23 25 = true := rfl

end LocalLaw.«浙江省».«本级».«浙江省医疗保障条例»
