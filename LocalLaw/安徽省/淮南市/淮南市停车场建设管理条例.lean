import Std

/- 《淮南市停车场建设管理条例》
淮南市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市停车场建设管理条例»

/- 原文
第四条　停车场的建设管理遵循政府主导、统筹规划、市场主体、社会参与、便民高效的原则。
-/

/- 停车场建设管理原则。以政府主导、统筹规划、市场主体、社会参与和便民高效作为合取条件 -/
def parkingPrinciples (governmentLed coordinated marketBased publicParticipation convenientEfficient : Bool) : Bool :=
  governmentLed && coordinated && marketBased && publicParticipation && convenientEfficient

theorem parkingPrinciplesAccepts : parkingPrinciples true true true true true = true := by decide

example : parkingPrinciples true true true true true = true := by decide
example : parkingPrinciples true true true false true = false := by decide

end LocalLaw.«安徽省».«淮南市».«淮南市停车场建设管理条例»
