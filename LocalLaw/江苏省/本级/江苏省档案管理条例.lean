import Std

/- 《江苏省档案管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-05-30，施行日 2025-05-30
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
-/

namespace LocalLaw.«江苏省».«本级».«江苏省档案管理条例»

/- 原文
第十三条　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，确定档案工作组织结构、职责分工，落实档案工作领导责任、管理责任、执行责任，健全单位主要负责人承担档案完整与安全第一责任人职责相关制度，明确档案管理、档案基础设施建设、档案信息化等工作要求。
机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，按照国家规定的归属与流向及时进行档案的清理、移交。
-/

/- 机构变动后的档案清理移交。机关、团体、企业事业单位和其他组织发生机构变动、撤销或者合并等情形时，须按照国家规定的归属与流向及时清理、移交档案。 -/
def transferOnOrganizationalChange
    (reorganized dissolved merged cleanedTimely transferredTimely prescribedRoute : Bool) : Prop :=
  (reorganized = true ∨ dissolved = true ∨ merged = true) →
    cleanedTimely = true ∧ transferredTimely = true ∧ prescribedRoute = true

theorem transferOnOrganizationalChange_iff
    (reorganized dissolved merged cleanedTimely transferredTimely prescribedRoute : Bool) :
    transferOnOrganizationalChange
      reorganized dissolved merged cleanedTimely transferredTimely prescribedRoute ↔
    (reorganized = false ∧ dissolved = false ∧ merged = false) ∨
      (cleanedTimely = true ∧ transferredTimely = true ∧ prescribedRoute = true) := by
  cases reorganized <;> cases dissolved <;> cases merged <;>
    simp [transferOnOrganizationalChange]

example : transferOnOrganizationalChange false false true true true true := by
  simp [transferOnOrganizationalChange]

example : ¬ transferOnOrganizationalChange false true false true true false := by
  simp [transferOnOrganizationalChange]

/- 原文
第十六条　按照国家规定应当立卷归档的材料，必须由形成者收集齐全并整理立卷，定期移交本单位档案机构或者档案工作人员，集中管理，任何个人不得据为己有。国家规定不得归档的材料，禁止擅自归档。
-/

/- 材料立卷归档与禁止擅自归档。应立卷归档的材料须由形成者收集齐全并整理立卷，定期移交并集中管理，个人不得据为己有；国家规定不得归档的材料不得擅自归档。 -/
def recordsHandling
    (required prohibited collected filed transferred centralized privatelyKept
      filedWithoutAuthorization : Bool) : Prop :=
  (required = true →
    collected = true ∧ filed = true ∧ transferred = true ∧ centralized = true ∧
      privatelyKept = false) ∧
  (prohibited = true → filedWithoutAuthorization = false)

theorem requiredRecordsNotPrivatelyKept
    {required prohibited collected filed transferred centralized privatelyKept
      filedWithoutAuthorization : Bool}
    (compliant : recordsHandling required prohibited collected filed transferred centralized
      privatelyKept filedWithoutAuthorization)
    (isRequired : required = true) :
    privatelyKept = false :=
  (compliant.1 isRequired).2.2.2.2

example : recordsHandling true false true true true true false false := by
  simp [recordsHandling]

example : ¬ recordsHandling true false true true true true true false := by
  simp [recordsHandling]

example : ¬ recordsHandling false true false false false false false true := by
  simp [recordsHandling]

end LocalLaw.«江苏省».«本级».«江苏省档案管理条例»
