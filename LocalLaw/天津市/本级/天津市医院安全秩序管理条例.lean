import Std

/- 《天津市医院安全秩序管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2017-01-09，施行日 2017-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
-/

namespace LocalLaw.«天津市».«天津市医院安全秩序管理条例»

/- 原文
第十七条　医院应当在显要位置设置就医流程指导图和导诊标识，提供导诊服务，方便患者就诊。当候诊患者过多、等候时间过长时，医院应当采取措施及时疏导。
-/

/- 末句所列候诊疏导义务。医院在候诊患者过多且等候时间过长时，应当采取措施及时疏导。两个条件的事实判断均作为输入。 -/
def waitingAreaGuidanceRequired (tooManyWaiting waitTooLong : Bool) : Bool :=
  tooManyWaiting && waitTooLong

theorem waitingTimeConditionIsNecessary (tooManyWaiting : Bool) :
    waitingAreaGuidanceRequired tooManyWaiting false = false := by
  cases tooManyWaiting <;> decide

example : waitingAreaGuidanceRequired true true = true := by decide
example : waitingAreaGuidanceRequired false true = false := by decide
example : waitingAreaGuidanceRequired true false = false := by decide

end LocalLaw.«天津市».«天津市医院安全秩序管理条例»
