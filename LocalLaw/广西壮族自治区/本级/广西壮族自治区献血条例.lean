import Std

/- 《广西壮族自治区献血条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2016-11-30，施行日 2016-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区献血条例»

/- 原文
第十八条　无偿献血的公民临床用血时，免交血液的采集、储存、分离、检验等费用。
无偿献血者的配偶和直系亲属临床用血时，自最近一次献血时起五年内可以按献血总量的两倍免交前款规定的费用，终生按献血总量等量免交前款规定的费用。
前两款规定的用血者在用血后，凭《无偿献血证》、居民身份证、用血结算单及能证明用血人与献血人之间关系的证件由原采血血站报销用血费用。
-/

/- 无偿献血者配偶和直系亲属的临床用血费用。五年内用血按献血总量两倍计算免交限额，终生按等量计算。五年内由布尔参数表示。 -/
def familyFeeCap (donated : Nat) (withinFiveYears : Bool) : Nat :=
  if withinFiveYears then donated * 2 else donated

theorem familyFeeCap_withinFiveYears (donated : Nat) :
    familyFeeCap donated true = familyFeeCap donated false * 2 := rfl

example : familyFeeCap 400 true = 800 := rfl
example : familyFeeCap 400 false < 800 := by decide

/- 原文
第二十三条　违反本条例规定，伪造、涂改、出租或者转让无偿献血证书的，由县级以上人民政府卫生行政部门处以五百元以上五千元以下罚款。
-/

/- 无偿献血证书违法行为的罚款金额。伪造、涂改、出租或者转让证书的罚款为五百元以上、五千元以下。 -/
def certificateFineInRange (yuan : Nat) : Prop :=
  500 ≤ yuan ∧ yuan ≤ 5000

theorem certificateFine_rejectsOutside (yuan : Nat)
    (outside : yuan < 500 ∨ 5000 < yuan) : ¬ certificateFineInRange yuan := by
  intro fine
  rcases outside with tooLow | tooHigh
  · exact (Nat.not_lt_of_ge fine.1) tooLow
  · exact (Nat.not_lt_of_ge fine.2) tooHigh

example : certificateFineInRange 500 := by unfold certificateFineInRange; decide
example : ¬ certificateFineInRange 5001 := by unfold certificateFineInRange; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区献血条例»
