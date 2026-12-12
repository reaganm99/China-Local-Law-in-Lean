import Std

/- 《宁夏回族自治区人民调解条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36ce37586424
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民调解条例»

/- 原文
第二十三条　人民调解委员会不得受理下列纠纷：
（一）法律、法规规定由专门机关管辖处理的；
（二）法律、法规禁止采用人民调解方式解决的；
（三）仲裁机构、行政机关、司法机关已经受理或者处理，且未告知人民调解委员会进行调解的。
-/

/- 人民调解委员会的纠纷受理。专属管辖、禁止人民调解、其他机关已受理或处理且未告知进行调解，均构成不予受理事由。 -/
def disputeAcceptanceBar (reserved prohibited handled notified : Bool) : Bool :=
  reserved || prohibited || (handled && !notified)

theorem noticeRemovesPriorHandlingBar (reserved prohibited : Bool) :
    disputeAcceptanceBar reserved prohibited true true = (reserved || prohibited) := by
  cases reserved <;> cases prohibited <;> rfl

example : disputeAcceptanceBar false false true false = true := by decide
example : disputeAcceptanceBar false false true true = false := by decide

/- 原文
第二十六条　人民调解员有下列情形之一的，应当自行回避，当事人有权以口头或者书面方式申请回避：
（一）是纠纷当事人的；
（二）与纠纷当事人有利害关系的；
（三）与纠纷当事人有其他关系，可能影响对纠纷公正调解的。
-/

/- 人民调解员回避。调解员是当事人、与当事人有利害关系，或者存在可能影响公正调解的其他关系时，应自行回避。 -/
def mediatorMustRecuse (isParty hasInterest otherRelationship impartialityRisk : Bool) : Bool :=
  isParty || hasInterest || (otherRelationship && impartialityRisk)

theorem otherRelationshipNeedsImpartialityRisk (otherRelationship : Bool) :
    mediatorMustRecuse false false otherRelationship false = false := by
  cases otherRelationship <;> rfl

example : mediatorMustRecuse false false true true = true := by decide
example : mediatorMustRecuse false false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区人民调解条例»
