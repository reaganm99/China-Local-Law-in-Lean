import Std

/- 《齐齐哈尔市农业技术推广条例》
齐齐哈尔市人民代表大会常务委员会 · 施行日 2012-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市农业技术推广条例»

/- 原文
第二十二条　县（市）区、乡镇、村从事农业技术推广工作的专业技术人员的职称评定，应当以考核其农业技术推广工作的业务技术水平和实绩为主。
科研单位和有关学校科技人员从事农业技术推广工作，在评定职称时，应当将农业技术推广工作的实绩作为考核的重要内容。
4.  推广应用
-/

/- 从事农业技术推广人员的职称评定考核维度。县（市）区、乡镇、村从事推广的专业技术人员，以业务技术水平和实绩为主要考核内容；科研单位和有关学校科技人员从事推广的，实绩为重要考核内容。 -/
inductive ExtensionPersonnel where
  | localProfessional | researchOrSchool

def titleReviewCriteriaMet (personnel : ExtensionPersonnel)
    (technicalLevelPrimary performancePrimary performanceImportant : Bool) : Bool :=
  match personnel with
  | .localProfessional => technicalLevelPrimary && performancePrimary
  | .researchOrSchool => performanceImportant

theorem localPerformanceMustBePrimary :
    titleReviewCriteriaMet .localProfessional true false true = false := rfl

example : titleReviewCriteriaMet .localProfessional true true true = true := by decide
example : titleReviewCriteriaMet .researchOrSchool false false true = true := by decide
example : titleReviewCriteriaMet .researchOrSchool true false false = false := by decide

/- 原文
第三十五条　用于农业技术推广的资金，必须专款专用，财政、[审计](http://www.chinaacc.com/zhucekuaijishi/)部门应当实施监督，任何单位或者个人不得截留或者挪用。
-/

/- 农业技术推广经费的财务管理。推广资金应专款专用，财政和审计部门均应监督，单位或者个人不得截留或者挪用。 -/
def extensionFundManagementMet
    (dedicatedUse financeOversight auditOversight withheld diverted : Bool) : Bool :=
  dedicatedUse && financeOversight && auditOversight && !withheld && !diverted

theorem withholdingViolatesFundRules (diverted : Bool) :
    extensionFundManagementMet true true true true diverted = false := rfl

example : extensionFundManagementMet true true true false false = true := by decide
example : extensionFundManagementMet true true false false false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市农业技术推广条例»


/- 《齐齐哈尔市农业技术推广条例》
齐齐哈尔市人民代表大会常务委员会 · 施行日 2012-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市农业技术推广条例».Extra9

/- 原文
第九条　农业技术推广，实行农业技术推广机构与农业科研单位、有关学校、农民专业合作社、涉农企业、群众性科技组织（以下简称其他农业技术推广服务组织）和农民技术人员等相结合的推广体系。
-/

/- 农业技术推广协同体系。农业技术推广机构与列明科研学校合作社及其他服务组织、农民技术人员组成协同实施体系 -/
def agriculturalExtensionParticipants (extensionAgency eligibleServiceOrganization farmerTechnician : Bool) : Bool :=
  extensionAgency && (eligibleServiceOrganization || farmerTechnician)

theorem agriculturalExtensionParticipantsBoundary :
    agriculturalExtensionParticipants true true true = true ∧ agriculturalExtensionParticipants false true true = false := by decide

example : agriculturalExtensionParticipants true true true = true := by decide
example : agriculturalExtensionParticipants false true true = false := by decide

/- 原文
第十五条　根据发展现代农业的原则以及县域农业特色、森林资源、草原资源、水系和水利设施、农机装备分布等情况，设置县（市）区、乡镇或者区域农业技术推广机构。
-/

/- 区域推广机构设置依据。县区乡镇及区域推广机构设置应综合农业发展及地方产业资源分布 -/
def agriculturalExtensionPlacement (coveredCountyTownshipOrRegion modernAgriculturePrinciples considersLocalResourceDistribution : Bool) : Bool :=
  coveredCountyTownshipOrRegion && modernAgriculturePrinciples && considersLocalResourceDistribution

theorem agriculturalExtensionPlacementBoundary :
    agriculturalExtensionPlacement true true true = true ∧ agriculturalExtensionPlacement true true false = false := by decide

example : agriculturalExtensionPlacement true true true = true := by decide
example : agriculturalExtensionPlacement true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市农业技术推广条例».Extra9
