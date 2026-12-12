import Std

/- 《江苏省实施《中华人民共和国义务教育法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2019-03-29，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国义务教育法》办法»

/- 原文
第十一条　流动人口的适龄子女在居住地接受义务教育的，由其父母或者其他监护人按照居住地县级教育行政部门的规定申请就读，居住地县级教育行政部门应当统筹解决。
前款所称流动人口，是指离开户籍所在地的县 (市、区)，以工作、生活为目的的人员，不包括在设区的市的行政区域内区与区之间异地居住的人员。
-/

/- 流动人口适龄子女在居住地申请义务教育。判断是否离开户籍地县级行政区域，是否以工作或生活为目的，并排除同一设区市内区与区之间的异地居住。申请由监护人按居住地规定提出。 -/
def residenceCoordinationRequired
    (leftHomeCounty workOrLiving sameCityInterdistrict schoolAge guardianAppliedInOrder : Bool) : Bool :=
  leftHomeCounty && workOrLiving && !sameCityInterdistrict && schoolAge &&
    guardianAppliedInOrder

theorem within_city_district_move_excluded
    (leftHomeCounty workOrLiving schoolAge guardianAppliedInOrder : Bool) :
    residenceCoordinationRequired leftHomeCounty workOrLiving true schoolAge
      guardianAppliedInOrder = false := by
  simp [residenceCoordinationRequired]

example : residenceCoordinationRequired true true false true true = true := rfl
example : residenceCoordinationRequired true true true true true = false := rfl

/- 原文
第四十一条　省人民政府制定不低于国家标准的学生人均公用经费基准定额标准和校舍维修改造经费基准定额标准。学生人均公用经费和校舍维修改造经费定额，由设区的市、县（市、区）人民政府财政部门会同同级教育行政部门根据国家和省规定的标准确定。
特殊教育学校（班）的学生人均公用经费标准应当高于普通学校学生人均公用经费标准。
-/

/- 省级经费基准及特殊教育公用经费标准。两项省级基准均不得低于相应国家标准，特殊教育学校或班的人均公用经费标准须严格高于普通学校。 -/
def fundingStandardsMeetArticle (nationalStudent provincialStudent nationalBuilding
    provincialBuilding regularStudent specialStudent : Nat) : Bool :=
  decide (nationalStudent ≤ provincialStudent) &&
    decide (nationalBuilding ≤ provincialBuilding) && decide (regularStudent < specialStudent)

theorem equal_special_and_regular_standards_insufficient
    (nationalStudent provincialStudent nationalBuilding provincialBuilding regularStudent : Nat) :
    fundingStandardsMeetArticle nationalStudent provincialStudent nationalBuilding
      provincialBuilding regularStudent regularStudent = false := by
  simp [fundingStandardsMeetArticle]

example : fundingStandardsMeetArticle 10 10 20 20 10 11 = true := rfl
example : fundingStandardsMeetArticle 10 10 20 20 10 10 = false := rfl
example : fundingStandardsMeetArticle 10 10 20 19 10 11 = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国义务教育法》办法»
