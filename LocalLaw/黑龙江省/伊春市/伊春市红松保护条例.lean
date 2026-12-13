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


/- 《伊春市红松保护条例》
伊春市人民代表大会常务委员会 · 索引公布日 2022-11-07，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
-/

namespace LocalLaw.«黑龙江省».«伊春市».«伊春市红松保护条例».Extra1

/- 原文
第一条　为了加强对红松的保护，恢复和培育红松资源，突出"红松故乡"特色，根据《中华人民共和国森林法》《中华人民共和国野生植物保护条例》等有关法律、法规的规定，结合我市实际，制定本条例。
-/

/- 条例的立法目的。加强红松保护，恢复和培育红松资源，突出“红松故乡”特色。 -/
inductive Article1Purpose where
  | strengthenProtection
  | restoreResources
  | cultivateResources
  | highlightHometownIdentity
  | expandCommercialHarvest
  deriving DecidableEq

def article1StatesPurpose : Article1Purpose → Bool
  | .strengthenProtection | .restoreResources | .cultivateResources
  | .highlightHometownIdentity => true
  | .expandCommercialHarvest => false

theorem article1_purpose_iff (purpose : Article1Purpose) :
    article1StatesPurpose purpose = true ↔
      purpose = .strengthenProtection ∨ purpose = .restoreResources ∨
      purpose = .cultivateResources ∨ purpose = .highlightHometownIdentity := by
  cases purpose <;> decide

example : article1StatesPurpose .highlightHometownIdentity = true := by decide
example : article1StatesPurpose .expandCommercialHarvest = false := by decide

/- 原文
第九条　停止天然红松商业性采伐。
-/

/- 红松的采伐活动。停止天然红松商业性采伐。 -/
inductive Article9Origin where
  | natural
  | planted
  deriving DecidableEq

inductive Article9Character where
  | commercial
  | noncommercial
  deriving DecidableEq

def article9RequiresStop (origin : Article9Origin) (character : Article9Character) : Bool :=
  decide (origin = .natural ∧ character = .commercial)

theorem article9_stop_iff (origin : Article9Origin) (character : Article9Character) :
    article9RequiresStop origin character = true ↔
      origin = .natural ∧ character = .commercial := by
  simp [article9RequiresStop]

example : article9RequiresStop .natural .commercial = true := by decide
example : article9RequiresStop .planted .commercial = false := by decide
example : article9RequiresStop .natural .noncommercial = false := by decide

end LocalLaw.«黑龙江省».«伊春市».«伊春市红松保护条例».Extra1
