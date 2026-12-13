import Std

/- 《辽宁省实施《中华人民共和国工会法》规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-07-31
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国工会法》规定»

/- 原文
第二十五条　企业、事业单位、社会组织违反劳动法律、法规、规章的规定，有下列侵犯职工劳动权益情形之一的，县级以上各级总工会有权向企业、事业单位、社会组织发出《劳动法律监督意见书》，要求限期改正，企业、事业单位、社会组织应当予以研究处理，并向工会作出答复；企业、事业单位、社会组织拒不改正的，工会可以向当地人民政府有关部门发出《劳动法律监督建议书》，也可以提请当地人民政府依法处理：
（一）克扣或者无故拖欠职工工资的；
（二）低于当地最低工资标准支付工资的；
（三）不提供劳动安全卫生条件的；
（四）违法延长劳动时间的；
（五）不按有关规定登记、申报社会保险及缴纳社会保险费用和支付社会保险金的；
（六）侵犯女职工和未成年工特殊权益的；
（七）其他严重侵犯职工劳动权益的。
-/

/- 拒不改正后向地方行政机关反映的两种途径。对适格单位的本条列举侵权情形，工会要求限期改正而单位拒不改正时，可以向当地政府有关部门发建议书或提请当地政府依法处理 -/
inductive LaborReferral where
  | departmentRecommendation
  | governmentRequest

def mayReferLaborMatter (coveredViolation correctionRequested refused : Bool)
    (_route : LaborReferral) : Bool :=
  coveredViolation && correctionRequested && refused

theorem noEscalationWithoutRefusal (coveredViolation correctionRequested : Bool)
    (route : LaborReferral) :
    mayReferLaborMatter coveredViolation correctionRequested false route = false := by
  simp [mayReferLaborMatter]

example : mayReferLaborMatter true true true .governmentRequest = true := by decide
example : mayReferLaborMatter true false true .departmentRecommendation = false := by decide

/- 原文
第三十三条　地方各级人民政府及其人力资源社会保障、公安、税务、市场监督管理、司法行政等部门和人民法院应当在其职责范围内，支持工会依法开展工作。
-/

/- 地方行政机关的支持义务。地方政府及其有关部门在职责范围内支持工会依法开展工作 -/
inductive UnionSupportActor where
  | localGovernment
  | relevantLocalDepartment
  | other

def owesAdministrativeUnionSupport
    (actor : UnionSupportActor) (withinRemit lawfulUnionWork : Bool) : Bool :=
  match actor with
  | .localGovernment | .relevantLocalDepartment => withinRemit && lawfulUnionWork
  | .other => false

theorem noAdministrativeSupportDutyOutsideRemit
    (actor : UnionSupportActor) (lawfulUnionWork : Bool) :
    owesAdministrativeUnionSupport actor false lawfulUnionWork = false := by
  cases actor <;> rfl

example : owesAdministrativeUnionSupport .localGovernment true true = true := by decide
example : owesAdministrativeUnionSupport .relevantLocalDepartment true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国工会法》规定»
