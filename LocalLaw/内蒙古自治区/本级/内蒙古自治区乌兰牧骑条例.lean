import Std

/- 《内蒙古自治区乌兰牧骑条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc351e73df8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区乌兰牧骑条例»

/- 原文
第五条　乌兰牧骑应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，坚持为人民服务、为社会主义服务的方针，坚定文化自信，以社会主义核心价值观为引领，以铸牢中华民族共同体意识为工作主线，发扬深入基层、艰苦奋斗、守望相助、甘于奉献的优良传统，推进中华文化传承和创新。
-/

/- 乌兰牧骑工作要求。同时坚持为人民服务、为社会主义服务的方针 -/
def ServicePolicy (servesPeople servesSocialism : Prop) : Prop :=
  servesPeople ∧ servesSocialism

theorem servicePolicyRequiresBoth {servesPeople servesSocialism : Prop}
    (h : ServicePolicy servesPeople servesSocialism) :
    servesPeople ∧ servesSocialism :=
  h

example : ServicePolicy True True := ⟨trivial, trivial⟩
example : ¬ ServicePolicy True False := fun h => h.2

/- 原文
第十一条　乌兰牧骑应当以深入农村牧区、边远地区、基层单位、驻区部队演出为主，每年最低演出场次由旗县级以上人民政府文化行政主管部门结合乌兰牧骑服务能力和范围确定。
-/

/- 乌兰牧骑年度演出场次。旗县级以上人民政府文化行政主管部门结合服务能力和范围确定年度最低场次 -/
def AnnualPerformanceMinimumMet (performances minimum : Nat) : Prop :=
  minimum ≤ performances

theorem belowMinimumFails {performances minimum : Nat}
    (h : performances < minimum) : ¬ AnnualPerformanceMinimumMet performances minimum :=
  Nat.not_le_of_gt h

example : AnnualPerformanceMinimumMet 40 40 := by unfold AnnualPerformanceMinimumMet; decide
example : ¬ AnnualPerformanceMinimumMet 39 40 := by unfold AnnualPerformanceMinimumMet; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区乌兰牧骑条例»
