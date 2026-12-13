import Std

/- 《忻州市亚高山草甸保护条例》
忻州市人民代表大会常务委员会 · 索引公布日 2024-01-29，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市亚高山草甸保护条例»

/- 原文
第二十二条　草原行政主管部门工作人员及其他国家机关有关工作人员玩忽职守、滥用职权，不依法履行监督管理职责，或者发现违法行为不予查处，造成严重后果，构成犯罪的，依法追究刑事责任；尚不够刑事处罚的，依法给予处分。
-/

/- 法律责任分流。对本条所列工作人员及所列失职行为，在已造成严重后果的情形下，依是否构成犯罪区分依法追究刑事责任和依法给予处分 -/
inductive ResponsibilityRoute where
  | criminal
  | disciplinary
  deriving DecidableEq

def responsibilityRoute (coveredStaff listedMisconduct seriousEffect constitutesCrime : Bool) :
    Option ResponsibilityRoute :=
  if coveredStaff && listedMisconduct && seriousEffect then
    some (if constitutesCrime then .criminal else .disciplinary)
  else none

theorem routeDependsOnCriminalQualification :
    responsibilityRoute true true true true = some .criminal ∧
    responsibilityRoute true true true false = some .disciplinary := by decide

example : responsibilityRoute true false true true = none := by decide
example : responsibilityRoute true true false true = none := by decide

/- 原文
第二十四条　未经批准，擅自改变亚高山草甸保护、利用规划的，由市、县（市、区）人民政府责令限期改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 限期改正和处分。未经批准擅自改变保护、利用规划的触发限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分 -/
def planChangeConsequences (changedPlan approved directlyResponsible : Bool) : Bool × Bool :=
  let correction := changedPlan && !approved
  (correction, correction && directlyResponsible)

theorem directResponsibilityControlsDiscipline :
    planChangeConsequences true false true = (true, true) ∧
    planChangeConsequences true false false = (true, false) := by decide

example : planChangeConsequences true true true = (false, false) := by decide
example : planChangeConsequences false false true = (false, false) := by decide

end LocalLaw.«山西省».«忻州市».«忻州市亚高山草甸保护条例»
