import Std

/- 《阜新市互联网租赁自行车投放停放管理规定》
阜新市人民代表大会常务委员会 · 索引公布日 2025-08-27，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市互联网租赁自行车投放停放管理规定»

/- 原文
第四条　市、县住房城乡建设主管部门应当会同公安机关交通管理部门根据市民出行需求，按照科学合理、因地制宜的原则，依据已确定的互联网租赁自行车总量规模、种类比例，设置互联网租赁自行车停车泊位，并实行统一编码管理。
停车泊位的数量分配和使用管理，由市、县住房城乡建设主管部门制定具体办法，报本级人民政府批准后实施。
-/

/- 停车泊位数量分配和使用管理办法的实施程序。市、县住房城乡建设主管部门制定的具体办法，须经本级人民政府批准后才能实施。 -/
def completesParkingMeasuresProcedure (formulatedByHousingDepartment approvedBySameLevelGovernment : Bool) : Bool :=
  formulatedByHousingDepartment && approvedBySameLevelGovernment

theorem unapprovedMeasuresFailProcedure (formulatedByHousingDepartment : Bool) :
    completesParkingMeasuresProcedure formulatedByHousingDepartment false = false := by
  cases formulatedByHousingDepartment <;> decide

example : completesParkingMeasuresProcedure true true = true := by decide
example : completesParkingMeasuresProcedure true false = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市互联网租赁自行车投放停放管理规定»
