import Std

/- 《吉林市市政设施管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2025-04-15，施行日 2025-04-15
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市市政设施管理条例»

/- 原文
第十一条　市政设施新建、改建、扩建及维修、养护工程的设计与施工，必须执行国家的技术标准、规范和操作规程，并按照国家规定，实行招投标制度、质量保修制度和工程监理制度。
承担市政工程设计、施工、监理的单位必须具备相应资质。
-/

/- 市政设施工程设计施工与有关单位资质。设计施工执行国家技术要求和相关制度，设计、施工和监理单位均具备相应资质。 -/
def meetsEngineeringRequirements (technicalRules bidding warranty supervision
    designerQualified contractorQualified supervisorQualified : Bool) : Bool :=
  technicalRules && bidding && warranty && supervision &&
    designerQualified && contractorQualified && supervisorQualified

theorem missing_contractor_qualification (technicalRules bidding warranty supervision designer supervisor : Bool) :
    meetsEngineeringRequirements technicalRules bidding warranty supervision designer false supervisor = false := by
  simp [meetsEngineeringRequirements]

example : meetsEngineeringRequirements true true true true true true true = true := rfl
example : meetsEngineeringRequirements true true false true true true true = false := rfl

/- 原文
第十二条　城市道路、桥涵、排水等市政设施的建设，实行施工许可制度。凡进行建设的，必须经市市政设施行政主管部门批准并核发市政设施施工许可证后，方可开工。
-/

/- 市政设施建设的开工许可条件。开工前经市市政设施行政主管部门批准并取得市政设施施工许可证。 -/
def mayStartConstruction (approvedByMunicipalAgency permitIssuedBeforeStart : Bool) : Bool :=
  approvedByMunicipalAgency && permitIssuedBeforeStart

theorem approval_without_permit_insufficient (approved : Bool) :
    mayStartConstruction approved false = false := by simp [mayStartConstruction]

example : mayStartConstruction true true = true := rfl
example : mayStartConstruction false true = false := rfl

end LocalLaw.«吉林省».«吉林市».«吉林市市政设施管理条例»
