import Std

/- 《宁夏回族自治区家庭服务业条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2011-12-28，施行日 2012-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区家庭服务业条例»

/- 原文
第十五条　家庭服务经营者应当与家庭服务消费者订立家庭服务合同，家庭服务合同一般采用书面形式。家庭服务经营者提供一次性或者临时家庭服务的，也可以采用口头或者双方认可的其他形式订立合同。
家庭服务经营者在订立家庭服务合同时应当向家庭服务消费者说明家庭服务人员基本情况、服务价格、服务标准等信息。
-/

/- 第一款口头订立合同的例外。一次性或临时家庭服务可口头订立合同。 -/
def oralFormAllowed (oneTime temporary : Bool) : Bool :=
  oneTime || temporary

theorem temporaryServiceAllowsOralForm (oneTime : Bool) :
    oralFormAllowed oneTime true = true := by
  cases oneTime <;> rfl

example : oralFormAllowed true false = true := by decide
example : oralFormAllowed false false = false := by decide

/- 原文
第十九条　家庭服务经营者应当依法从事家庭服务经营活动，不得有下列行为：
（一）扣押家庭服务人员居民身份证或者其他证件；
（二）向家庭服务人员收取抵押金或者要求家庭服务人员提供担保；
（三）招用未满十六周岁或者不能提供合法有效身份证明的人员从事家庭服务工作。
-/

/- 第三项招用禁止条件。经营者不得招用未满十六周岁或不能提供合法有效身份证明的人员从事家庭服务。 -/
def hiringBarred (age : Nat) (validIdentification : Bool) : Bool :=
  decide (age < 16) || !validIdentification

theorem underSixteenBarsHiring (age : Nat) (validIdentification : Bool)
    (underage : age < 16) : hiringBarred age validIdentification = true := by
  simp [hiringBarred, underage]

example : hiringBarred 16 false = true := by decide
example : hiringBarred 16 true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区家庭服务业条例»
