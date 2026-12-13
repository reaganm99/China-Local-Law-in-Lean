import Std

/- 《芜湖市养犬管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2020-11-27，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市养犬管理条例»

/- 原文
第二十一条　犬只收留所应当收留下列犬只：
（一）弃养犬只；
（二）无主犬只；
（三）没收的犬只。
-/

/- 犬只收留所的收留义务。弃养、无主、没收三种情形任一成立即负有收留义务 -/
def dogShelterRequired (abandoned ownerless confiscated : Bool) : Bool :=
  abandoned || ownerless || confiscated

theorem mustShelterOwnerlessDog (confiscated : Bool) :
    dogShelterRequired false true confiscated = true := by
  rfl

example : dogShelterRequired false false true = true := by decide
example : dogShelterRequired false false false = false := by decide

/- 原文
第三十六条　养犬管理相关部门及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处理。
-/

/- 养犬管理人员的责任处理。养犬管理部门或工作人员实施所列失职行为时，依法处理直接负责的主管人员或其他直接责任人员 -/
def dogAdministrationHandling (abuse neglect favoritism supervisor otherDirect : Bool) : Bool :=
  (abuse || neglect || favoritism) && (supervisor || otherDirect)

theorem directlyResponsiblePersonHandled (abuse neglect favoritism supervisor : Bool)
    (misconduct : (abuse || neglect || favoritism) = true) :
    dogAdministrationHandling abuse neglect favoritism supervisor true = true := by
  simp [dogAdministrationHandling, misconduct]

example : dogAdministrationHandling false true false false true = true := by decide
example : dogAdministrationHandling true false false false false = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市养犬管理条例»
