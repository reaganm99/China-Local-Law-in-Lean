import Std

/- 《宿州市非物质文化遗产保护规定》
国家库镜像公布日 2021-10-20，施行日 2021-12-01
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
评估合格的市级、县级代表性传承人每年传习补助下限分别为三千元和二千元。
-/

namespace LocalLaw.«安徽省».«宿州市».«传习补助下限»

/- 原文 · 第六条（全文）
第六条　代表性项目保护单位、代表性传承人依照法律、法规规定享有权利、履行保护职责或者义务；未按照规定履行保护职责或者义务的，由文化和旅游部门责令改正，对拒不改正的依法取消其资格，并重新认定该项目保护单位、代表性传承人。
市、县（区）人民政府文化和旅游部门应当定期对代表性项目保护单位和代表性传承人履行保护职责或者义务情况进行评估，并向社会公开评估结果。
市级代表性传承人传承情况经评估合格的，由市人民政府每年给予不低于三千元的传习补助；县级代表性传承人传承情况经评估合格的，由县（区）人民政府每年给予不低于二千元的传习补助。传习补助的具体标准由市、县（区）人民政府确定，并适时调整。
-/

/-- 未评估合格时本项不返回法定下限。具体补助标准另定。 -/
def minimum (qualified municipal : Bool) : Option Nat :=
  if qualified then some (if municipal then 3000 else 2000) else none

def reaches (municipal : Bool) (yuan : Nat) : Prop :=
  ∃ n, minimum true municipal = some n ∧ n ≤ yuan

theorem level_difference (yuan : Nat) :
    (reaches false yuan ∧ ¬ reaches true yuan) ↔ 2000 ≤ yuan ∧ yuan ≤ 2999 := by
  simp [reaches, minimum]
  omega

example : minimum false true = none := by decide
example : minimum true false = some 2000 := by decide
example : minimum true true = some 3000 := by decide

end LocalLaw.«安徽省».«宿州市».«传习补助下限»
