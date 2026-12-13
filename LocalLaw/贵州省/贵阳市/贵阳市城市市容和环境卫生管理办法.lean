import Std

/- 《贵阳市城市市容和环境卫生管理办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市城市市容和环境卫生管理办法»

/- 原文
第一条　根据国务院《城市市容和环境卫生管理条例》以及有关法律、法规的规定，结合本市实际，制定本办法。
-/

/- 制定依据。以国务院条例及有关法律法规为依据，并结合本市实际 -/
def formulationBasis (stateRegulation otherLegalBasis localConditions : Bool) : Bool :=
  stateRegulation && otherLegalBasis && localConditions
theorem formulationBasisTrue (stateRegulation otherLegalBasis localConditions : Bool) :
    formulationBasis stateRegulation otherLegalBasis localConditions = true ↔ stateRegulation = true ∧ otherLegalBasis = true ∧ localConditions = true := by
  simp [formulationBasis, and_assoc]
example : formulationBasis true true true = true := by decide
example : formulationBasis true true false = false := by decide

/- 原文
第二条　南明、云岩、观山湖等中心城区，其他县级人民政府所在地的城镇，以及县级以上人民政府确定的区域内，适用本办法。
-/

/- 适用区域。适用中心城区、其他县级政府所在地城镇及县级以上政府确定区域 -/
def withinScope (centralDistrict countySeatTown designatedArea : Bool) : Bool :=
  centralDistrict || countySeatTown || designatedArea
theorem withinScopeTrue (centralDistrict countySeatTown designatedArea : Bool) :
    withinScope centralDistrict countySeatTown designatedArea = true ↔ centralDistrict = true ∨ countySeatTown = true ∨ designatedArea = true := by
  simp [withinScope, or_assoc]
example : withinScope false false true = true := by decide
example : withinScope false false false = false := by decide

/- 原文
第十九条　禁止在设有禁止吸烟标志的公共场所吸烟。
-/

/- 禁止吸烟。公共场所设禁烟标志时禁止吸烟 -/
def smokingProhibited (publicPlace noSmokingSign : Bool) : Bool :=
  publicPlace && noSmokingSign
theorem smokingProhibitedTrue (publicPlace noSmokingSign : Bool) :
    smokingProhibited publicPlace noSmokingSign = true ↔ publicPlace = true ∧ noSmokingSign = true := by
  simp [smokingProhibited]
example : smokingProhibited true true = true := by decide
example : smokingProhibited true false = false := by decide

/- 原文
第二十条　逐步实行生活垃圾分类投放、分类收集、分类运输、分类处置以及综合利用。
-/

/- 逐步推进的目标。生活垃圾分类投放、收集、运输、处置与综合利用 -/
def classifiedWasteGoal (placement collection transport disposal reuse : Bool) : Bool :=
  placement && collection && transport && disposal && reuse
theorem classifiedWasteGoalTrue (placement collection transport disposal reuse : Bool) :
    classifiedWasteGoal placement collection transport disposal reuse = true ↔ placement = true ∧ collection = true ∧ transport = true ∧ disposal = true ∧ reuse = true := by
  simp [classifiedWasteGoal, and_assoc]
example : classifiedWasteGoal true true true true true = true := by decide
example : classifiedWasteGoal true true true false true = false := by decide

/- 原文
第三十三条　本办法所称的建筑垃圾是指：
（一）建设、施工单位新建、改建、扩建以及拆除建筑物、构筑物、管网等产生的弃土、弃料以及其他废弃物；
（二）居民装修房屋等施工产生的弃土、弃料以及其他废弃物。
-/

/- 建筑垃圾定义。建设施工项目废物及居民房屋装修等施工废物均属建筑垃圾 -/
def constructionWaste (constructionProjectWaste residentRenovationWaste : Bool) : Bool :=
  constructionProjectWaste || residentRenovationWaste
theorem constructionWasteTrue (constructionProjectWaste residentRenovationWaste : Bool) :
    constructionWaste constructionProjectWaste residentRenovationWaste = true ↔ constructionProjectWaste = true ∨ residentRenovationWaste = true := by
  simp [constructionWaste]
example : constructionWaste false true = true := by decide
example : constructionWaste false false = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市城市市容和环境卫生管理办法»
