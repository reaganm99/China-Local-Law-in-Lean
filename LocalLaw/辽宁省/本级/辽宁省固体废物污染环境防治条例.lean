import Std

/- 《辽宁省固体废物污染环境防治条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2024-09-26，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省固体废物污染环境防治条例»

/- 原文
第十三条　建设产生、贮存、利用、处置固体废物的项目，应当依法进行环境影响评价。建设项目进行环境影响评价时，应当按照法律、法规和技术规范等有关规定识别建设项目产生的副产品、固体废物，对固体废物种类、数量、利用或者处置方式、环境风险等进行评价，加强危险废物的危险特性分析，制定环境污染防治措施，并遵守国家有关建设项目环境保护管理的规定。
-/

/- 首句的建设项目环境影响评价义务。项目建设涉及产生、贮存、利用、处置固体废物任一项即触发评价义务 -/
def assessmentRequired (construction generation storage use disposal : Bool) : Bool :=
  construction && (generation || storage || use || disposal)

theorem constructionStorageRequiresAssessment :
    assessmentRequired true false true false false = true := by decide

example : assessmentRequired true false false false true = true := by decide
example : assessmentRequired true false false false false = false := by decide

/- 原文
第五十一条　生态环境、教育、科技、农业农村、卫生健康、市场监管、疾病预防控制等部门在各自职责范围内负责各级各类实验室产生的固体废物污染环境防治的监督管理工作。
设有实验室的企业、教育机构、科研机构等单位应当建立实验室固体废物管理制度，对产生的废药剂、废试剂等废弃物，依法分类收集、贮存、运输、利用、处置。实验室固体废物属于危险废物的，应当按照危险废物管理。
-/

/- 首款的监督管理职责。列明部门对属于自身职责范围的实验室固体废物污染环境防治事项负责 -/
def laboratoryWasteSupervision
    (listedDepartment withinAssignedDuties laboratoryWasteMatter : Bool) : Bool :=
  listedDepartment && withinAssignedDuties && laboratoryWasteMatter

theorem outOfScopeOutsideSupervisionDuty
    (listedDepartment laboratoryWasteMatter : Bool) :
    laboratoryWasteSupervision listedDepartment false laboratoryWasteMatter = false := by
  cases listedDepartment <;> rfl

example : laboratoryWasteSupervision true true true = true := by decide
example : laboratoryWasteSupervision true false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省固体废物污染环境防治条例»
