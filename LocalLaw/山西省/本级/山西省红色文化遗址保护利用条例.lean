import Std

/- 《山西省红色文化遗址保护利用条例》
山西省人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
-/

namespace LocalLaw.«山西省».«本级».«山西省红色文化遗址保护利用条例»

/- 原文
第十五条　省人民政府文物、退役军人事务行政主管部门会同同级城乡规划等有关主管部门，结合本行政区域内红色文化遗址的类别、内容、规模以及周边环境的历史和现实情况，编制全省红色文化遗址保护总体规划，报省人民政府批准后实施。
-/

/- 保护总体规划实施程序。省级文物、退役军人事务部门会同同级城乡规划等有关部门编制的保护总体规划须报省政府批准后实施 -/
def protectionPlanProcedureMet
    (compiledJointly approvedByProvincialGovernment : Bool) : Bool :=
  compiledJointly && approvedByProvincialGovernment

theorem approvalRequiredForPlanImplementation (compiledJointly : Bool) :
    protectionPlanProcedureMet compiledJointly false = false := by
  cases compiledJointly <;> decide

example : protectionPlanProcedureMet true true = true := by decide
example : protectionPlanProcedureMet true false = false := by decide
example : protectionPlanProcedureMet false true = false := by decide

/- 原文
第十六条　列入各级保护名录的红色文化遗址自核定公布之日起一年内，由核定公布该红色文化遗址的人民政府根据红色文化遗址的历史和现实状况，合理划定保护范围。
列入各级保护名录的红色文化遗址自核定公布之日起一年内，经省人民政府批准，由核定公布该红色文化遗址的人民政府文物或者退役军人事务行政主管部门会同城乡规划主管部门划定建设控制地带并公布。
-/

/- 建设控制地带划定和公布。对列入保护名录的遗址，经省政府批准，由核定公布该遗址的政府的文物或退役军人事务部门会同城乡规划主管部门，自核定公布之日起一年内划定并公布建设控制地带 -/
def listedSiteControlZoneProcedureMet
    (listed withinOneYear approved culturalRelics veterans planning published : Bool) : Bool :=
  listed && withinOneYear && approved && (culturalRelics || veterans) && planning && published

theorem controlZoneDepartmentRequirements (culturalRelics veterans planning : Bool) :
    listedSiteControlZoneProcedureMet true true true culturalRelics veterans planning true =
      ((culturalRelics || veterans) && planning) := by
  cases culturalRelics <;> cases veterans <;> cases planning <;> decide

example : listedSiteControlZoneProcedureMet true true true false true true true = true := by decide
example : listedSiteControlZoneProcedureMet true true true true false false true = false := by decide
example : listedSiteControlZoneProcedureMet true false true true false true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省红色文化遗址保护利用条例»
