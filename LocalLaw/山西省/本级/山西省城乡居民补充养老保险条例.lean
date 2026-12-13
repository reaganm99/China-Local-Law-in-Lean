import Std

/- 《山西省城乡居民补充养老保险条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
-/

namespace LocalLaw.«山西省».«本级».«山西省城乡居民补充养老保险条例»

/- 原文
第七条　对无子女或者子女无赡养能力，且未纳入低保、特困人员救助范围的六十五周岁以上的低收入参保人，省人民政府应当提高其待遇补贴，保障年收入在政府发布的低收入标准之上。
-/

/- 特定低收入参保人的待遇补贴。六十五周岁以上且未纳入低保、特困人员救助范围的低收入参保人，须无子女或子女无赡养能力，方触发提高待遇补贴的义务 -/
def mustRaiseBenefitSubsidy (age : Nat) (lowIncomeInsured hasChildren
    childrenCanSupport inMinimumIncomeAssistance inHardshipAssistance : Bool) : Bool :=
  decide (65 ≤ age) && lowIncomeInsured && (!hasChildren || !childrenCanSupport) &&
    !inMinimumIncomeAssistance && !inHardshipAssistance

theorem age65QualifiesOnlyOutsideBothAssistancePrograms (minimumIncome hardship : Bool) :
    mustRaiseBenefitSubsidy 65 true true false minimumIncome hardship =
      (!minimumIncome && !hardship) := by
  cases minimumIncome <;> cases hardship <;> rfl

example : mustRaiseBenefitSubsidy 65 true false false false false = true := rfl
example : mustRaiseBenefitSubsidy 64 true false false false false = false := rfl
example : mustRaiseBenefitSubsidy 70 true true true false false = false := rfl
example : mustRaiseBenefitSubsidy 70 true true false true false = false := rfl

/- 原文
第十七条　参保人在领取保险待遇期间死亡的，保险待遇从次月起停止支付。
参保人个人账户余额可以依法继承。
-/

/- 待遇领取期间死亡后的支付。参保人在领取期间死亡时，死亡次月起停止支付。月份以连续月序号表示 -/
def mustStopPayments (diedWhileReceiving : Bool) (deathMonth paymentMonth : Nat) : Bool :=
  diedWhileReceiving && decide (deathMonth + 1 ≤ paymentMonth)

theorem cessationStartsMonthAfterDeath (deathMonth : Nat) :
    mustStopPayments true deathMonth deathMonth = false ∧
    mustStopPayments true deathMonth (deathMonth + 1) = true := by
  simp [mustStopPayments, Nat.not_succ_le_self]

example : mustStopPayments true 12 13 = true := rfl
example : mustStopPayments true 12 12 = false := rfl
example : mustStopPayments false 12 13 = false := rfl

end LocalLaw.«山西省».«本级».«山西省城乡居民补充养老保险条例»
