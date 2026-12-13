import Std

/- 《赣州市燃气管理条例》
赣州市人民代表大会常务委员会 · 索引公布日 2021-06-11，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市燃气管理条例»

/- 原文
第二十一条　车用燃气经营者除遵守本条例第十六条规定外，还应当遵守以下规定：
（一）制定安全操作规程，指导用户遵守安全规定；
（二）不得向无压力容器使用证或者与使用证登记信息不一致的汽车储气瓶加气；
（三）不得向机动车储气瓶以外的其他气瓶或者装置加气。
-/

/- 车用燃气经营者的附加义务及加气对象限制。在第十六条规定之外，核对经营者是否制定安全操作规程并指导用户遵守安全规定；提供加气服务时，仅限持有压力容器使用证且与登记信息一致的机动车储气瓶。 -/
def article21Compliant (hasProcedure guidesUsers suppliesGas vehicleCylinder hasCertificate registrationMatches : Bool) : Bool :=
  hasProcedure && guidesUsers && (!suppliesGas || (vehicleCylinder && hasCertificate && registrationMatches))

theorem article21_refueling_requires_documented_vehicle_cylinder
    (hasProcedure guidesUsers vehicleCylinder hasCertificate registrationMatches : Bool)
    (h : article21Compliant hasProcedure guidesUsers true vehicleCylinder hasCertificate registrationMatches = true) :
    hasProcedure = true ∧ guidesUsers = true ∧ vehicleCylinder = true ∧
      hasCertificate = true ∧ registrationMatches = true := by
  cases hasProcedure <;> cases guidesUsers <;> cases vehicleCylinder <;>
    cases hasCertificate <;> cases registrationMatches <;> simp_all [article21Compliant]

example : article21Compliant true true true true true true = true := by decide
example : article21Compliant true true true true false true = false := by decide
example : article21Compliant true true true true true false = false := by decide
example : article21Compliant true true true false true true = false := by decide
example : article21Compliant true false false true true true = false := by decide
example : article21Compliant false true false true true true = false := by decide
example : article21Compliant true true false false false false = true := by decide

end LocalLaw.«江西省».«赣州市».«赣州市燃气管理条例»
