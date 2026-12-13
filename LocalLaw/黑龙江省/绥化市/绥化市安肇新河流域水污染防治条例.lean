import Std

/- 《绥化市安肇新河流域水污染防治条例》
绥化市人民代表大会常务委员会 · 索引公布日 2026-05-21，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市安肇新河流域水污染防治条例»

/- 原文
第三十五条　流域内各级人民政府、负有生态环境保护监督管理职责的部门、机构，有《中华人民共和国生态环境法典》第一千零六十二条规定情形的，或者不履行跨区域协作职责的，对负有责任的领导人员和直接责任人员依法给予处分。
-/

/- 第三十五条。流域内所列机关有法典所列情形或不履行跨区域协作职责时，对两类责任人员依法处分 -/
def disciplineUnderBasinRule (coveredBody codeGround cooperationFailure responsibleLeader
    directlyResponsible : Bool) : Bool :=
  coveredBody && (codeGround || cooperationFailure) &&
    (responsibleLeader || directlyResponsible)

theorem cooperationFailureTriggersDiscipline (codeGround : Bool) :
    disciplineUnderBasinRule true codeGround true true false = true ∧
    disciplineUnderBasinRule true codeGround true false true = true := by
  simp [disciplineUnderBasinRule]

example : disciplineUnderBasinRule true true false false true = true := by decide
example : disciplineUnderBasinRule true true true false false = false := by decide

/- 原文
第三十六条　企业事业单位有本条例规定的违法情形，其负有责任的领导人员和直接责任人员属于公职人员的，依法给予处分。
-/

/- 第三十六条。企事业单位违反本条例时，属于公职人员的责任领导人员和直接责任人员依法受处分 -/
def enterpriseDisciplineUnderBasinRule (enterpriseViolation responsibleLeader
    directlyResponsible publicServant : Bool) : Bool :=
  enterpriseViolation && (responsibleLeader || directlyResponsible) && publicServant

theorem basinEnterpriseDisciplineRequiresPublicService
    (enterpriseViolation responsibleLeader directlyResponsible : Bool) :
    enterpriseDisciplineUnderBasinRule enterpriseViolation responsibleLeader directlyResponsible false =
      false := by
  simp [enterpriseDisciplineUnderBasinRule]

example : enterpriseDisciplineUnderBasinRule true false true true = true := by decide
example : enterpriseDisciplineUnderBasinRule false true false true = false := by decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市安肇新河流域水污染防治条例»
