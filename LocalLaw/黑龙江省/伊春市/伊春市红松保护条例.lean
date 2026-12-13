import Std

/- 《伊春市红松保护条例》
伊春市人民代表大会常务委员会 · 索引公布日 2022-11-07，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市红松保护条例»

/- 原文
第二条　本市行政区域内（不含城镇规划区）的红松保护活动，适用本条例。
-/

/- 红松保护活动的地域适用范围。活动在本市且不在城镇规划区时适用条例 -/
def article2Applies (inCity inUrbanPlanningArea protectsRedPine : Bool) : Bool :=
  inCity && !inUrbanPlanningArea && protectsRedPine

theorem article2ExcludesUrbanPlanningArea (inCity protectsRedPine : Bool) :
    article2Applies inCity true protectsRedPine = false := by
  simp [article2Applies]

example : article2Applies true false true = true := by decide
example : article2Applies false false true = false := by decide

/- 原文
第四条　林业和草原行政主管部门主管红松保护工作。
生态环境、自然资源、文化旅游、农业农村、交通运输、水务、公安、财政等单位按照各自职责做好红松保护的相关工作。
-/

/- 红松保护工作的行政职责分工。林业和草原行政主管部门主管，其他相关单位按自身职责承担相关工作 -/
def article4Responsible (forestryAuthority relatedUnit withinOwnDuties : Bool) : Bool :=
  forestryAuthority || (relatedUnit && withinOwnDuties)

theorem article4OtherAuthorityNeedsAssignedDuty (relatedUnit : Bool) :
    article4Responsible false relatedUnit false = false := by
  simp [article4Responsible]

example : article4Responsible false true true = true := by decide
example : article4Responsible false true false = false := by decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市红松保护条例»
