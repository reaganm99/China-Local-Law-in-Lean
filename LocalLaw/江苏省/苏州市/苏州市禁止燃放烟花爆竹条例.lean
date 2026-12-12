import Std

/- 《苏州市禁止燃放烟花爆竹条例》
苏州市人民代表大会常务委员会 · 索引公布日 2017-06-07，施行日 2017-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128281a406ae9
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市禁止燃放烟花爆竹条例»

/- 原文
第六条　市、县级市（区）人民政府应当加强对禁止燃放烟花爆竹工作的组织领导，建立议事协调机构，统筹协调禁止燃放烟花爆竹工作中的重大事项。
镇人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理范围，加强组织协调和指导监督。
本市各级人民政府应当将禁止燃放烟花爆竹的相关经费列入本级财政预算。
-/

/- 政府组织协调及预算职责。市、县级市（区）政府负责设立议事协调机构和统筹重大事项，镇政府与街道办事处负责纳入基层综合治理和加强组织协调、指导监督，本市各级政府还须列入本级预算 -/
inductive CoordinationAuthority where
  | municipalGovernment
  | districtGovernment
  | townGovernment
  | subdistrictOffice

def fulfillsCoordinationDuties (authority : CoordinationAuthority)
    (coordinationBody majorIssues grassrootsGovernance guidanceAndSupervision
      ownBudget : Bool) : Bool :=
  match authority with
  | .municipalGovernment | .districtGovernment => coordinationBody && majorIssues && ownBudget
  | .townGovernment => grassrootsGovernance && guidanceAndSupervision && ownBudget
  | .subdistrictOffice => grassrootsGovernance && guidanceAndSupervision

theorem townshipBudgetRequired (body major grassroots supervision : Bool) :
    fulfillsCoordinationDuties .townGovernment body major grassroots supervision false = false := by
  simp [fulfillsCoordinationDuties]

example : fulfillsCoordinationDuties .districtGovernment true false true true true = false := by decide
example : fulfillsCoordinationDuties .townGovernment false false true true true = true := by decide
example : fulfillsCoordinationDuties .subdistrictOffice false false true true false = true := by decide

/- 原文
第八条　本市各级人民政府及其有关部门、派出机构应当定期组织开展禁止燃放烟花爆竹的宣传，并在重大节日期间加大宣传力度。
有关部门在办理工商注册登记、婚姻登记、户籍登记、产权登记等业务时，应当通过发放告知书、设立告知牌等形式，开展禁止燃放烟花爆竹的宣传。
市容市政（城市管理）部门应当将禁止燃放烟花爆竹要求纳入市容环境卫生责任书的内容。
环境保护、气象部门在重污染天气预警期间向社会发布空气质量、气象信息时，应当进行全面禁止燃放烟花爆竹提示。
-/

/- 第一款政府及其部门、派出机构的定期宣传和节日宣传。各级政府及其有关部门、派出机构应定期开展宣传，重大节日期间还应加大宣传力度 -/
def meetsPublicityDuties (majorFestival periodicPublicity increasedEffort : Bool) : Bool :=
  periodicPublicity && (!majorFestival || increasedEffort)

theorem festivalPublicityNeedsExtraEffort (periodicPublicity : Bool) :
    meetsPublicityDuties true periodicPublicity false = false := by
  simp [meetsPublicityDuties]

example : meetsPublicityDuties false true false = true := by decide
example : meetsPublicityDuties true true true = true := by decide
example : meetsPublicityDuties true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市禁止燃放烟花爆竹条例»
