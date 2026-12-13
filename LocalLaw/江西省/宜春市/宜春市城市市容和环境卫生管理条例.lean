import Std

/- 《宜春市城市市容和环境卫生管理条例》
宜春市人民代表大会常务委员会 · 索引公布日 2023-12-15，施行日 2023-12-15
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市城市市容和环境卫生管理条例»

/- 原文
第三条　城市市容和环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与的原则。
-/

/- 市容环卫管理原则。管理遵循统一领导、分级负责、属地管理和公众参与 -/
def managementPrinciples (unified tiered territorial publicParticipation : Bool) : Bool :=
  unified && tiered && territorial && publicParticipation

theorem publicParticipationRequired (u t l : Bool) : managementPrinciples u t l false = false := by
  cases u <;> cases t <;> cases l <;> decide

example : managementPrinciples true true true true = true := by decide
example : managementPrinciples true true true false = false := by decide

end LocalLaw.«江西省».«宜春市».«宜春市城市市容和环境卫生管理条例»
