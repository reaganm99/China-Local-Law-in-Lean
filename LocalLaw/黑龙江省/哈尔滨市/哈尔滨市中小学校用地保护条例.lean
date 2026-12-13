import Std

/- 《哈尔滨市中小学校用地保护条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2021-06-25，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2c7a26c319c
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市中小学校用地保护条例»

/- 原文
第二十一条　市、区县（市）人民政府及其有关主管部门未依法履行中小学校用地保护管理职责，对直接负责的主管人员和其他直接责任人员依法处理。
-/

/- 全文。市区县市政府或主管部门未依法履职，对主管和其他直接责任人员依法处理。 -/
def schoolLandAccountability21 (cityOrCountyGovernment relevantDepartment unlawfulNonperformance supervisor directlyResponsible : Bool) : Bool := (cityOrCountyGovernment || relevantDepartment) && unlawfulNonperformance && (supervisor || directlyResponsible)
theorem schoolLandAccountability21Positive : schoolLandAccountability21 false true true false true = true := rfl
example : schoolLandAccountability21 false true true false true = true := rfl
example : schoolLandAccountability21 true false false true false = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市中小学校用地保护条例»
