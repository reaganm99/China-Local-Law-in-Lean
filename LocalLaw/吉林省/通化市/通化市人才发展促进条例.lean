import Std

/- 《通化市人才发展促进条例》
通化市人民代表大会常务委员会 · 索引公布日 2019-12-04，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
-/

namespace LocalLaw.«吉林省».«通化市».«通化市人才发展促进条例»

/- 原文
第五条　人才工作综合主管部门负责人才发展的统筹规划、政策制定、协调督促和服务保障等工作。
人社、发改、教育、科技、文旅、卫健、工信、公安、财政、住建、农业农村等相关职能部门按照职责做好人才工作。
工会、共青团、妇女联合会、科学技术协会、文学艺术界联合会、工商业联合会等人民团体以及行业协会等应当发挥自身优势，联系和服务各类人才，做好相关领域的人才工作。
-/

/- 相关职能部门。职能部门按职责做好相关人才工作。 -/
def departmentTalentDuty (functionalDepartment withinRemit : Bool) : Bool :=
  functionalDepartment && withinRemit

theorem departmentDutyWithinRemit (withinRemit : Bool) :
    departmentTalentDuty true withinRemit = withinRemit := rfl

example : departmentTalentDuty true true = true := rfl
example : departmentTalentDuty true false = false := rfl

/- 原文
第十八条　人才引进应当突出经济社会发展需求导向，不受户籍、地域、身份、学历、人事关系等制约，促进人才资源合理流动和有效配置，提高人才开发使用效益。
-/

/- 人才引进。户籍、地域、身份、学历和人事关系不得制约人才引进。 -/
def freeOfListedTalentConstraints (household region status education personnel : Bool) : Bool :=
  !(household || region || status || education || personnel)

theorem listedConstraintDisqualifies (household region status personnel : Bool) :
    freeOfListedTalentConstraints household region status true personnel = false := by
  cases household <;> cases region <;> cases status <;> rfl

example : freeOfListedTalentConstraints false false false false false = true := rfl
example : freeOfListedTalentConstraints false true false false false = false := rfl

end LocalLaw.«吉林省».«通化市».«通化市人才发展促进条例»
