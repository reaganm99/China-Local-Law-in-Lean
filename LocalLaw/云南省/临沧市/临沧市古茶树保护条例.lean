import Std

/- 《临沧市古茶树保护条例》
临沧市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d2e6591221
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市古茶树保护条例»

/- 原文
第十一条　古茶树保护标识由市林业行政部门、茶叶管理机构设计，由县（区）人民政府统一制作和设立。
-/

/- 古茶树保护标识的设计、制作和设立。设计由市林业行政部门、茶叶管理机构承担，制作和设立由县（区）人民政府统一承担。 -/
def article11Requirements (cityForestryDesign teaAgencyDesign countyProduction countyInstallation : Bool) : Bool :=
  cityForestryDesign && teaAgencyDesign && countyProduction && countyInstallation

theorem missing_unified_installation (forestry tea production : Bool) :
    article11Requirements forestry tea production false = false := by
  simp [article11Requirements]

example : article11Requirements true true true true = true := by decide
example : article11Requirements true false true true = false := by decide

end LocalLaw.«云南省».«临沧市».«临沧市古茶树保护条例»
