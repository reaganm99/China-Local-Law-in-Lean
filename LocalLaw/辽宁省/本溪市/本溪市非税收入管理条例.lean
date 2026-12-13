import Std

/- 《本溪市非税收入管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2017-10-20，施行日 2017-10-20
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f56bf76d2
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市非税收入管理条例»

/- 原文
第四条　市、自治县、区人民政府财政部门是本级财政非税收入的主管部门，市财政部门所属的非税收入管理机构负责本级财政非税收入管理的具体工作，并对自治县、区的非税收入管理工作进行监督指导。
-/

/- 财政主管部门。市、自治县、区政府财政部门主管本级财政非税收入。 -/
def isCompetent (financeDepartment city autonomousCounty district sameLevel : Bool) : Bool :=
  financeDepartment && (city || autonomousCounty || district) && sameLevel
theorem districtFinanceDepartmentCompetent (c a : Bool) : isCompetent true c a true true = true := by
  simp [isCompetent]
example : isCompetent true true false false true = true := by decide
example : isCompetent true true false false false = false := by decide

/- 原文
第八条　非税收入由法律、法规、规章规定的部门、单位征收；法律、法规、规章未规定征收部门、单位的，由本级财政非税收入管理机构直接征收，或者委托有关部门、单位征收。 
-/

/- 征收主体递补。法律、法规和规章未规定征收部门或单位时，本级财政非税收入管理机构可以直接征收或委托征收。 -/
def fallbackCollector (statutoryCollector sameLevelManager collectsDirectly entrustsCollection : Bool) : Bool :=
  !statutoryCollector && sameLevelManager && (collectsDirectly || entrustsCollection)
theorem designatedCollectorPrecludesFallback (m d e : Bool) : fallbackCollector true m d e = false := by
  rfl
example : fallbackCollector false true false true = true := by decide
example : fallbackCollector false false true false = false := by decide

/- 原文
第十三条　非税收入实行收缴分离制度,禁止执收单位当场收取现款,法律、法规、规章另有规定的除外。非税收入收缴管理的具体办法另行制定
-/

/- 收缴分离与现款例外。禁止执收单位当场收取现款，法律、法规或规章另有规定时除外。 -/
def cashCollectionProhibited (collectingUnit takesCashOnSite legalException : Bool) : Bool :=
  collectingUnit && takesCashOnSite && !legalException
theorem legalExceptionRemovesCashBan (u c : Bool) : cashCollectionProhibited u c true = false := by
  simp [cashCollectionProhibited]
example : cashCollectionProhibited true true false = true := by decide
example : cashCollectionProhibited true false false = false := by decide

/- 原文
第二十八条　 执收单位及其工作人员违反本条例规定，有下列行为之一的，由有关部门责令改正，补收应当收取的款项；限期退还违法所得；对单位给予警告或者通报批评。由所在单位或上级主管部门依法对直接负责的主管人员和其他直接责任人员给予警告、记过或者记大过处分；情节严重的，给予降级或者撤职处分；构成犯罪的，依法追究刑事责任：
（一）违法设定非税收入项目或者擅自改变非税收入范围、标准、对象和期限的；
（二）违反规定权限或者法定程序缓征、减征、免征非税收入的；
（三）违反规定下达或者变相下达罚没指标的；
（四）执收单位擅自开设非税收入过渡账户的；
（五）隐匿、转移、截留、滞留、坐支、挪用、私分非税收入的；
（六）将非税收入直接或者变相上解上级主管部门或拨付其下属单位的；
（七）将非税收入款项存入非税收入财政专户以外账户的；
（八）未按照规定实行非税收入收缴（罚缴）分离的；
（九）违反法律、法规、规章当场收取非税收入资金的；
（十）违反非税收入收费项目、收费标准规定的其他行为。
-/

/- 擅设过渡账户的责令改正。执收单位擅自开设非税收入过渡账户时，由有关部门责令改正。 -/
def accountCorrectionRequired (collectingUnit openedTransitionAccount authorized : Bool) : Bool :=
  collectingUnit && openedTransitionAccount && !authorized
theorem unauthorizedAccountRequiresCorrection : accountCorrectionRequired true true false = true := by
  rfl
example : accountCorrectionRequired true true false = true := by decide
example : accountCorrectionRequired true true true = false := by decide

end LocalLaw.«辽宁省».«本溪市».«本溪市非税收入管理条例»
