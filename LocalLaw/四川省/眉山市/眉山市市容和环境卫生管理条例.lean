import Std

/- 《眉山市市容和环境卫生管理条例》
眉山市人民代表大会常务委员会 · 索引公布日 2018-12-12，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市市容和环境卫生管理条例»

/- 原文
第三十八条　市、区县人民政府应当依法划定禁止露天烧烤食品的区域和时段并向社会公布。
-/

/- 市、区县人民政府划定与公布职责。禁露天烧烤决定须依法划定区域和时段，并向社会公布 -/
def barbecueDesignationComplete (lawful areaSet hoursSet published : Bool) : Bool :=
  lawful && areaSet && hoursSet && published

theorem barbecueDesignationRequiresPublication (lawful areaSet hoursSet : Bool) :
    barbecueDesignationComplete lawful areaSet hoursSet false = false := by
  simp [barbecueDesignationComplete]

example : barbecueDesignationComplete true true true true = true := by decide
example : barbecueDesignationComplete true true false true = false := by decide

/- 原文
第六十六条　负有市容和环境卫生管理职责的部门及其工作人员在执行公务中有违法违纪行为的，由有权机关进行调查，对负有责任的主管人员和直接责任人依法给予处理，构成犯罪的依法追究刑事责任。
-/

/- 履行市容环卫管理职责时的违法违纪处理。由有权机关调查，依法处理负有责任的主管人员与直接责任人，构成犯罪时依法追究刑事责任 -/
def officialMisconductDuties
    (onOfficialDuty misconduct responsibleSupervisor directResponsibility crime : Bool) :
    Bool × Bool × Bool × Bool :=
  let applies := onOfficialDuty && misconduct
  (applies, applies && responsibleSupervisor, applies && directResponsibility, applies && crime)

theorem officialMisconductNoncriminalDuties
    (responsibleSupervisor directResponsibility : Bool) :
    officialMisconductDuties true true responsibleSupervisor directResponsibility false =
      (true, responsibleSupervisor, directResponsibility, false) := by
  simp [officialMisconductDuties]

example : officialMisconductDuties true true true true true = (true, true, true, true) := by decide
example : officialMisconductDuties false true true true true = (false, false, false, false) := by decide

end LocalLaw.«四川省».«眉山市».«眉山市市容和环境卫生管理条例»
