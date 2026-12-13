import Std

/- 《昌吉回族自治州天山天池风景名胜区保护管理条例》
昌吉回族自治州人民代表大会 · 索引公布日 2026-08-31，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州天山天池风景名胜区保护管理条例»

/- 原文
第三条　天山天池风景名胜区的范围为国家批准的《天山天池风景名胜区总体规划》所确定的区域。
-/

/- 景区范围。景区范围由国家批准的总体规划确定 -/
def scenicBoundaryRule (nationallyApproved withinPlan : Bool) : Bool :=
  nationallyApproved && withinPlan

theorem scenicBoundary (a : Bool) : scenicBoundaryRule false a = false := by
  rfl

example : scenicBoundaryRule true true = true := by decide
example : scenicBoundaryRule false true = false := by decide

/- 原文
第十六条　天池管委会应当依法加强对天山天池风景名胜区内的森林资源管理，做好绿化封育、护林防火、森林病虫害防治、水资源管理、水土保持、地质灾害防治工作。
-/

/- 森林资源管理中的绿化封育和水土保持。天池管委会应依法做好绿化封育和水土保持 -/
def forestConservationRule (revegetation soilAndWaterConservation : Bool) : Bool :=
  revegetation && soilAndWaterConservation

theorem forestConservation : forestConservationRule true false = false := by
  rfl

example : forestConservationRule true true = true := by decide
example : forestConservationRule true false = false := by decide

/- 原文
第二十六条　阜康市人民政府、天池管委会应当加强对天山天池风景名胜区公共卫生和食品安全的监督管理，设置必要的卫生医疗、检测检疫等服务设施，保障天山天池风景名胜区内公共卫生和食品安全。
天池管委会应当加强监督管理，保障天山天池风景名胜区内的污水、建筑和生活垃圾等及时清运处理，保持天山天池风景名胜区良好的生态环境。
-/

/- 污水和垃圾及时清运处理。天池管委会应加强监督管理，保障污水、建筑垃圾和生活垃圾及时清运处理 -/
def scenicWasteManagementRule (sewageTimely constructionWasteTimely householdWasteTimely : Bool) : Bool :=
  sewageTimely && constructionWasteTimely && householdWasteTimely

theorem scenicWasteManagement (a b : Bool) : scenicWasteManagementRule a b false = false := by
  cases a <;> cases b <;> rfl

example : scenicWasteManagementRule true true true = true := by decide
example : scenicWasteManagementRule true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«昌吉回族自治州天山天池风景名胜区保护管理条例»
