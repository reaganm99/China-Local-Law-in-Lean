import Std

/- 《长治市大气污染防治条例》
长治市人民代表大会常务委员会 · 索引公布日 2019-01-30，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
-/

namespace LocalLaw.«山西省».«长治市».«长治市大气污染防治条例»

/- 原文
第二十七条　市政河道以及河道沿线、公共用地的裸露地面以及其他城镇裸露地面，应当由下列单位或者个人采取绿化、硬化、遮盖或者透水铺装等方法防治扬尘污染:
（一）国有土地由使用人或者管理人负责;
（二）没有使用人或者管理人的国有土地，由市、县（区）人民政府确定的部门负责;
（三）城市建成区内的集体土地，由所有人或者使用人负责。
-/

/- 国有土地城镇裸露地面责任主体。有使用人或者管理人时由其负责，二者均无时由市、县（区）人民政府确定的部门负责 -/
def governmentDesignatedDepartmentResponsible (hasUser hasManager : Bool) : Bool :=
  !hasUser && !hasManager

theorem department_fallback_without_manager (hasManager : Bool) :
    governmentDesignatedDepartmentResponsible false hasManager = !hasManager := rfl

example : governmentDesignatedDepartmentResponsible false false = true := rfl
example : governmentDesignatedDepartmentResponsible false true = false := rfl

/- 原文
第二十八条　在用机动车排放实行定期检验制度。机动车排放污染物检验应当与安全技术检验同时进行。
-/

/- 在用机动车排放检验安排。在用机动车排放实行定期检验，排放污染物检验与安全技术检验同时进行 -/
def inUseVehicleInspectionSchedule (periodicEmissionTest synchronizedWithSafetyTest : Bool) :
    Bool :=
  periodicEmissionTest && synchronizedWithSafetyTest

theorem periodic_testing_also_needs_synchronization (synchronized : Bool) :
    inUseVehicleInspectionSchedule true synchronized = synchronized := rfl

example : inUseVehicleInspectionSchedule true true = true := rfl
example : inUseVehicleInspectionSchedule true false = false := rfl

end LocalLaw.«山西省».«长治市».«长治市大气污染防治条例»
